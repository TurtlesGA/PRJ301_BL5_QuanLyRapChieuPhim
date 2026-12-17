package com.svc.dao;

import com.svc.context.DBContext;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DashboardDAO {

    private static final long PENDING_LOCK_MS = 10 * 60 * 1000L;
    private final DBContext dbContext = new DBContext();

    public BigDecimal getTotalRevenue() {
        String sql = "SELECT "
                + "(SELECT COALESCE(SUM(total_amount), 0) FROM Bookings WHERE payment_status = 'PAID') "
                + "+ (SELECT COALESCE(SUM(total_amount), 0) FROM ComboOrders WHERE payment_status = 'PAID')";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                BigDecimal val = rs.getBigDecimal(1);
                return val != null ? val : BigDecimal.ZERO;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    public int getTicketsSold() {
        String sql = "SELECT COUNT(*) FROM Tickets t "
                + "JOIN Bookings b ON b.booking_id = t.booking_id "
                + "WHERE b.payment_status = 'PAID'";
        return queryInt(sql);
    }

    public int getMovieCount() {
        return queryInt("SELECT COUNT(*) FROM Movies");
    }

    public int getUserCount() {
        return queryInt("SELECT COUNT(*) FROM Users");
    }

    public int countAllRecentOrders() {
        String sql = "SELECT (SELECT COUNT(*) FROM Bookings) + (SELECT COUNT(*) FROM ComboOrders)";
        return queryInt(sql);
    }

    public List<Map<String, Object>> getRecentOrdersPaged(int offset, int limit) {
        String sql = "SELECT order_code, order_type, has_combo, username, total_amount, payment_status, payment_method, order_time "
                + "FROM ("
                + "  SELECT b.booking_code AS order_code, 'TICKET' AS order_type, "
                + "         CASE WHEN EXISTS (SELECT 1 FROM BookingCombos bc WHERE bc.booking_id = b.booking_id) THEN 1 ELSE 0 END AS has_combo, "
                + "         u.username, b.total_amount, b.payment_status, b.payment_method, b.booking_time AS order_time "
                + "  FROM Bookings b JOIN Users u ON u.user_id = b.user_id "
                + "  UNION ALL "
                + "  SELECT c.order_code AS order_code, 'FNB' AS order_type, 0 AS has_combo, u.username, "
                + "         c.total_amount, c.payment_status, c.payment_method, c.created_at AS order_time "
                + "  FROM ComboOrders c JOIN Users u ON u.user_id = c.user_id "
                + ") AS combined "
                + "ORDER BY CASE WHEN order_time <= GETDATE() THEN 0 ELSE 1 END ASC, order_time DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Math.max(0, offset));
            ps.setInt(2, Math.max(1, limit));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    Timestamp ts = rs.getTimestamp("order_time");
                    String status = rs.getString("payment_status");
                    row.put("bookingCode", rs.getString("order_code"));
                    row.put("orderType", rs.getString("order_type"));
                    row.put("hasCombo", rs.getInt("has_combo") > 0);
                    row.put("username", rs.getString("username"));
                    row.put("totalAmount", rs.getBigDecimal("total_amount"));
                    row.put("paymentStatus", status);
                    row.put("paymentMethod", rs.getString("payment_method"));
                    row.put("orderTime", ts);
                    row.put("expiresAtMs", ("PENDING".equals(status) && ts != null) ? (ts.getTime() + PENDING_LOCK_MS) : 0L);
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private int queryInt(String sql) {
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
}
