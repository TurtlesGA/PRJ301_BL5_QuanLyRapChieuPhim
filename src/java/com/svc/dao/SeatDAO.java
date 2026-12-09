package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Seat;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class SeatDAO {

    private final DBContext dbContext = new DBContext();

    public List<Seat> getSeatsForShowtime(int showtimeId) {
        return getSeatsForShowtime(showtimeId, 0);
    }

    public List<Seat> getSeatsForShowtime(int showtimeId, int currentUserId) {
        new BookingDAO().expireStalePendingBookings();
        String sql = "SELECT se.seat_id, se.room_id, se.seat_row, se.seat_number, se.seat_type, se.price_modifier, "
                + "CASE WHEN EXISTS ("
                + "  SELECT 1 FROM Tickets t "
                + "  JOIN Bookings b ON t.booking_id = b.booking_id "
                + "  WHERE t.seat_id = se.seat_id AND b.showtime_id = s.showtime_id "
                + "    AND b.payment_status IN ('PAID', 'PENDING')"
                + ") THEN 1 ELSE 0 END AS is_booked, "
                + "CASE WHEN EXISTS ("
                + "  SELECT 1 FROM SeatLocks sl "
                + "  WHERE sl.seat_id = se.seat_id AND sl.showtime_id = s.showtime_id "
                + "    AND sl.expires_at > GETDATE() AND sl.user_id <> ?"
                + ") THEN 1 ELSE 0 END AS is_locked_other, "
                + "CASE WHEN EXISTS ("
                + "  SELECT 1 FROM SeatLocks sl "
                + "  WHERE sl.seat_id = se.seat_id AND sl.showtime_id = s.showtime_id "
                + "    AND sl.expires_at > GETDATE() AND sl.user_id = ?"
                + ") THEN 1 ELSE 0 END AS is_locked_me "
                + "FROM Seats se "
                + "JOIN Showtimes s ON se.room_id = s.room_id "
                + "WHERE s.showtime_id = ? "
                + "ORDER BY se.seat_row ASC, se.seat_number ASC";
        List<Seat> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, currentUserId);
            ps.setInt(2, currentUserId);
            ps.setInt(3, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapSeat(rs, true));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Seat> getSeatsByIds(List<Integer> seatIds, int roomId) {
        if (seatIds == null || seatIds.isEmpty()) {
            return Collections.emptyList();
        }
        String placeholders = String.join(",", Collections.nCopies(seatIds.size(), "?"));
        String sql = "SELECT seat_id, room_id, seat_row, seat_number, seat_type, price_modifier "
                + "FROM Seats WHERE room_id = ? AND seat_id IN (" + placeholders + ") "
                + "ORDER BY seat_row ASC, seat_number ASC";
        List<Seat> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            for (int i = 0; i < seatIds.size(); i++) {
                ps.setInt(i + 2, seatIds.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapSeat(rs, false));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private Seat mapSeat(ResultSet rs, boolean includeBooked) throws SQLException {
        Seat s = new Seat();
        s.setSeatId(rs.getInt("seat_id"));
        s.setRoomId(rs.getInt("room_id"));
        s.setSeatRow(rs.getString("seat_row"));
        s.setSeatNumber(rs.getInt("seat_number"));
        s.setSeatType(rs.getString("seat_type"));
        s.setPriceModifier(rs.getBigDecimal("price_modifier"));
        if (includeBooked) {
            s.setBooked(rs.getInt("is_booked") == 1);
            s.setLockedByOther(rs.getInt("is_locked_other") == 1);
            s.setLockedByMe(rs.getInt("is_locked_me") == 1);
        }
        return s;
    }
}
