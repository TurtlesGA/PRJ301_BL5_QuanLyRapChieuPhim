package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Booking;
import com.svc.service.PricingService;
import java.math.BigDecimal;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Time;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

public class BookingDAO {

    private static final SecureRandom RANDOM = new SecureRandom();
    private static final int MAX_QTY_PER_COMBO = 8;
    private static final String BOOKING_SELECT_SQL =
            "SELECT b.booking_id, b.user_id, b.showtime_id, b.booking_code, b.total_amount, "
            + "b.payment_status, b.payment_method, b.booking_time, "
            + "m.title AS movie_title, COALESCE(mt.title, m.english_title, m.title) AS movie_en_title, "
            + "r.room_name, r.room_type, s.show_date, s.start_time, "
            + "(SELECT COUNT(*) FROM Tickets t WHERE t.booking_id = b.booking_id) AS ticket_count, "
            + "COALESCE((SELECT SUM(bc.quantity) FROM BookingCombos bc WHERE bc.booking_id = b.booking_id), 0) AS combo_count, "
            + "COALESCE((SELECT SUM(t.price) FROM Tickets t WHERE t.booking_id = b.booking_id), 0) AS ticket_total, "
            + "COALESCE((SELECT SUM(bc.subtotal) FROM BookingCombos bc WHERE bc.booking_id = b.booking_id), 0) AS combo_total, "
            + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', bc.quantity), N', ') "
            + " WITHIN GROUP (ORDER BY bc.booking_combo_id ASC) "
            + " FROM BookingCombos bc JOIN Combos c ON bc.combo_id = c.combo_id "
            + " WHERE bc.booking_id = b.booking_id) AS combo_summary, "
            + "(SELECT STRING_AGG(CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number), ', ') "
            + " WITHIN GROUP (ORDER BY se.seat_row ASC, se.seat_number ASC) "
            + " FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
            + " WHERE t.booking_id = b.booking_id) AS seat_labels "
            + "FROM Bookings b "
            + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
            + "JOIN Movies m ON s.movie_id = m.movie_id "
            + "LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' "
            + "JOIN Rooms r ON s.room_id = r.room_id ";
    private final DBContext dbContext = new DBContext();

