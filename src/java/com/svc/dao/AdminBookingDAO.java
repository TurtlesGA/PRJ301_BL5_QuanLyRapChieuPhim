package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

public class AdminBookingDAO {

    private final DBContext dbContext = new DBContext();

   
    public List<Map<String, Object>> getAllBookings() {
        String sql = "SELECT b.booking_id, b.booking_code, u.username, m.title AS movie_title, "
                + "r.room_name, s.show_date, s.start_time, "
                + "(SELECT STRING_AGG(CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number), ', ') "
                + " WITHIN GROUP (ORDER BY se.seat_row ASC, se.seat_number ASC) "
                + " FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
                + " WHERE t.booking_id = b.booking_id) AS seat_labels, "
                + "b.total_amount, b.payment_status, b.payment_method, b.checked_in, b.booking_time "
                + "FROM Bookings b "
                + "JOIN Users u ON u.user_id = b.user_id "
                + "LEFT JOIN Showtimes s ON s.showtime_id = b.showtime_id "
                + "LEFT JOIN Movies m ON m.movie_id = s.movie_id "
                + "LEFT JOIN Rooms r ON r.room_id = s.room_id "
                + "ORDER BY b.booking_time DESC";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("bookingId", rs.getInt("booking_id"));
                row.put("bookingCode", rs.getString("booking_code"));
                row.put("username", rs.getString("username"));
                row.put("movieTitle", rs.getNString("movie_title"));
                row.put("roomName", rs.getNString("room_name"));
                row.put("showDate", Objects.toString(rs.getDate("show_date"), ""));
                row.put("startTime", Objects.toString(rs.getTime("start_time"), ""));
                row.put("seatLabels", rs.getString("seat_labels"));
                row.put("totalAmount", rs.getBigDecimal("total_amount"));
                row.put("paymentStatus", rs.getString("payment_status"));
                row.put("paymentMethod", rs.getString("payment_method"));
                row.put("checkedIn", rs.getBoolean("checked_in"));
                row.put("bookingTime", rs.getTimestamp("booking_time"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

   
    public Map<String, Object> findStatus(int bookingId) {
        String sql = "SELECT payment_status, checked_in FROM Bookings WHERE booking_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> info = new HashMap<>();
                    info.put("paymentStatus", rs.getString("payment_status"));
                    info.put("checkedIn", rs.getBoolean("checked_in"));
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
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}