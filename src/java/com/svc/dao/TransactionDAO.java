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
        new BookingDAO().expireStalePendingBookings();
        String sql = "SELECT booking_code, category, item_title, item_en_title, room_name, "
                + "show_date, start_time, seat_labels, total_amount, payment_status, payment_method, booking_time "
                + "FROM ("
                + "  SELECT b.booking_code, 'TICKET' AS category, m.title AS item_title, "
                + "  COALESCE(mt.title, m.english_title, m.title) AS item_en_title, "
                + "  r.room_name, s.show_date, s.start_time, "
                + "  (SELECT STRING_AGG(CONCAT(LTRIM(RTRIM(se.seat_row)), se.seat_number), ', ') "
                + "   WITHIN GROUP (ORDER BY se.seat_row ASC, se.seat_number ASC) "
                + "   FROM Tickets t JOIN Seats se ON t.seat_id = se.seat_id "
                + "   WHERE t.booking_id = b.booking_id) AS seat_labels, "
                + "  COALESCE((SELECT SUM(t.price) FROM Tickets t WHERE t.booking_id = b.booking_id), b.total_amount) AS total_amount, "
                + "  b.payment_status, b.payment_method, b.booking_time, 0 AS sort_order "
                + "  FROM Bookings b "
                + "  LEFT JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + "  LEFT JOIN Movies m ON s.movie_id = m.movie_id "
                + "  LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' "
                + "  LEFT JOIN Rooms r ON s.room_id = r.room_id "
                + "  WHERE b.user_id = ? "
                + "  UNION ALL "
                + "  SELECT b.booking_code, 'FNB' AS category, "
                + "  (SELECT STRING_AGG(CONCAT(c.combo_name, N' x', bc.quantity), N', ') "
                + "   WITHIN GROUP (ORDER BY bc.booking_combo_id ASC) "
                + "   FROM BookingCombos bc JOIN Combos c ON bc.combo_id = c.combo_id "
                + "   WHERE bc.booking_id = b.booking_id) AS item_title, "
                + "  (SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', bc.quantity), N', ') "
                + "   WITHIN GROUP (ORDER BY bc.booking_combo_id ASC) "
                + "   FROM BookingCombos bc JOIN Combos c ON bc.combo_id = c.combo_id "
                + "   WHERE bc.booking_id = b.booking_id) AS item_en_title, "
                + "  NULL AS room_name, NULL AS show_date, NULL AS start_time, NULL AS seat_labels, "
                + "  (SELECT SUM(bc.subtotal) FROM BookingCombos bc WHERE bc.booking_id = b.booking_id) AS total_amount, "
                + "  b.payment_status, b.payment_method, b.booking_time, 1 AS sort_order "
                + "  FROM Bookings b "
                + "  WHERE b.user_id = ? AND EXISTS (SELECT 1 FROM BookingCombos bc WHERE bc.booking_id = b.booking_id)"
                + "  UNION ALL "
                + "  SELECT co.order_code AS booking_code, 'FNB' AS category, "
                + "  (SELECT STRING_AGG(CONCAT(c.combo_name, N' x', coi.quantity), N', ') "
                + "   WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + "   FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + "   WHERE coi.combo_order_id = co.combo_order_id) AS item_title, "
                + "  (SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', coi.quantity), N', ') "
                + "   WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + "   FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + "   WHERE coi.combo_order_id = co.combo_order_id) AS item_en_title, "
                + "  N'Quầy Bắp Nước SVC' AS room_name, NULL AS show_date, NULL AS start_time, NULL AS seat_labels, "
                + "  co.total_amount, co.payment_status, co.payment_method, co.created_at AS booking_time, 2 AS sort_order "
                + "  FROM ComboOrders co "
                + "  WHERE co.user_id = ?"
                + ") tx "
                + "ORDER BY tx.booking_time DESC, tx.sort_order ASC";
        List<TransactionRecord> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ps.setInt(3, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    TransactionRecord tr = new TransactionRecord();
                    tr.setBookingCode(rs.getString("booking_code"));
                    tr.setCategory(rs.getString("category"));
                    tr.setItemTitle(rs.getNString("item_title"));
                    tr.setItemEnTitle(rs.getNString("item_en_title"));
                    tr.setRoomName(rs.getNString("room_name"));
                    tr.setShowDate(rs.getDate("show_date"));
                    tr.setStartTime(rs.getTime("start_time"));
                    tr.setSeatLabels(rs.getString("seat_labels"));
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
