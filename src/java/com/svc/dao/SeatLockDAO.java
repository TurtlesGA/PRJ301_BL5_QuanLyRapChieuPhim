package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;

public class SeatLockDAO {

    private final DBContext dbContext = new DBContext();

    public void deleteExpiredLocks() {
        String sql = "DELETE FROM SeatLocks WHERE expires_at <= GETDATE()";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public long lockSeats(int showtimeId, int userId, List<Integer> seatIds, int holdSeconds)
            throws SQLException, ClassNotFoundException {
        if (seatIds == null || seatIds.isEmpty()) {
            return -1L;
        }
        String placeholders = String.join(",", Collections.nCopies(seatIds.size(), "?"));
        String bookedSql = "SELECT COUNT(*) FROM Tickets t "
                + "JOIN Bookings b ON t.booking_id = b.booking_id "
                + "WHERE b.showtime_id = ? AND b.payment_status IN ('PAID', 'PENDING') "
                + "AND t.seat_id IN (" + placeholders + ")";
        String lockedSql = "SELECT COUNT(*) FROM SeatLocks "
                + "WHERE showtime_id = ? AND user_id <> ? AND expires_at > GETDATE() "
                + "AND seat_id IN (" + placeholders + ")";
        String inactiveSql = "SELECT COUNT(*) FROM Seats "
                + "WHERE seat_id IN (" + placeholders + ") "
                + "AND (ISNULL(status, 1) = 0 OR seat_type = 'HIDDEN')";
        String clearOwnSql = "DELETE FROM SeatLocks WHERE showtime_id = ? AND user_id = ?";
        String insertSql = "INSERT INTO SeatLocks (showtime_id, seat_id, user_id, expires_at) "
                + "VALUES (?, ?, ?, DATEADD(SECOND, ?, GETDATE()))";

        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement psExp = conn.prepareStatement("DELETE FROM SeatLocks WHERE expires_at <= GETDATE()")) {
                    psExp.executeUpdate();
                }

                try (PreparedStatement psBooked = conn.prepareStatement(bookedSql)) {
                    psBooked.setInt(1, showtimeId);
                    for (int i = 0; i < seatIds.size(); i++) {
                        psBooked.setInt(i + 2, seatIds.get(i));
                    }
                    try (ResultSet rs = psBooked.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return -1L;
                        }
                    }
                }

                try (PreparedStatement psLocked = conn.prepareStatement(lockedSql)) {
                    psLocked.setInt(1, showtimeId);
                    psLocked.setInt(2, userId);
                    for (int i = 0; i < seatIds.size(); i++) {
                        psLocked.setInt(i + 3, seatIds.get(i));
                    }
                    try (ResultSet rs = psLocked.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return -1L;
                        }
                    }
                }

                try (PreparedStatement psInactive = conn.prepareStatement(inactiveSql)) {
                    for (int i = 0; i < seatIds.size(); i++) {
                        psInactive.setInt(i + 1, seatIds.get(i));
                    }
                    try (ResultSet rs = psInactive.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return -1L;
                        }
                    }
                }

                try (PreparedStatement psClear = conn.prepareStatement(clearOwnSql)) {
                    psClear.setInt(1, showtimeId);
                    psClear.setInt(2, userId);
                    psClear.executeUpdate();
                }

                try (PreparedStatement psIns = conn.prepareStatement(insertSql)) {
                    for (Integer seatId : seatIds) {
                        psIns.setInt(1, showtimeId);
                        psIns.setInt(2, seatId);
                        psIns.setInt(3, userId);
                        psIns.setInt(4, holdSeconds);
                        psIns.addBatch();
                    }
                    psIns.executeBatch();
                }

                conn.commit();
                return System.currentTimeMillis() + (holdSeconds * 1000L);
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public void unlockUserSeats(int showtimeId, int userId) {
        String sql = "DELETE FROM SeatLocks WHERE showtime_id = ? AND user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
