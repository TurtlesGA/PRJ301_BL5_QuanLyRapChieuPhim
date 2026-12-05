package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.TransactionRecord;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class TransactionDAO {

    private final DBContext dbContext = new DBContext();

    public List<TransactionRecord> getTransactionsByUserId(int userId) {
        String sql = "SELECT b.booking_code, m.title AS item_title, r.room_name, "
                + "b.total_amount, b.payment_status, b.payment_method, b.booking_time "
                + "FROM Bookings b "
                + "LEFT JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "LEFT JOIN Movies m ON s.movie_id = m.movie_id "
                + "LEFT JOIN Rooms r ON s.room_id = r.room_id "
                + "WHERE b.user_id = ? "
                + "ORDER BY b.booking_time DESC";
        List<TransactionRecord> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    TransactionRecord tr = new TransactionRecord();
                    tr.setBookingCode(rs.getString("booking_code"));
                    tr.setCategory("TICKET");
                    tr.setItemTitle(rs.getNString("item_title"));
                    tr.setRoomName(rs.getNString("room_name"));
                    tr.setTotalAmount(rs.getBigDecimal("total_amount"));
                    tr.setPaymentStatus(rs.getString("payment_status"));
                    tr.setPaymentMethod(rs.getString("payment_method"));
                    tr.setBookingTime(rs.getTimestamp("booking_time"));
                    list.add(tr);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
