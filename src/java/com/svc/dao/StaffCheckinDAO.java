package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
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
                + " WHERE t.booking_id = b.booking_id) AS seat_labels "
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
                    info.put("bookingCode", rs.getString("booking_code"));
                    info.put("movieTitle", rs.getNString("movie_title"));
                    info.put("roomName", rs.getNString("room_name"));
                    info.put("showDate", Objects.toString(rs.getDate("show_date"), ""));
                    info.put("startTime", Objects.toString(rs.getTime("start_time"), ""));
                    info.put("seatLabels", rs.getString("seat_labels"));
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
    
    public Map<String, Object> findReceiptByCode(String bookingCode) {
    String sql = "SELECT b.booking_code, b.total_amount, b.payment_method, b.booking_time, "
            + "m.title AS movie_title, r.room_name, s.show_date, s.start_time, "
            + "(SELECT STRING_AGG(CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number), ', ') "
            + " WITHIN GROUP (ORDER BY se.seat_row ASC, se.seat_number ASC) "
            + " FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
            + " WHERE t.booking_id = b.booking_id) AS seat_labels "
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
                info.put("bookingCode", rs.getString("booking_code"));
                info.put("movieTitle", rs.getNString("movie_title"));
                info.put("roomName", rs.getNString("room_name"));
                info.put("showDate", Objects.toString(rs.getDate("show_date"), ""));
                info.put("startTime", Objects.toString(rs.getTime("start_time"), ""));
                info.put("seatLabels", rs.getString("seat_labels"));
                info.put("totalAmount", rs.getBigDecimal("total_amount"));
                info.put("paymentMethod", rs.getString("payment_method"));
                info.put("bookingTime", Objects.toString(rs.getTimestamp("booking_time"), ""));
                return info;
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return null;
}
    
}