    public void expireStalePendingBookings() {
        String expireBookingsSql = "UPDATE Bookings SET payment_status = 'CANCELLED' "
                + "WHERE payment_status = 'PENDING' AND DATEDIFF(SECOND, booking_time, GETDATE()) >= 600";
        String expireComboOrdersSql = "UPDATE ComboOrders SET payment_status = 'CANCELLED' "
                + "WHERE payment_status = 'PENDING' AND DATEDIFF(SECOND, created_at, GETDATE()) >= 600";
        String expireLocksSql = "DELETE FROM SeatLocks WHERE expires_at <= GETDATE()";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(expireBookingsSql)) {
                ps.executeUpdate();
            }
            try (PreparedStatement ps = conn.prepareStatement(expireComboOrdersSql)) {
                ps.executeUpdate();
            }
            try (PreparedStatement ps = conn.prepareStatement(expireLocksSql)) {
                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static class ReviewEligibility {
        public static final String ELIGIBLE = "ELIGIBLE";
        public static final String WAITING_CHECKIN = "WAITING_CHECKIN";
        public static final String WAITING_SHOWTIME = "WAITING_SHOWTIME";
        public static final String NO_TICKET = "NO_TICKET";

        private final String status;
        private final String eligibleAfter;

        public ReviewEligibility(String status, String eligibleAfter) {
            this.status = status;
            this.eligibleAfter = eligibleAfter != null ? eligibleAfter : "";
        }

        public String getStatus() {
            return status;
        }

        public String getEligibleAfter() {
            return eligibleAfter;
        }
    }

    public ReviewEligibility checkReviewEligibility(int userId, int movieId) {
        if (userId <= 0 || movieId <= 0) {
            return new ReviewEligibility(ReviewEligibility.NO_TICKET, "");
        }
        String endedSql = "SELECT COUNT(*) FROM Bookings b "
                + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "WHERE b.user_id = ? AND s.movie_id = ? AND b.payment_status = 'PAID' "
                + "AND b.checked_in = 1 "
                + "AND DATEADD(SECOND, DATEDIFF(SECOND, CAST('00:00:00' AS TIME), s.end_time), CAST(s.show_date AS DATETIME)) <= GETDATE()";
        String checkedInSql = "SELECT TOP 1 s.show_date, s.end_time FROM Bookings b "
                + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "WHERE b.user_id = ? AND s.movie_id = ? AND b.payment_status = 'PAID' AND b.checked_in = 1 "
                + "ORDER BY s.show_date ASC, s.end_time ASC";
        String unCheckedSql = "SELECT COUNT(*) FROM Bookings b "
                + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "WHERE b.user_id = ? AND s.movie_id = ? AND b.payment_status = 'PAID' AND b.checked_in = 0";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(endedSql)) {
                ps.setInt(1, userId);
                ps.setInt(2, movieId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        return new ReviewEligibility(ReviewEligibility.ELIGIBLE, "");
                    }
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(checkedInSql)) {
                ps.setInt(1, userId);
                ps.setInt(2, movieId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        Date showDate = rs.getDate("show_date");
                        Time endTime = rs.getTime("end_time");
                        String formatted = "";
                        if (showDate != null && endTime != null) {
                            LocalDateTime ldt = LocalDateTime.of(showDate.toLocalDate(), endTime.toLocalTime());
                            formatted = ldt.format(DateTimeFormatter.ofPattern("HH:mm - dd/MM/yyyy"));
                        }
                        return new ReviewEligibility(ReviewEligibility.WAITING_SHOWTIME, formatted);
                    }
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(unCheckedSql)) {
                ps.setInt(1, userId);
                ps.setInt(2, movieId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        return new ReviewEligibility(ReviewEligibility.WAITING_CHECKIN, "");
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new ReviewEligibility(ReviewEligibility.NO_TICKET, "");
    }

    public boolean hasUserPaidForMovie(int userId, int movieId) {
        return ReviewEligibility.ELIGIBLE.equals(checkReviewEligibility(userId, movieId).getStatus());
    }

    public Booking createPendingBooking(int userId, int showtimeId, List<Integer> seatIds, String paymentMethod)
            throws SQLException, ClassNotFoundException {
        return createPendingBooking(userId, showtimeId, seatIds, Collections.emptyMap(), paymentMethod, null);
    }

    public Booking createPendingBooking(int userId, int showtimeId, List<Integer> seatIds,
            Map<Integer, Integer> comboQtyMap, String paymentMethod)
            throws SQLException, ClassNotFoundException {
        return createPendingBooking(userId, showtimeId, seatIds, comboQtyMap, paymentMethod, null);
    }

    public Booking createPendingBooking(int userId, int showtimeId, List<Integer> seatIds,
            Map<Integer, Integer> comboQtyMap, String paymentMethod, PricingService.PricingBreakdown pricing)
            throws SQLException, ClassNotFoundException {
        if (seatIds == null || seatIds.isEmpty()) {
            return null;
        }
        expireStalePendingBookings();
        String placeholders = String.join(",", Collections.nCopies(seatIds.size(), "?"));
        String conflictSql = "SELECT COUNT(*) FROM Tickets t "
                + "JOIN Bookings b ON t.booking_id = b.booking_id "
                + "WHERE b.showtime_id = ? AND b.payment_status IN ('PAID', 'PENDING') "
                + "AND t.seat_id IN (" + placeholders + ")";
        String lockConflictSql = "SELECT COUNT(*) FROM SeatLocks "
                + "WHERE showtime_id = ? AND user_id <> ? AND expires_at > GETDATE() "
                + "AND seat_id IN (" + placeholders + ")";

        String priceSql = "SELECT s.base_price, se.seat_id, se.price_modifier "
                + "FROM Showtimes s "
                + "JOIN Rooms r ON r.room_id = s.room_id "
                + "JOIN Seats se ON se.room_id = s.room_id "
                + "WHERE s.showtime_id = ? AND s.status = 'OPEN' AND r.status = 1 "
                + "AND ISNULL(se.status, 1) = 1 AND se.seat_type <> 'HIDDEN' "
                + "AND se.seat_id IN (" + placeholders + ")";

        String insertBookingSql = "INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, payment_status, payment_method) "
                + "VALUES (?, ?, ?, ?, 'PENDING', ?)";

        String insertTicketSql = "INSERT INTO Tickets (booking_id, seat_id, price) VALUES (?, ?, ?)";
        String insertComboSql = "INSERT INTO BookingCombos (booking_id, combo_id, quantity, unit_price, subtotal) VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement psConflict = conn.prepareStatement(conflictSql)) {
                    psConflict.setInt(1, showtimeId);
                    for (int i = 0; i < seatIds.size(); i++) {
                        psConflict.setInt(i + 2, seatIds.get(i));
                    }
                    try (ResultSet rs = psConflict.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return null;
                        }
                    }
                }

                try (PreparedStatement psLockConflict = conn.prepareStatement(lockConflictSql)) {
                    psLockConflict.setInt(1, showtimeId);
                    psLockConflict.setInt(2, userId);
                    for (int i = 0; i < seatIds.size(); i++) {
                        psLockConflict.setInt(i + 3, seatIds.get(i));
                    }
                    try (ResultSet rs = psLockConflict.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return null;
                        }
                    }
                }

