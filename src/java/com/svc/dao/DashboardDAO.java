package com.svc.dao;

import com.svc.context.DBContext;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DashboardDAO {

    private final DBContext dbContext = new DBContext();

    // Tổng doanh thu: chỉ tính đơn đã thanh toán
    public BigDecimal getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM Bookings WHERE payment_status = 'PAID'";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getBigDecimal(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    // Số vé đã bán: đếm vé thuộc đơn đã thanh toán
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

    // Danh sách đơn gần nhất, mới nhất lên đầu
    public List<Map<String, Object>> getRecentBookings(int limit) {
        String sql = "SELECT TOP (?) b.booking_code, u.username, b.total_amount, "
                + "b.payment_status, b.payment_method, b.booking_time "
                + "FROM Bookings b JOIN Users u ON u.user_id = b.user_id "
                + "ORDER BY b.booking_time DESC";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("bookingCode", rs.getString("booking_code"));
                    row.put("username", rs.getNString("username"));
                    row.put("totalAmount", rs.getBigDecimal("total_amount"));
                    row.put("paymentStatus", rs.getString("payment_status"));
                    row.put("paymentMethod", rs.getString("payment_method"));
                    row.put("bookingTime", rs.getTimestamp("booking_time"));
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