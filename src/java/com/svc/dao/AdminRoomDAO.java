package com.svc.dao;

import com.svc.context.DBContext;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminRoomDAO {

    private final DBContext dbContext = new DBContext();

    
    public List<Map<String, Object>> getAllRooms() {
        String sql = "SELECT r.room_id, r.room_name, r.room_type, r.total_rows, r.total_cols, r.status, "
                + "(SELECT COUNT(*) FROM Seats s WHERE s.room_id = r.room_id) AS seat_count, "
                + "(SELECT COUNT(*) FROM Showtimes st WHERE st.room_id = r.room_id) AS showtime_count "
                + "FROM Rooms r ORDER BY r.room_id";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("roomId", rs.getInt("room_id"));
                row.put("roomName", rs.getNString("room_name"));
                row.put("roomType", rs.getString("room_type"));
                row.put("totalRows", rs.getInt("total_rows"));
                row.put("totalCols", rs.getInt("total_cols"));
                row.put("status", rs.getBoolean("status"));
                row.put("seatCount", rs.getInt("seat_count"));
                row.put("showtimeCount", rs.getInt("showtime_count"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    
    public int countShowtimes(int roomId) {
        String sql = "SELECT COUNT(*) FROM Showtimes WHERE room_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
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

    
    public boolean createRoom(String name, String type, int rows, int cols) {
        String roomSql = "INSERT INTO Rooms (room_name, room_type, total_rows, total_cols, status) VALUES (?, ?, ?, ?, 1)";
        String seatSql = "INSERT INTO Seats (room_id, seat_row, seat_number, seat_type, price_modifier) VALUES (?, ?, ?, ?, ?)";
        Connection conn = null;
        try {
            conn = dbContext.getConnection();
            conn.setAutoCommit(false);

            int roomId = 0;
            try (PreparedStatement ps = conn.prepareStatement(roomSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setNString(1, name);
                ps.setString(2, type);
                ps.setInt(3, rows);
                ps.setInt(4, cols);
                ps.executeUpdate();
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    keys.next();
                    roomId = keys.getInt(1);
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(seatSql)) {
                for (int r = 1; r <= rows; r++) {
                    String rowLabel = String.valueOf((char) ('A' + r - 1));
                    String seatType;
                    BigDecimal modifier;
                    if (r <= 2) {
                        seatType = "STANDARD";
                        modifier = BigDecimal.ZERO;
                    } else if (r <= 4) {
                        seatType = "VIP";
                        modifier = new BigDecimal("15000.00");
                    } else {
                        seatType = "COUPLE";
                        modifier = new BigDecimal("30000.00");
                    }
                    for (int c = 1; c <= cols; c++) {
                        ps.setInt(1, roomId);
                        ps.setString(2, rowLabel);
                        ps.setInt(3, c);
                        ps.setString(4, seatType);
                        ps.setBigDecimal(5, modifier);
                        ps.addBatch();
                    }
                }
                ps.executeBatch();
            }

            conn.commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            rollbackQuietly(conn);
            return false;
        } finally {
            closeQuietly(conn);
        }
    }

    public boolean updateRoom(int roomId, String name, String type) {
        String sql = "UPDATE Rooms SET room_name = ?, room_type = ? WHERE room_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setString(2, type);
            ps.setInt(3, roomId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

   
    public boolean toggleStatus(int roomId) {
        String sql = "UPDATE Rooms SET status = CASE WHEN status = 1 THEN 0 ELSE 1 END WHERE room_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    
    public boolean deleteRoom(int roomId) {
        String sql = "DELETE FROM Rooms WHERE room_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private void rollbackQuietly(Connection conn) {
        if (conn != null) {
            try {
                conn.rollback();
            } catch (Exception ignored) {
            }
        }
    }

    private void closeQuietly(Connection conn) {
        if (conn != null) {
            try {
                conn.setAutoCommit(true);
                conn.close();
            } catch (Exception ignored) {
            }
        }
    }
}