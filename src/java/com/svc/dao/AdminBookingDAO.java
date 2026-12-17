package com.svc.dao;

import com.svc.context.DBContext;
import static com.svc.util.SqlOrderUtil.naturalOrderExpr;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

public class AdminBookingDAO {

    private static final long PENDING_LOCK_MS = 10 * 60 * 1000L;
    private static final Map<String, String> SORT_COLUMNS = Map.of(
            "id", "order_id",
            "code", "order_code",
            "type", "display_type",
            "user", "username",
            "title", "item_title",
            "total", "total_amount",
            "status", "payment_status",
            "time", "order_time"
    );
    private final DBContext dbContext = new DBContext();

    private static final String COMBINED_SELECT =
            "SELECT order_id, order_code, order_type, display_type, username, item_title, item_en_title, "
            + "room_name, show_date, start_time, seat_labels, combo_labels, combo_en_labels, "
            + "total_amount, payment_status, payment_method, is_done, order_time "
            + "FROM ("
            + "  SELECT b.booking_id AS order_id, b.booking_code AS order_code, 'TICKET' AS order_type, "
            + "         CASE WHEN EXISTS (SELECT 1 FROM BookingCombos bc WHERE bc.booking_id = b.booking_id) "
            + "              THEN 'TICKET_COMBO' ELSE 'TICKET' END AS display_type, "
            + "         u.username, m.title AS item_title, "
            + "         COALESCE(mt.title, m.title) AS item_en_title, "
            + "         r.room_name, s.show_date, s.start_time, "
            + "         STUFF((SELECT ', ' + CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number) "
            + "                FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
            + "                WHERE t.booking_id = b.booking_id "
            + "                ORDER BY se.seat_row ASC, se.seat_number ASC "
            + "                FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS seat_labels, "
            + "         STUFF((SELECT ', ' + CONCAT(cb.combo_name, ' x', bc.quantity) "
            + "                FROM BookingCombos bc JOIN Combos cb ON cb.combo_id = bc.combo_id "
            + "                WHERE bc.booking_id = b.booking_id "
            + "                FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS combo_labels, "
            + "         STUFF((SELECT ', ' + CONCAT(COALESCE(cb.combo_name_en, cb.combo_name), ' x', bc.quantity) "
            + "                FROM BookingCombos bc JOIN Combos cb ON cb.combo_id = bc.combo_id "
            + "                WHERE bc.booking_id = b.booking_id "
            + "                FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS combo_en_labels, "
            + "         b.total_amount, b.payment_status, b.payment_method, b.checked_in AS is_done, "
            + "         b.booking_time AS order_time "
            + "  FROM Bookings b "
            + "  JOIN Users u ON u.user_id = b.user_id "
            + "  LEFT JOIN Showtimes s ON s.showtime_id = b.showtime_id "
            + "  LEFT JOIN Movies m ON m.movie_id = s.movie_id "
            + "  LEFT JOIN MovieTranslations mt ON mt.movie_id = m.movie_id AND mt.lang_code = 'en' "
            + "  LEFT JOIN Rooms r ON r.room_id = s.room_id "
            + "  UNION ALL "
            + "  SELECT c.combo_order_id AS order_id, c.order_code AS order_code, 'FNB' AS order_type, "
            + "         'FNB' AS display_type, "
            + "         u.username, "
            + "         STUFF((SELECT ', ' + CONCAT(cb.combo_name, ' x', coi.quantity) "
            + "                FROM ComboOrderItems coi JOIN Combos cb ON cb.combo_id = coi.combo_id "
            + "                WHERE coi.combo_order_id = c.combo_order_id "
            + "                FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS item_title, "
            + "         STUFF((SELECT ', ' + CONCAT(COALESCE(cb.combo_name_en, cb.combo_name), ' x', coi.quantity) "
            + "                FROM ComboOrderItems coi JOIN Combos cb ON cb.combo_id = coi.combo_id "
            + "                WHERE coi.combo_order_id = c.combo_order_id "
            + "                FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS item_en_title, "
            + "         NULL AS room_name, NULL AS show_date, NULL AS start_time, NULL AS seat_labels, "
            + "         NULL AS combo_labels, NULL AS combo_en_labels, "
            + "         c.total_amount, c.payment_status, c.payment_method, c.picked_up AS is_done, "
            + "         c.created_at AS order_time "
            + "  FROM ComboOrders c "
            + "  JOIN Users u ON u.user_id = c.user_id "
            + ") AS combined ";

