package com.svc.dao;

import com.svc.context.DBContext;
import static com.svc.util.SqlOrderUtil.naturalOrderExpr;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AdminRoomDAO {

    private static volatile boolean seatStatusEnsured = false;

    private static final Map<String, String> SORT_COLUMNS = Map.of(
            "id", "r.room_id",
            "name", "r.room_name",
            "type", "r.room_type",
            "rows", "r.total_rows",
            "cols", "r.total_cols",
            "seats", "seat_count",
            "status", "r.status"
    );

    private final DBContext dbContext = new DBContext();

    public void ensureSeatStatusColumn() {
        if (seatStatusEnsured) {
            return;
        }
        String sql = "IF COL_LENGTH('Seats', 'status') IS NULL "
                + "ALTER TABLE Seats ADD status BIT NOT NULL DEFAULT 1";
        try (Connection conn = dbContext.getConnection();
             Statement st = conn.createStatement()) {
            st.execute(sql);
            seatStatusEnsured = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Map<String, Object>> getAllRooms(String typeFilter, String sortKey, String sortDir) {
        ensureSeatStatusColumn();
        String col = SORT_COLUMNS.getOrDefault(sortKey, "r.room_id");
        String dir = "desc".equalsIgnoreCase(sortDir) ? "DESC" : "ASC";
        boolean filterByType = typeFilter != null && !typeFilter.isEmpty() && !"ALL".equalsIgnoreCase(typeFilter);

        String orderExpr = "r.room_name".equals(col) ? naturalOrderExpr(col, dir) : (col + " " + dir);
        String sql = "SELECT r.room_id, r.room_name, r.room_type, r.total_rows, r.total_cols, r.status, "
                + "(SELECT COUNT(*) FROM Seats s WHERE s.room_id = r.room_id AND ISNULL(s.status, 1) = 1 AND s.seat_type <> 'HIDDEN') AS seat_count, "
                + "(SELECT COUNT(*) FROM Showtimes st WHERE st.room_id = r.room_id) AS showtime_count "
                + "FROM Rooms r "
                + (filterByType ? "WHERE r.room_type = ? " : "")
                + "ORDER BY " + orderExpr + ("r.room_id".equals(col) ? "" : ", r.room_id ASC");
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (filterByType) {
                ps.setString(1, typeFilter.toUpperCase());
            }
            try (ResultSet rs = ps.executeQuery()) {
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
        ensureSeatStatusColumn();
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

            int coupleRowsCount = rows >= 9 ? 2 : (rows >= 5 ? 1 : 0);
            int coupleStartRow = rows - coupleRowsCount + 1;

            try (PreparedStatement ps = conn.prepareStatement(seatSql)) {
                for (int r = 1; r <= rows; r++) {
                    String rowLabel = String.valueOf((char) ('A' + r - 1));
                    String seatType;
                    BigDecimal modifier;
                    if (r <= 2) {
                        seatType = "STANDARD";
                        modifier = BigDecimal.ZERO;
                    } else if (coupleRowsCount > 0 && r >= coupleStartRow) {
                        seatType = "COUPLE";
                        modifier = new BigDecimal("30000.00");
                    } else {
                        seatType = "VIP";
                        modifier = new BigDecimal("15000.00");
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

    public Map<String, Object> getRoomById(int roomId) {
        ensureSeatStatusColumn();
        String sql = "SELECT r.room_id, r.room_name, r.room_type, r.total_rows, r.total_cols, r.status, "
                + "(SELECT COUNT(*) FROM Seats s WHERE s.room_id = r.room_id AND ISNULL(s.status, 1) = 1 AND s.seat_type <> 'HIDDEN') AS seat_count "
                + "FROM Rooms r WHERE r.room_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("roomId", rs.getInt("room_id"));
                    row.put("roomName", rs.getNString("room_name"));
                    row.put("roomType", rs.getString("room_type"));
                    row.put("totalRows", rs.getInt("total_rows"));
                    row.put("totalCols", rs.getInt("total_cols"));
                    row.put("status", rs.getBoolean("status"));
                    row.put("seatCount", rs.getInt("seat_count"));
                    return row;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public Map<String, List<Map<String, Object>>> getSeatsByRow(int roomId) {
        ensureSeatStatusColumn();
        Map<String, List<Map<String, Object>>> grouped = new LinkedHashMap<>();
        String sql = "SELECT seat_id, LTRIM(RTRIM(seat_row)) AS seat_row, seat_number, seat_type, "
                + "price_modifier, ISNULL(status, 1) AS seat_status "
                + "FROM Seats WHERE room_id = ? "
                + "ORDER BY seat_row ASC, seat_number ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String rowKey = rs.getString("seat_row");
                    int num = rs.getInt("seat_number");
                    String seatType = rs.getString("seat_type");
                    boolean active = rs.getInt("seat_status") == 1;
                    boolean hidden = "HIDDEN".equalsIgnoreCase(seatType);

                    Map<String, Object> seat = new HashMap<>();
                    seat.put("seatId", rs.getInt("seat_id"));
                    seat.put("seatRow", rowKey);
                    seat.put("seatNumber", num);
                    seat.put("label", rowKey + num);
                    seat.put("seatType", seatType);
                    seat.put("seatTypeLower", seatType != null ? seatType.toLowerCase() : "standard");
                    seat.put("priceModifier", rs.getBigDecimal("price_modifier"));
                    seat.put("active", active);
                    seat.put("hidden", hidden);
                    grouped.computeIfAbsent(rowKey, k -> new ArrayList<>()).add(seat);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return grouped;
    }

    public int batchUpdateSeats(int roomId, List<Integer> seatIds, String mode) {
        ensureSeatStatusColumn();
        if (seatIds == null || seatIds.isEmpty() || mode == null) {
            return 0;
        }
        String upperMode = mode.trim().toUpperCase();
        String setClause;
        switch (upperMode) {
            case "STANDARD" -> setClause = "seat_type = 'STANDARD', price_modifier = 0, status = 1";
            case "VIP" -> setClause = "seat_type = 'VIP', price_modifier = 15000.00, status = 1";
            case "COUPLE" -> setClause = "seat_type = 'COUPLE', price_modifier = 30000.00, status = 1";
            case "LOCKED" -> setClause = "status = 0, seat_type = CASE WHEN seat_type = 'HIDDEN' THEN 'STANDARD' ELSE seat_type END";
            case "HIDDEN" -> setClause = "seat_type = 'HIDDEN', price_modifier = 0, status = 0";
            default -> {
                return 0;
            }
        }

        String placeholders = String.join(",", Collections.nCopies(seatIds.size(), "?"));
        String sql = "UPDATE Seats SET " + setClause + " WHERE room_id = ? AND seat_id IN (" + placeholders + ")";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            for (int i = 0; i < seatIds.size(); i++) {
                ps.setInt(i + 2, seatIds.get(i));
            }
            return ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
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