                List<Integer> ticketSeatIds = new ArrayList<>();
                List<BigDecimal> ticketPrices = new ArrayList<>();
                BigDecimal totalAmount = BigDecimal.ZERO;

                try (PreparedStatement psPrice = conn.prepareStatement(priceSql)) {
                    psPrice.setInt(1, showtimeId);
                    for (int i = 0; i < seatIds.size(); i++) {
                        psPrice.setInt(i + 2, seatIds.get(i));
                    }
                    try (ResultSet rs = psPrice.executeQuery()) {
                        while (rs.next()) {
                            BigDecimal base = rs.getBigDecimal("base_price");
                            BigDecimal mod = rs.getBigDecimal("price_modifier");
                            BigDecimal unitPrice = pricing != null
                                    ? pricing.computeSeatPrice(base, mod)
                                    : base.add(mod != null ? mod : BigDecimal.ZERO);
                            ticketSeatIds.add(rs.getInt("seat_id"));
                            ticketPrices.add(unitPrice);
                            totalAmount = totalAmount.add(unitPrice);
                        }
                    }
                }

                if (ticketSeatIds.size() != seatIds.size()) {
                    conn.rollback();
                    return null;
                }

                List<Integer> comboIds = new ArrayList<>();
                List<Integer> comboQtys = new ArrayList<>();
                List<BigDecimal> comboPrices = new ArrayList<>();
                List<BigDecimal> comboSubtotals = new ArrayList<>();

                if (comboQtyMap != null && !comboQtyMap.isEmpty()) {
                    List<Integer> requestedIds = new ArrayList<>(comboQtyMap.keySet());
                    String comboPlaceholders = String.join(",", Collections.nCopies(requestedIds.size(), "?"));
                    String comboSql = "SELECT combo_id, price FROM Combos WHERE status = 1 AND combo_id IN (" + comboPlaceholders + ")";
                    try (PreparedStatement psCombo = conn.prepareStatement(comboSql)) {
                        for (int i = 0; i < requestedIds.size(); i++) {
                            psCombo.setInt(i + 1, requestedIds.get(i));
                        }
                        try (ResultSet rs = psCombo.executeQuery()) {
                            while (rs.next()) {
                                int cid = rs.getInt("combo_id");
                                int qty = comboQtyMap.getOrDefault(cid, 0);
                                if (qty < 1 || qty > MAX_QTY_PER_COMBO) {
                                    conn.rollback();
                                    return null;
                                }
                                BigDecimal unitPrice = rs.getBigDecimal("price");
                                BigDecimal subtotal = unitPrice.multiply(BigDecimal.valueOf(qty));
                                comboIds.add(cid);
                                comboQtys.add(qty);
                                comboPrices.add(unitPrice);
                                comboSubtotals.add(subtotal);
                                totalAmount = totalAmount.add(subtotal);
                            }
                        }
                    }
                }

                String bookingCode = "SVC" + (1000000 + RANDOM.nextInt(9000000));
                int bookingId = 0;

                try (PreparedStatement psInsert = conn.prepareStatement(insertBookingSql, Statement.RETURN_GENERATED_KEYS)) {
                    psInsert.setInt(1, userId);
                    psInsert.setInt(2, showtimeId);
                    psInsert.setString(3, bookingCode);
                    psInsert.setBigDecimal(4, totalAmount);
                    psInsert.setString(5, paymentMethod);
                    psInsert.executeUpdate();
                    try (ResultSet keys = psInsert.getGeneratedKeys()) {
                        if (keys.next()) {
                            bookingId = keys.getInt(1);
                        }
                    }
                }

                try (PreparedStatement psTicket = conn.prepareStatement(insertTicketSql)) {
                    for (int i = 0; i < ticketSeatIds.size(); i++) {
                        psTicket.setInt(1, bookingId);
                        psTicket.setInt(2, ticketSeatIds.get(i));
                        psTicket.setBigDecimal(3, ticketPrices.get(i));
                        psTicket.addBatch();
                    }
                    psTicket.executeBatch();
                }