    public int countOrders(String typeFilter, String statusFilter) {
        new ComboOrderDAO().ensurePickedUpColumn();
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM (")
                .append("SELECT 'TICKET' AS order_type, payment_status FROM Bookings ")
                .append("UNION ALL ")
                .append("SELECT 'FNB' AS order_type, payment_status FROM ComboOrders")
                .append(") AS c WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, typeFilter, statusFilter);
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            return countBookingsOnlyFallback(typeFilter, statusFilter);
        }
        return 0;
    }

    private int countBookingsOnlyFallback(String typeFilter, String statusFilter) {
        if ("FNB".equals(typeFilter)) return 0;
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM Bookings WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if ("PENDING".equals(statusFilter) || "PAID".equals(statusFilter) || "CANCELLED".equals(statusFilter)) {
            sql.append(" AND payment_status = ?");
            params.add(statusFilter);
        }
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return 0;
    }

    private String buildOrderBy(String sortKey, String sortDir) {
        String col = SORT_COLUMNS.getOrDefault(sortKey, "order_time");
        String dir = "asc".equalsIgnoreCase(sortDir) ? "ASC" : "DESC";
        if ("order_time".equals(col)) {
            if ("DESC".equals(dir)) {
                return " ORDER BY CASE WHEN order_time <= GETDATE() THEN 0 ELSE 1 END ASC, order_time DESC, order_id DESC";
            }
            return " ORDER BY order_time ASC, order_id ASC";
        }
        if ("order_id".equals(col)) {
            return " ORDER BY order_id " + dir + ", order_time DESC";
        }
        String expr = ("username".equals(col) || "order_code".equals(col))
                ? naturalOrderExpr(col, dir)
                : (col + " " + dir);
        return " ORDER BY " + expr + ", CASE WHEN order_time <= GETDATE() THEN 0 ELSE 1 END ASC, order_time DESC, order_id DESC";
    }

    public List<Map<String, Object>> getOrdersPaged(String typeFilter, String statusFilter, int offset, int limit, String sortKey, String sortDir) {
        new ComboOrderDAO().ensurePickedUpColumn();
        StringBuilder sql = new StringBuilder(COMBINED_SELECT).append(" WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, typeFilter, statusFilter);
        sql.append(buildOrderBy(sortKey, sortDir)).append(" OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
        params.add(Math.max(0, offset));
        params.add(Math.max(1, limit));

        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapOrderRow(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            return getBookingsOnlyFallback(typeFilter, statusFilter, offset, limit, sortKey, sortDir);
        }
        return list;
    }

    public List<Map<String, Object>> getAllOrdersSorted(String typeFilter, String statusFilter, String sortKey, String sortDir) {
        new ComboOrderDAO().ensurePickedUpColumn();
        StringBuilder sql = new StringBuilder(COMBINED_SELECT).append(" WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, typeFilter, statusFilter);
        sql.append(buildOrderBy(sortKey, sortDir));

        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapOrderRow(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            return getBookingsOnlyFallback(typeFilter, statusFilter, 0, Integer.MAX_VALUE, sortKey, sortDir);
        }
        return list;
    }

    private List<Map<String, Object>> getBookingsOnlyFallback(String typeFilter, String statusFilter,
            int offset, int limit, String sortKey, String sortDir) {
        if ("FNB".equals(typeFilter)) return new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT order_id, order_code, order_type, display_type, username, item_title, item_en_title, "
                + "room_name, show_date, start_time, seat_labels, combo_labels, combo_en_labels, "
                + "total_amount, payment_status, payment_method, is_done, order_time "
                + "FROM ("
                + "  SELECT b.booking_id AS order_id, b.booking_code AS order_code, 'TICKET' AS order_type, "
                + "         'TICKET' AS display_type, u.username, m.title AS item_title, m.title AS item_en_title, "
                + "         r.room_name, s.show_date, s.start_time, "
                + "         STUFF((SELECT ', ' + CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number) "
                + "                FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
                + "                WHERE t.booking_id = b.booking_id "
                + "                ORDER BY se.seat_row ASC, se.seat_number ASC "
                + "                FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS seat_labels, "
                + "         NULL AS combo_labels, NULL AS combo_en_labels, "
                + "         b.total_amount, b.payment_status, b.payment_method, b.checked_in AS is_done, "
                + "         b.booking_time AS order_time "
                + "  FROM Bookings b "
                + "  JOIN Users u ON u.user_id = b.user_id "
                + "  LEFT JOIN Showtimes s ON s.showtime_id = b.showtime_id "
                + "  LEFT JOIN Movies m ON m.movie_id = s.movie_id "
                + "  LEFT JOIN Rooms r ON r.room_id = s.room_id "
                + ") AS combined WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, typeFilter, statusFilter);
        sql.append(buildOrderBy(sortKey, sortDir));
        if (limit < Integer.MAX_VALUE) {
            sql.append(" OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
            params.add(Math.max(0, offset));
            params.add(Math.max(1, limit));
        }
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapOrderRow(rs));
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return list;
    }

    private Map<String, Object> mapOrderRow(ResultSet rs) throws Exception {
        Map<String, Object> row = new HashMap<>();
        Timestamp ts = rs.getTimestamp("order_time");
        String status = rs.getString("payment_status");
        boolean isDone = rs.getBoolean("is_done");
        row.put("orderId", rs.getInt("order_id"));
        row.put("bookingCode", rs.getString("order_code"));
        row.put("orderType", rs.getString("order_type"));
        row.put("username", rs.getString("username"));
        row.put("itemTitle", rs.getNString("item_title"));
        row.put("itemEnTitle", rs.getNString("item_en_title"));
        row.put("roomName", rs.getNString("room_name"));
        row.put("showDate", rs.getDate("show_date"));
        row.put("startTime", rs.getTime("start_time") != null ? Objects.toString(rs.getTime("start_time"), "").substring(0, 5) : "");
        row.put("seatLabels", rs.getString("seat_labels"));
        String comboLabels = rs.getNString("combo_labels");
        String comboEnLabels = rs.getNString("combo_en_labels");
        row.put("comboLabels", comboLabels);
        row.put("comboEnLabels", comboEnLabels);
        row.put("hasCombo", comboLabels != null && !comboLabels.isBlank());
        row.put("totalAmount", rs.getBigDecimal("total_amount"));
        row.put("paymentStatus", status);
        row.put("paymentMethod", rs.getString("payment_method"));
        row.put("checkedIn", isDone);
        row.put("bookingTime", ts);
        row.put("expiresAtMs", ("PENDING".equals(status) && ts != null) ? (ts.getTime() + PENDING_LOCK_MS) : 0L);
        row.put("cancellable", "PENDING".equals(status) || ("PAID".equals(status) && !isDone));
        return row;
    }

    public Map<String, Object> findBookingStatus(int bookingId) {
        String sql = "SELECT booking_code, showtime_id, payment_status, checked_in FROM Bookings WHERE booking_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> info = new HashMap<>();
                    info.put("code", rs.getString("booking_code"));
                    info.put("showtimeId", rs.getInt("showtime_id"));
                    info.put("paymentStatus", rs.getString("payment_status"));
                    info.put("isDone", rs.getBoolean("checked_in"));
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Map<String, Object> findComboOrderStatus(int comboOrderId) {
        String sql = "SELECT order_code, payment_status, picked_up FROM ComboOrders WHERE combo_order_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comboOrderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> info = new HashMap<>();
                    info.put("code", rs.getString("order_code"));
                    info.put("paymentStatus", rs.getString("payment_status"));
                    info.put("isDone", rs.getBoolean("picked_up"));
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean cancelBooking(int bookingId) {
        String sql = "UPDATE Bookings SET payment_status = 'CANCELLED' "
                + "WHERE booking_id = ? AND payment_status <> 'CANCELLED' AND checked_in = 0";
        String unlockSql = "DELETE sl FROM SeatLocks sl "
                + "JOIN Tickets t ON t.seat_id = sl.seat_id "
                + "JOIN Bookings b ON b.booking_id = t.booking_id "
                + "WHERE b.booking_id = ? AND sl.showtime_id = b.showtime_id";
        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, bookingId);
                if (ps.executeUpdate() <= 0) {
                    conn.rollback();
                    return false;
                }
            }
            try (PreparedStatement ps2 = conn.prepareStatement(unlockSql)) {
                ps2.setInt(1, bookingId);
                ps2.executeUpdate();
            }
            conn.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancelComboOrder(int comboOrderId) {
        String sql = "UPDATE ComboOrders SET payment_status = 'CANCELLED' "
                + "WHERE combo_order_id = ? AND payment_status <> 'CANCELLED' AND picked_up = 0";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comboOrderId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int countCleanableHistory() {
        String sql = "SELECT "
                + "(SELECT COUNT(*) FROM Bookings b JOIN Users u ON u.user_id = b.user_id WHERE u.role = 'Admin') "
                + "+ (SELECT COUNT(*) FROM ComboOrders c JOIN Users u ON u.user_id = c.user_id WHERE u.role = 'Admin')";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int[] cleanupHistory() {
        int deletedBookings = 0;
        int deletedComboOrders = 0;
        String sqlLocks = "DELETE FROM SeatLocks WHERE user_id IN (SELECT user_id FROM Users WHERE role = 'Admin')";
        String sqlBookings = "DELETE FROM Bookings WHERE user_id IN (SELECT user_id FROM Users WHERE role = 'Admin')";
        String sqlCombos = "DELETE FROM ComboOrders WHERE user_id IN (SELECT user_id FROM Users WHERE role = 'Admin')";
        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = conn.prepareStatement(sqlLocks)) {
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = conn.prepareStatement(sqlBookings)) {
                    deletedBookings = ps.executeUpdate();
                }
                try (PreparedStatement ps = conn.prepareStatement(sqlCombos)) {
                    deletedComboOrders = ps.executeUpdate();
                }
                conn.commit();
            } catch (Exception ex) {
                conn.rollback();
                throw ex;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new int[]{deletedBookings, deletedComboOrders};
    }

    private void appendFilters(StringBuilder sql, List<Object> params, String typeFilter, String statusFilter) {
        if ("TICKET".equals(typeFilter) || "FNB".equals(typeFilter)) {
            sql.append(" AND order_type = ?");
            params.add(typeFilter);
        }
        if ("PENDING".equals(statusFilter) || "PAID".equals(statusFilter) || "CANCELLED".equals(statusFilter)) {
            sql.append(" AND payment_status = ?");
            params.add(statusFilter);
        }
    }

    private void bindParams(PreparedStatement ps, List<Object> params) throws Exception {
        for (int i = 0; i < params.size(); i++) {
            Object val = params.get(i);
            if (val instanceof Integer) {
                ps.setInt(i + 1, (Integer) val);
            } else {
                ps.setString(i + 1, String.valueOf(val));
            }
        }
    }
}
