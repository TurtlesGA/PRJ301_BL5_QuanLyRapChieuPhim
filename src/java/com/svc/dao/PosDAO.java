package com.svc.dao;

import com.svc.context.DBContext;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public class PosDAO {

    private final DBContext dbContext = new DBContext();

   
    public List<Map<String, Object>> getOpenShowtimes(Date showDate) {
        String sql = "SELECT s.showtime_id, m.title, r.room_name, s.start_time, s.base_price "
                + "FROM Showtimes s "
                + "JOIN Movies m ON s.movie_id = m.movie_id "
                + "JOIN Rooms r ON s.room_id = r.room_id "
                + "WHERE s.show_date = ? AND s.status = 'OPEN' "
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
                    row.put("startTime", rs.getTime("start_time").toString());
                    row.put("basePrice", rs.getBigDecimal("base_price"));
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    
    public List<Map<String, Object>> getSeatsForShowtime(int showtimeId) {
        String sql = "SELECT se.seat_id, LTRIM(RTRIM(se.seat_row)) AS seat_row, se.seat_number, "
                + "se.seat_type, "
                + "CASE WHEN EXISTS (SELECT 1 FROM Tickets t JOIN Bookings b ON b.booking_id = t.booking_id "
                + "  WHERE t.seat_id = se.seat_id AND b.showtime_id = ? AND b.payment_status <> 'CANCELLED') "
                + "THEN 1 ELSE 0 END AS booked "
                + "FROM Seats se "
                + "JOIN Showtimes s ON s.room_id = se.room_id "
                + "WHERE s.showtime_id = ? "
                + "ORDER BY se.seat_row, se.seat_number";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            ps.setInt(2, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("seatId", rs.getInt("seat_id"));
                    row.put("label", rs.getString("seat_row") + rs.getInt("seat_number"));
                    row.put("seatType", rs.getString("seat_type"));
                    row.put("booked", rs.getInt("booked") == 1);
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    
    public String createCounterBooking(int staffUserId, int showtimeId, int[] seatIds) throws Exception {
        String bookingCode = "POS" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        Connection conn = dbContext.getConnection();
        try {
            conn.setAutoCommit(false);

            
            String checkSql = "SELECT 1 FROM Tickets t WITH (UPDLOCK, HOLDLOCK) "
                    + "JOIN Bookings b ON b.booking_id = t.booking_id "
                    + "WHERE t.seat_id = ? AND b.showtime_id = ? AND b.payment_status <> 'CANCELLED'";
            for (int seatId : seatIds) {
                try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                    ps.setInt(1, seatId);
                    ps.setInt(2, showtimeId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            throw new SQLException("Ghế đã có người mua, vui lòng chọn ghế khác.");
                        }
                    }
                }
            }

           
            String priceSql = "SELECT s.base_price + se.price_modifier AS price "
                    + "FROM Showtimes s, Seats se WHERE s.showtime_id = ? AND se.seat_id = ?";
            BigDecimal total = BigDecimal.ZERO;
            BigDecimal[] prices = new BigDecimal[seatIds.length];
            for (int i = 0; i < seatIds.length; i++) {
                try (PreparedStatement ps = conn.prepareStatement(priceSql)) {
                    ps.setInt(1, showtimeId);
                    ps.setInt(2, seatIds[i]);
                    try (ResultSet rs = ps.executeQuery()) {
                        rs.next();
                        prices[i] = rs.getBigDecimal("price");
                        total = total.add(prices[i]);
                    }
                }
            }

           
            String bookingSql = "INSERT INTO Bookings (user_id, showtime_id, booking_code, total_amount, "
                    + "payment_status, payment_method, booking_time) "
                    + "VALUES (?, ?, ?, ?, 'PAID', 'COUNTER', GETDATE())";
            int bookingId;
            try (PreparedStatement ps = conn.prepareStatement(bookingSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, staffUserId);
                ps.setInt(2, showtimeId);
                ps.setString(3, bookingCode);
                ps.setBigDecimal(4, total);
                ps.executeUpdate();
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    keys.next();
                    bookingId = keys.getInt(1);
                }
            }

           
            String ticketSql = "INSERT INTO Tickets (booking_id, seat_id, price) VALUES (?, ?, ?)";
            for (int i = 0; i < seatIds.length; i++) {
                try (PreparedStatement ps = conn.prepareStatement(ticketSql)) {
                    ps.setInt(1, bookingId);
                    ps.setInt(2, seatIds[i]);
                    ps.setBigDecimal(3, prices[i]);
                    ps.executeUpdate();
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
}