                if (!comboIds.isEmpty()) {
                    try (PreparedStatement psBc = conn.prepareStatement(insertComboSql)) {
                        for (int i = 0; i < comboIds.size(); i++) {
                            psBc.setInt(1, bookingId);
                            psBc.setInt(2, comboIds.get(i));
                            psBc.setInt(3, comboQtys.get(i));
                            psBc.setBigDecimal(4, comboPrices.get(i));
                            psBc.setBigDecimal(5, comboSubtotals.get(i));
                            psBc.addBatch();
                        }
                        psBc.executeBatch();
                    }
                }

                try (PreparedStatement psDelLocks = conn.prepareStatement(
                        "DELETE FROM SeatLocks WHERE showtime_id = ? AND user_id = ?")) {
                    psDelLocks.setInt(1, showtimeId);
                    psDelLocks.setInt(2, userId);
                    psDelLocks.executeUpdate();
                }

                conn.commit();
                return getBookingByCode(bookingCode, userId);
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public int getMovieIdByBookingCode(String bookingCode, int userId) {
        if (bookingCode == null || bookingCode.trim().isEmpty()) {
            return -1;
        }
        String sql = "SELECT s.movie_id FROM Bookings b "
                + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "WHERE b.booking_code = ? AND b.user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode.trim());
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("movie_id");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean updateBookingStatus(String bookingCode, int userId, String newStatus) {
        if (bookingCode == null || (!"PAID".equals(newStatus) && !"CANCELLED".equals(newStatus))) {
            return false;
        }
        String sql;
        if ("PAID".equals(newStatus)) {
            sql = "UPDATE Bookings SET payment_status = ? "
                    + "WHERE booking_code = ? AND user_id = ? AND payment_status = 'PENDING'";
        } else {
            sql = "UPDATE b SET b.payment_status = ? "
                    + "FROM Bookings b "
                    + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                    + "WHERE b.booking_code = ? AND b.user_id = ? "
                    + "AND (b.payment_status = 'PENDING' "
                    + "     OR (b.payment_status = 'PAID' "
                    + "         AND DATEDIFF(MINUTE, GETDATE(), "
                    + "             DATEADD(SECOND, DATEDIFF(SECOND, CAST('00:00:00' AS TIME), s.start_time), CAST(s.show_date AS DATETIME))) >= 30))";
        }
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setString(2, bookingCode.trim());
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public Booking getBookingByCode(String bookingCode, int userId) {
        if (bookingCode == null || bookingCode.trim().isEmpty()) {
            return null;
        }
        expireStalePendingBookings();
        String sql = BOOKING_SELECT_SQL + "WHERE b.booking_code = ? AND b.user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode.trim());
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapBooking(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Booking> getBookingsByUserId(int userId) {
        expireStalePendingBookings();
        List<Booking> list = new ArrayList<>();
        String sql = BOOKING_SELECT_SQL + "WHERE b.user_id = ? ORDER BY b.booking_time DESC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapBooking(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private Booking mapBooking(ResultSet rs) throws SQLException {
        Booking bk = new Booking();
        bk.setBookingId(rs.getInt("booking_id"));
        bk.setUserId(rs.getInt("user_id"));
        bk.setShowtimeId(rs.getInt("showtime_id"));
        bk.setBookingCode(rs.getString("booking_code"));
        bk.setTotalAmount(rs.getBigDecimal("total_amount"));
        bk.setPaymentStatus(rs.getString("payment_status"));
        bk.setPaymentMethod(rs.getString("payment_method"));
        bk.setBookingTime(rs.getTimestamp("booking_time"));
        bk.setMovieTitle(rs.getNString("movie_title"));
        bk.setMovieEnTitle(rs.getNString("movie_en_title"));
        bk.setRoomName(rs.getNString("room_name"));
        bk.setRoomType(rs.getString("room_type"));
        bk.setShowDate(rs.getDate("show_date"));
        bk.setStartTime(rs.getTime("start_time"));
        bk.setTicketCount(rs.getInt("ticket_count"));
        bk.setComboCount(rs.getInt("combo_count"));
        bk.setTicketTotal(rs.getBigDecimal("ticket_total"));
        bk.setComboTotal(rs.getBigDecimal("combo_total"));
        bk.setComboSummary(rs.getNString("combo_summary"));
        bk.setSeatLabels(rs.getString("seat_labels"));
        return bk;
    }
}
