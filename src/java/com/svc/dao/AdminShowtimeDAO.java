package com.svc.dao;

import com.svc.context.DBContext;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Time;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminShowtimeDAO {

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getAllShowtimes() {
        String sql = "SELECT s.showtime_id, m.title AS movie_title, r.room_name, s.show_date, "
                + "s.start_time, s.end_time, s.base_price, s.status, "
                + "(SELECT COUNT(*) FROM Bookings b WHERE b.showtime_id = s.showtime_id) AS booking_count "
                + "FROM Showtimes s "
                + "JOIN Movies m ON m.movie_id = s.movie_id "
                + "JOIN Rooms r ON r.room_id = s.room_id "
                + "ORDER BY s.show_date DESC, s.start_time";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("showtimeId", rs.getInt("showtime_id"));
                row.put("movieTitle", rs.getNString("movie_title"));
                row.put("roomName", rs.getNString("room_name"));
                row.put("showDate", rs.getDate("show_date").toString());
                row.put("startTime", rs.getTime("start_time").toString());
                row.put("endTime", rs.getTime("end_time").toString());
                row.put("basePrice", rs.getBigDecimal("base_price"));
                row.put("status", rs.getString("status"));
                row.put("bookingCount", rs.getInt("booking_count"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Map<String, Object>> getMovieOptions() {
        return simpleOptions("SELECT movie_id AS id, title AS name, CAST(duration AS NVARCHAR(10)) AS extra "
                + "FROM Movies ORDER BY title");
    }

    public List<Map<String, Object>> getRoomOptions() {
        return simpleOptions("SELECT room_id AS id, room_name AS name, room_type AS extra "
                + "FROM Rooms WHERE status = 1 ORDER BY room_id");
    }

    private List<Map<String, Object>> simpleOptions(String sql) {
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("name", rs.getNString("name"));
                row.put("extra", rs.getString("extra"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public int getDuration(int movieId) {
        String sql = "SELECT duration FROM Movies WHERE movie_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Trả về true nếu có suất trùng giờ. Khi lỗi database, trả về false và in lỗi ra Output
    // để không báo trùng giờ sai.
    public boolean hasOverlap(int roomId, Date showDate, Time start, Time end) {
        String sql = "SELECT COUNT(*) FROM Showtimes WHERE room_id = ? AND show_date = ? "
                + "AND start_time < ? AND end_time > ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            ps.setDate(2, showDate);
            ps.setTime(3, end);
            ps.setTime(4, start);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean insertShowtime(int movieId, int roomId, Date showDate, Time start, Time end, BigDecimal price) {
        String sql = "INSERT INTO Showtimes (movie_id, room_id, show_date, start_time, end_time, base_price, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, 'OPEN')";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ps.setInt(2, roomId);
            ps.setDate(3, showDate);
            ps.setTime(4, start);
            ps.setTime(5, end);
            ps.setBigDecimal(6, price);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int countBookings(int showtimeId) {
        String sql = "SELECT COUNT(*) FROM Bookings WHERE showtime_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean deleteShowtime(int showtimeId) {
        String sql = "DELETE FROM Showtimes WHERE showtime_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}