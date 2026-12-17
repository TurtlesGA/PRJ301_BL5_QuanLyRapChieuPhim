package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Combo;
import com.svc.model.Showtime;
import com.svc.service.PricingService;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

public class PosDAO {

    public static class PosException extends SQLException {
        private final String messageVi;
        private final String messageEn;

        public PosException(String messageVi, String messageEn) {
            super(messageVi);
            this.messageVi = messageVi;
            this.messageEn = messageEn;
        }

        public String getMessageVi() {
            return messageVi;
        }

        public String getMessageEn() {
            return messageEn;
        }
    }

    private static final Set<String> VALID_PAYMENT_METHODS = Set.of(
            "COUNTER_CASH", "COUNTER_QR", "COUNTER_CARD"
    );

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getOpenShowtimes(Date showDate) {
        String sql = "SELECT s.showtime_id, m.title, r.room_name, s.start_time, s.base_price "
                + "FROM Showtimes s "
                + "JOIN Movies m ON s.movie_id = m.movie_id "
                + "JOIN Rooms r ON s.room_id = r.room_id "
                + "WHERE s.show_date = ? AND s.status = 'OPEN' AND r.status = 1 "
                + "AND (s.show_date > CAST(GETDATE() AS DATE) "
                + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time >= CAST(GETDATE() AS TIME))) "
                + "ORDER BY s.start_time";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, showDate);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("showtimeId", rs.getInt("showtime_id"));
                    row.put("movieTitle", rs.getNString("title"));
                    row.put("roomName", rs.getNString("room_name"));
                    row.put("startTime", rs.getTime("start_time").toString().substring(0, 5));
                    row.put("basePrice", rs.getBigDecimal("base_price"));
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<String, Object> getShowtimeInfo(int showtimeId) {
        String sql = "SELECT s.showtime_id, m.title, r.room_name, s.show_date, s.start_time, s.base_price "
                + "FROM Showtimes s "
                + "JOIN Movies m ON s.movie_id = m.movie_id "
                + "JOIN Rooms r ON s.room_id = r.room_id "
                + "WHERE s.showtime_id = ? AND r.status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> info = new HashMap<>();
                    info.put("showtimeId", rs.getInt("showtime_id"));
                    info.put("movieTitle", rs.getNString("title"));
                    info.put("roomName", rs.getNString("room_name"));
                    info.put("showDate", rs.getDate("show_date"));
                    info.put("startTime", rs.getTime("start_time").toString().substring(0, 5));
                    info.put("basePrice", rs.getBigDecimal("base_price"));
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Showtime getShowtimeEntity(int showtimeId) {
        String sql = "SELECT showtime_id, movie_id, room_id, show_date, start_time, end_time, base_price, status "
                + "FROM Showtimes WHERE showtime_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Showtime s = new Showtime();
                    s.setShowtimeId(rs.getInt("showtime_id"));
                    s.setMovieId(rs.getInt("movie_id"));
                    s.setRoomId(rs.getInt("room_id"));
                    s.setShowDate(rs.getDate("show_date"));
                    s.setStartTime(rs.getTime("start_time"));
                    s.setEndTime(rs.getTime("end_time"));
                    s.setBasePrice(rs.getBigDecimal("base_price"));
                    s.setStatus(rs.getString("status"));
                    return s;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Map<String, List<Map<String, Object>>> getSeatsByRowForShowtime(int showtimeId) {
        new AdminRoomDAO().ensureSeatStatusColumn();
        Map<String, List<Map<String, Object>>> grouped = new LinkedHashMap<>();
        String expirePendingSql = "UPDATE Bookings SET payment_status = 'CANCELLED' "
                + "WHERE payment_status = 'PENDING' AND DATEADD(MINUTE, 10, booking_time) <= GETDATE()";
        String cleanupLocksSql = "DELETE FROM SeatLocks WHERE expires_at <= GETDATE()";
        String sql = "SELECT se.seat_id, LTRIM(RTRIM(se.seat_row)) AS seat_row, se.seat_number, "
                + "se.seat_type, se.price_modifier, s.base_price, ISNULL(se.status, 1) AS seat_status, "
                + "(s.base_price + se.price_modifier) AS seat_price, "
                + "CASE WHEN EXISTS (SELECT 1 FROM Tickets t JOIN Bookings b ON b.booking_id = t.booking_id "
                + "  WHERE t.seat_id = se.seat_id AND b.showtime_id = ? AND b.payment_status = 'PAID') "
                + "THEN 1 ELSE 0 END AS is_booked, "
                + "CASE WHEN EXISTS (SELECT 1 FROM Tickets t JOIN Bookings b ON b.booking_id = t.booking_id "
                + "  WHERE t.seat_id = se.seat_id AND b.showtime_id = ? AND b.payment_status = 'PENDING' "
                + "  AND DATEADD(MINUTE, 10, b.booking_time) > GETDATE()) "
                + "OR EXISTS (SELECT 1 FROM SeatLocks sl WHERE sl.seat_id = se.seat_id "
                + "  AND sl.showtime_id = ? AND sl.expires_at > GETDATE()) "
                + "THEN 1 ELSE 0 END AS is_locked "
                + "FROM Seats se "
                + "JOIN Showtimes s ON s.room_id = se.room_id "
                + "WHERE s.showtime_id = ? "
                + "ORDER BY se.seat_row, se.seat_number";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psExp = conn.prepareStatement(expirePendingSql);
                 PreparedStatement psLock = conn.prepareStatement(cleanupLocksSql)) {
                psExp.executeUpdate();
                psLock.executeUpdate();
            }
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, showtimeId);
                ps.setInt(2, showtimeId);
                ps.setInt(3, showtimeId);
                ps.setInt(4, showtimeId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        String rowKey = rs.getString("seat_row");
                        boolean booked = rs.getInt("is_booked") == 1;
                        boolean locked = !booked && rs.getInt("is_locked") == 1;
                        String seatType = rs.getString("seat_type");
                        boolean active = rs.getInt("seat_status") == 1;
                        boolean hidden = "HIDDEN".equalsIgnoreCase(seatType);
                        Map<String, Object> seat = new HashMap<>();
                        seat.put("seatId", rs.getInt("seat_id"));
                        seat.put("seatRow", rowKey);
                        seat.put("seatNumber", rs.getInt("seat_number"));
                        seat.put("label", rowKey + rs.getInt("seat_number"));
                        seat.put("seatType", seatType);
                        seat.put("seatTypeLower", seatType != null ? seatType.toLowerCase() : "standard");
                        seat.put("basePrice", rs.getBigDecimal("base_price"));
                        seat.put("priceModifier", rs.getBigDecimal("price_modifier"));
                        seat.put("price", rs.getBigDecimal("seat_price"));
                        seat.put("booked", booked);
                        seat.put("locked", locked);
                        seat.put("active", active);
                        seat.put("hidden", hidden);
                        grouped.computeIfAbsent(rowKey, k -> new ArrayList<>()).add(seat);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return grouped;
    }

    public String createCounterBooking(int staffUserId, int showtimeId, int[] seatIds,
                                       String audienceType, Map<Integer, Integer> comboQtyMap,
                                       String paymentMethod) throws Exception {
        new AdminRoomDAO().ensureSeatStatusColumn();
        if (seatIds == null || seatIds.length == 0) {
            throw new PosException("Vui lòng chọn ít nhất một ghế.", "Please select at least one seat.");
        }
        if (seatIds.length > 10) {
            throw new PosException("Tối đa 10 ghế cho mỗi giao dịch.", "Maximum 10 seats per transaction.");
        }
        String resolvedMethod = (paymentMethod != null && VALID_PAYMENT_METHODS.contains(paymentMethod.trim().toUpperCase()))
                ? paymentMethod.trim().toUpperCase()
                : "COUNTER_CASH";

        String bookingCode = "POS" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        Connection conn = dbContext.getConnection();
        try {
            conn.setAutoCommit(false);

            try (PreparedStatement psExp = conn.prepareStatement(
                    "UPDATE Bookings SET payment_status = 'CANCELLED' "
                    + "WHERE payment_status = 'PENDING' AND DATEADD(MINUTE, 10, booking_time) <= GETDATE()");
                 PreparedStatement psCleanLock = conn.prepareStatement(
                    "DELETE FROM SeatLocks WHERE expires_at <= GETDATE()")) {
                psExp.executeUpdate();
                psCleanLock.executeUpdate();
            }

            String showSql = "SELECT s.room_id, s.show_date, s.start_time, s.base_price "
                    + "FROM Showtimes s JOIN Rooms r ON r.room_id = s.room_id "
                    + "WHERE s.showtime_id = ? AND s.status = 'OPEN' AND r.status = 1 "
                    + "AND (s.show_date > CAST(GETDATE() AS DATE) "
                    + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time >= CAST(GETDATE() AS TIME)))";
            int roomId;
            Showtime showtimeObj = new Showtime();
            showtimeObj.setShowtimeId(showtimeId);
            try (PreparedStatement psShow = conn.prepareStatement(showSql)) {
                psShow.setInt(1, showtimeId);
                try (ResultSet rsShow = psShow.executeQuery()) {
                    if (!rsShow.next()) {
                        throw new PosException("Suất chiếu đã đóng hoặc đã qua giờ chiếu.", "Showtime is closed or has already ended.");
                    }
                    roomId = rsShow.getInt("room_id");
                    showtimeObj.setRoomId(roomId);
                    showtimeObj.setShowDate(rsShow.getDate("show_date"));
                    showtimeObj.setStartTime(rsShow.getTime("start_time"));
                    showtimeObj.setBasePrice(rsShow.getBigDecimal("base_price"));
                }
            }

            PricingService.PricingBreakdown pricingBreakdown = new PricingService().evaluate(showtimeObj, audienceType);

            String seatValidateSql = "SELECT CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number) AS label, "
                    + "s.base_price, se.price_modifier "
                    + "FROM Seats se JOIN Showtimes s ON s.room_id = se.room_id "
                    + "WHERE s.showtime_id = ? AND se.seat_id = ? AND se.room_id = ? "
                    + "AND ISNULL(se.status, 1) = 1 AND se.seat_type <> 'HIDDEN'";
            String paidCheckSql = "SELECT 1 FROM Tickets t WITH (UPDLOCK, HOLDLOCK) "
                    + "JOIN Bookings b ON b.booking_id = t.booking_id "
                    + "WHERE t.seat_id = ? AND b.showtime_id = ? AND b.payment_status = 'PAID'";
            String pendingCheckSql = "SELECT 1 FROM Tickets t WITH (UPDLOCK, HOLDLOCK) "
                    + "JOIN Bookings b ON b.booking_id = t.booking_id "
                    + "WHERE t.seat_id = ? AND b.showtime_id = ? AND b.payment_status = 'PENDING'";
            String lockCheckSql = "SELECT 1 FROM SeatLocks WITH (UPDLOCK, HOLDLOCK) "
                    + "WHERE seat_id = ? AND showtime_id = ? AND expires_at > GETDATE()";

            BigDecimal total = BigDecimal.ZERO;
            BigDecimal[] prices = new BigDecimal[seatIds.length];

            for (int i = 0; i < seatIds.length; i++) {
                int seatId = seatIds[i];
                String label;
                try (PreparedStatement psSeat = conn.prepareStatement(seatValidateSql)) {
                    psSeat.setInt(1, showtimeId);
                    psSeat.setInt(2, seatId);
                    psSeat.setInt(3, roomId);
                    try (ResultSet rsSeat = psSeat.executeQuery()) {
                        if (!rsSeat.next()) {
                            throw new PosException("Ghế không hợp lệ hoặc đang bảo trì.", "Selected seat is invalid or under maintenance.");
                        }
                        label = rsSeat.getString("label");
                        prices[i] = pricingBreakdown.computeSeatPrice(
                                rsSeat.getBigDecimal("base_price"),
                                rsSeat.getBigDecimal("price_modifier")
                        );
                        total = total.add(prices[i]);
                    }
                }
                try (PreparedStatement ps = conn.prepareStatement(paidCheckSql)) {
                    ps.setInt(1, seatId);
                    ps.setInt(2, showtimeId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            throw new PosException("Ghế " + label + " đã có người mua, vui lòng chọn ghế khác.",
                                    "Seat " + label + " is already sold, please pick another.");
                        }
                    }
                }
                try (PreparedStatement psPending = conn.prepareStatement(pendingCheckSql)) {
                    psPending.setInt(1, seatId);
                    psPending.setInt(2, showtimeId);
                    try (ResultSet rsPending = psPending.executeQuery()) {
                        if (rsPending.next()) {
                            throw new PosException("Ghế " + label + " đang chờ thanh toán online, vui lòng chọn ghế khác.",
                                    "Seat " + label + " has a pending online payment, please pick another.");
                        }
                    }
                }
                try (PreparedStatement psLock = conn.prepareStatement(lockCheckSql)) {
                    psLock.setInt(1, seatId);
                    psLock.setInt(2, showtimeId);
                    try (ResultSet rsLock = psLock.executeQuery()) {
                        if (rsLock.next()) {
                            throw new PosException("Ghế " + label + " đang được khách khác giữ, vui lòng chọn ghế khác.",
                                    "Seat " + label + " is currently held by another customer.");
                        }
                    }
                }
            }

            List<Integer> comboIds = new ArrayList<>();
            List<Integer> comboQtys = new ArrayList<>();
            List<BigDecimal> comboPrices = new ArrayList<>();
            List<BigDecimal> comboSubs = new ArrayList<>();
            if (comboQtyMap != null && !comboQtyMap.isEmpty()) {
                Map<Integer, Combo> activeCombos = new ComboDAO().getActiveComboMap();
                for (Map.Entry<Integer, Integer> entry : comboQtyMap.entrySet()) {
                    Combo combo = activeCombos.get(entry.getKey());
                    int qty = entry.getValue() != null ? entry.getValue() : 0;
                    if (combo != null && qty > 0) {
                        qty = Math.min(qty, 8);
                        BigDecimal sub = combo.getPrice().multiply(BigDecimal.valueOf(qty));
                        comboIds.add(combo.getComboId());
                        comboQtys.add(qty);
                        comboPrices.add(combo.getPrice());
                        comboSubs.add(sub);
                        total = total.add(sub);
                    }
                }
            }

            String bookingSql = "INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, "
                    + "payment_status, payment_method, checked_in, booking_time) "
                    + "VALUES (?, ?, ?, ?, 'PAID', ?, 0, GETDATE())";
            int bookingId;
            try (PreparedStatement ps = conn.prepareStatement(bookingSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, staffUserId);
                ps.setInt(2, showtimeId);
                ps.setString(3, bookingCode);
                ps.setBigDecimal(4, total);
                ps.setString(5, resolvedMethod);
                ps.executeUpdate();
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    keys.next();
                    bookingId = keys.getInt(1);
                }
            }

            String ticketSql = "INSERT INTO Tickets (booking_id, seat_id, price) VALUES (?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(ticketSql)) {
                for (int i = 0; i < seatIds.length; i++) {
                    ps.setInt(1, bookingId);
                    ps.setInt(2, seatIds[i]);
                    ps.setBigDecimal(3, prices[i]);
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            if (!comboIds.isEmpty()) {
                String comboSql = "INSERT INTO BookingCombos (booking_id, combo_id, quantity, unit_price, subtotal) "
                        + "VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement psCombo = conn.prepareStatement(comboSql)) {
                    for (int i = 0; i < comboIds.size(); i++) {
                        psCombo.setInt(1, bookingId);
                        psCombo.setInt(2, comboIds.get(i));
                        psCombo.setInt(3, comboQtys.get(i));
                        psCombo.setBigDecimal(4, comboPrices.get(i));
                        psCombo.setBigDecimal(5, comboSubs.get(i));
                        psCombo.addBatch();
                    }
                    psCombo.executeBatch();
                }
            }

            conn.commit();
            return bookingCode;
        } catch (Exception e) {
            conn.rollback();
            throw e;
        } finally {
            conn.setAutoCommit(true);
            conn.close();
        }
    }

    public Map<String, Object> getTodayShiftSales(int staffUserId) {
        Map<String, Object> result = new HashMap<>();
        List<Map<String, Object>> sales = new ArrayList<>();
        BigDecimal totalRevenue = BigDecimal.ZERO;
        BigDecimal cashTotal = BigDecimal.ZERO;
        BigDecimal qrTotal = BigDecimal.ZERO;
        BigDecimal cardTotal = BigDecimal.ZERO;

        String sql = "SELECT b.booking_code, b.total_amount, b.payment_method, b.booking_time, b.checked_in, "
                + "m.title AS movie_title, r.room_name, s.start_time, "
                + "(SELECT STRING_AGG(CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number), ', ') "
                + " WITHIN GROUP (ORDER BY se.seat_row ASC, se.seat_number ASC) "
                + " FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
                + " WHERE t.booking_id = b.booking_id) AS seat_labels, "
                + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', bc.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY bc.booking_combo_id ASC) "
                + " FROM BookingCombos bc JOIN Combos c ON bc.combo_id = c.combo_id "
                + " WHERE bc.booking_id = b.booking_id) AS combo_summary, "
                + "(SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', bc.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY bc.booking_combo_id ASC) "
                + " FROM BookingCombos bc JOIN Combos c ON bc.combo_id = c.combo_id "
                + " WHERE bc.booking_id = b.booking_id) AS combo_summary_en "
                + "FROM Bookings b "
                + "JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "JOIN Movies m ON s.movie_id = m.movie_id "
                + "JOIN Rooms r ON s.room_id = r.room_id "
                + "WHERE CAST(b.booking_time AS DATE) = CAST(GETDATE() AS DATE) "
                + "AND b.payment_status = 'PAID' AND b.payment_method LIKE 'COUNTER%' AND b.user_id = ? "
                + "ORDER BY b.booking_time DESC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staffUserId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BigDecimal amt = rs.getBigDecimal("total_amount");
                    if (amt == null) amt = BigDecimal.ZERO;
                    String pm = rs.getString("payment_method");
                    if ("COUNTER_QR".equalsIgnoreCase(pm)) {
                        qrTotal = qrTotal.add(amt);
                    } else if ("COUNTER_CARD".equalsIgnoreCase(pm)) {
                        cardTotal = cardTotal.add(amt);
                    } else {
                        cashTotal = cashTotal.add(amt);
                    }
                    totalRevenue = totalRevenue.add(amt);

                    Map<String, Object> row = new HashMap<>();
                    row.put("bookingCode", rs.getString("booking_code"));
                    row.put("movieTitle", rs.getNString("movie_title"));
                    row.put("roomName", rs.getNString("room_name"));
                    row.put("startTime", rs.getTime("start_time") != null ? rs.getTime("start_time").toString().substring(0, 5) : "");
                    row.put("seatLabels", rs.getString("seat_labels"));
                    row.put("comboSummary", rs.getNString("combo_summary"));
                    row.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                    row.put("paymentMethod", pm);
                    row.put("totalAmount", amt);
                    row.put("bookingTime", rs.getTimestamp("booking_time"));
                    row.put("checkedIn", rs.getBoolean("checked_in"));
                    sales.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        result.put("sales", sales);
        result.put("count", sales.size());
        result.put("totalRevenue", totalRevenue);
        result.put("cashTotal", cashTotal);
        result.put("qrTotal", qrTotal);
        result.put("cardTotal", cardTotal);
        return result;
    }

    public boolean cancelCounterBooking(int staffUserId, String bookingCode) {
        if (bookingCode == null || bookingCode.isBlank()) {
            return false;
        }
        String sql = "UPDATE Bookings SET payment_status = 'CANCELLED' "
                + "WHERE booking_code = ? AND payment_method LIKE 'COUNTER%' "
                + "AND payment_status = 'PAID' AND checked_in = 0 AND user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode.trim());
            ps.setInt(2, staffUserId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
