package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

public class StaffCheckinDAO {

    private static final String PAID_STATUS = "PAID";
    private final DBContext dbContext = new DBContext();

    public Map<String, Object> findByBookingCode(String bookingCode) {
        String sql = "SELECT b.booking_code, b.payment_status, b.checked_in, "
                + "m.title AS movie_title, r.room_name, s.show_date, s.start_time, "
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
                + "LEFT JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "LEFT JOIN Movies m ON s.movie_id = m.movie_id "
                + "LEFT JOIN Rooms r ON s.room_id = r.room_id "
                + "WHERE b.booking_code = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String status = rs.getString("payment_status");
                    boolean paid = PAID_STATUS.equals(status);
                    boolean checkedIn = rs.getBoolean("checked_in");

                    Map<String, Object> info = new HashMap<>();
                    info.put("orderType", "BOOKING");
                    info.put("bookingCode", rs.getString("booking_code"));
                    info.put("movieTitle", rs.getNString("movie_title"));
                    info.put("roomName", rs.getNString("room_name"));
                    info.put("showDate", rs.getDate("show_date"));
                    info.put("startTime", rs.getTime("start_time") != null ? Objects.toString(rs.getTime("start_time"), "").substring(0, 5) : "");
                    info.put("seatLabels", rs.getString("seat_labels"));
                    info.put("comboSummary", rs.getNString("combo_summary"));
                    info.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                    info.put("paymentStatus", status);
                    info.put("checkedIn", checkedIn);
                    info.put("canCheckIn", paid && !checkedIn);
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean markCheckedIn(String bookingCode) {
        String sql = "UPDATE Bookings SET checked_in = 1 "
                + "WHERE booking_code = ? AND checked_in = 0 AND payment_status = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode);
            ps.setString(2, PAID_STATUS);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Map<String, Object> findComboOrderByCode(String orderCode) {
        new ComboOrderDAO().ensurePickedUpColumn();
        String sql = "SELECT co.order_code, co.total_amount, co.payment_status, co.payment_method, "
                + "co.created_at, co.picked_up, "
                + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', coi.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + " WHERE coi.combo_order_id = co.combo_order_id) AS combo_summary, "
                + "(SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', coi.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + " WHERE coi.combo_order_id = co.combo_order_id) AS combo_summary_en "
                + "FROM ComboOrders co WHERE co.order_code = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String status = rs.getString("payment_status");
                    boolean paid = PAID_STATUS.equals(status);
                    boolean pickedUp = rs.getBoolean("picked_up");
                    Map<String, Object> info = new HashMap<>();
                    info.put("orderType", "COMBO_ORDER");
                    info.put("orderCode", rs.getString("order_code"));
                    info.put("comboSummary", rs.getNString("combo_summary"));
                    info.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                    info.put("totalAmount", rs.getBigDecimal("total_amount"));
                    info.put("paymentStatus", status);
                    info.put("paymentMethod", rs.getString("payment_method"));
                    info.put("createdAt", rs.getTimestamp("created_at"));
                    info.put("pickedUp", pickedUp);
                    info.put("canPickUp", paid && !pickedUp);
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean markComboOrderPickedUp(String orderCode) {
        new ComboOrderDAO().ensurePickedUpColumn();
        String sql = "UPDATE ComboOrders SET picked_up = 1 "
                + "WHERE order_code = ? AND picked_up = 0 AND payment_status = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderCode);
            ps.setString(2, PAID_STATUS);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public Map<String, Object> findReceiptByCode(String bookingCode) {
        String sql = "SELECT b.booking_code, b.total_amount, b.payment_method, b.booking_time, "
                + "m.title AS movie_title, r.room_name, s.show_date, s.start_time, "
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
                + "WHERE b.booking_code = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookingCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> info = new HashMap<>();
                    info.put("receiptType", "BOOKING");
                    info.put("bookingCode", rs.getString("booking_code"));
                    info.put("movieTitle", rs.getNString("movie_title"));
                    info.put("roomName", rs.getNString("room_name"));
                    info.put("showDate", rs.getDate("show_date"));
                    info.put("startTime", rs.getTime("start_time") != null ? Objects.toString(rs.getTime("start_time"), "").substring(0, 5) : "");
                    info.put("seatLabels", rs.getString("seat_labels"));
                    info.put("comboSummary", rs.getNString("combo_summary"));
                    info.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                    info.put("totalAmount", rs.getBigDecimal("total_amount"));
                    info.put("paymentMethod", rs.getString("payment_method"));
                    info.put("bookingTime", rs.getTimestamp("booking_time"));
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        String comboSql = "SELECT co.order_code, co.total_amount, co.payment_method, co.created_at, "
                + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', coi.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + " WHERE coi.combo_order_id = co.combo_order_id) AS combo_summary, "
                + "(SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', coi.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + " WHERE coi.combo_order_id = co.combo_order_id) AS combo_summary_en "
                + "FROM ComboOrders co WHERE co.order_code = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(comboSql)) {
            ps.setString(1, bookingCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> info = new HashMap<>();
                    info.put("receiptType", "COMBO_ORDER");
                    info.put("bookingCode", rs.getString("order_code"));
                    info.put("comboSummary", rs.getNString("combo_summary"));
                    info.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                    info.put("totalAmount", rs.getBigDecimal("total_amount"));
                    info.put("paymentMethod", rs.getString("payment_method"));
                    info.put("bookingTime", rs.getTimestamp("created_at"));
                    return info;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Map<String, Object>> listCheckinItemsByDate(Date filterDate, String typeFilter) {
        new ComboOrderDAO().ensurePickedUpColumn();
        List<Map<String, Object>> list = new ArrayList<>();
        boolean includeBookings = !"COMBO_ORDER".equalsIgnoreCase(typeFilter);
        boolean includeCombos = !"BOOKING".equalsIgnoreCase(typeFilter);

        if (includeBookings) {
            String bookingSql = "SELECT b.booking_code, b.checked_in, b.booking_time, "
                    + "m.title AS movie_title, r.room_name, s.show_date, s.start_time, "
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
                    + "WHERE b.payment_status = ? AND (s.show_date = ? OR CAST(b.booking_time AS DATE) = ?) "
                    + "ORDER BY b.checked_in ASC, s.show_date ASC, s.start_time ASC, b.booking_time DESC";
            try (Connection conn = dbContext.getConnection();
                 PreparedStatement ps = conn.prepareStatement(bookingSql)) {
                ps.setString(1, PAID_STATUS);
                ps.setDate(2, filterDate);
                ps.setDate(3, filterDate);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> row = new HashMap<>();
                        row.put("orderType", "BOOKING");
                        row.put("code", rs.getString("booking_code"));
                        row.put("movieTitle", rs.getNString("movie_title"));
                        row.put("roomName", rs.getNString("room_name"));
                        row.put("showDate", rs.getDate("show_date"));
                        row.put("startTime", rs.getTime("start_time") != null
                                ? Objects.toString(rs.getTime("start_time"), "").substring(0, 5) : "");
                        row.put("seatLabels", rs.getString("seat_labels"));
                        row.put("comboSummary", rs.getNString("combo_summary"));
                        row.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                        row.put("done", rs.getBoolean("checked_in"));
                        row.put("createdAt", rs.getTimestamp("booking_time"));
                        list.add(row);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        if (includeCombos) {
            String comboSql = "SELECT co.order_code, co.total_amount, co.picked_up, co.created_at, "
                    + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', coi.quantity), N', ') "
                    + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                    + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                    + " WHERE coi.combo_order_id = co.combo_order_id) AS combo_summary, "
                    + "(SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', coi.quantity), N', ') "
                    + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                    + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                    + " WHERE coi.combo_order_id = co.combo_order_id) AS combo_summary_en "
                    + "FROM ComboOrders co "
                    + "WHERE co.payment_status = ? AND CAST(co.created_at AS DATE) = ? "
                    + "ORDER BY co.picked_up ASC, co.created_at DESC";
            try (Connection conn = dbContext.getConnection();
                 PreparedStatement ps = conn.prepareStatement(comboSql)) {
                ps.setString(1, PAID_STATUS);
                ps.setDate(2, filterDate);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String, Object> row = new HashMap<>();
                        row.put("orderType", "COMBO_ORDER");
                        row.put("code", rs.getString("order_code"));
                        row.put("comboSummary", rs.getNString("combo_summary"));
                        row.put("comboSummaryEn", rs.getNString("combo_summary_en"));
                        row.put("totalAmount", rs.getBigDecimal("total_amount"));
                        row.put("done", rs.getBoolean("picked_up"));
                        row.put("createdAt", rs.getTimestamp("created_at"));
                        list.add(row);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return list;
    }
}
