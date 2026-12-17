package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Showtime;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ShowtimeDAO {

    private static final String BASE_SQL =
            "SELECT s.showtime_id, s.movie_id, s.room_id, s.show_date, s.start_time, s.end_time, s.base_price, s.status, "
            + "r.room_name, r.room_type, r.status AS room_status, (r.total_rows * r.total_cols) AS total_seats, "
            + "m.title AS movie_title, COALESCE(mt.title, m.english_title, m.title) AS movie_en_title, "
            + "m.poster_url, m.age_rating, m.duration, "
            + "((r.total_rows * r.total_cols) - ("
            + "  SELECT COUNT(*) FROM Tickets t "
            + "  JOIN Bookings b ON t.booking_id = b.booking_id "
            + "  WHERE b.showtime_id = s.showtime_id AND b.payment_status IN ('PAID', 'PENDING')"
            + ")) AS available_seats "
            + "FROM Showtimes s "
            + "JOIN Rooms r ON s.room_id = r.room_id "
            + "JOIN Movies m ON s.movie_id = m.movie_id "
            + "LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' ";

    private final DBContext dbContext = new DBContext();

    public List<Showtime> getUpcomingShowtimesByMovieId(int movieId) {
        String sql = BASE_SQL
                + "WHERE s.movie_id = ? AND s.show_date >= CAST(GETDATE() AS DATE) "
                + "ORDER BY s.show_date ASC, r.room_type ASC, s.start_time ASC";
        List<Showtime> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapShowtime(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Showtime getShowtimeById(int showtimeId) {
        String sql = BASE_SQL + "WHERE s.showtime_id = ? AND s.status = 'OPEN' AND r.status = 1 "
                + "AND (s.show_date > CAST(GETDATE() AS DATE) "
                + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time > CAST(GETDATE() AS TIME)))";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapShowtime(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public int getMovieIdByShowtimeId(int showtimeId) {
        String sql = "SELECT movie_id FROM Showtimes WHERE showtime_id = ?";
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
        return -1;
    }

    private Showtime mapShowtime(ResultSet rs) throws SQLException {
        Showtime st = new Showtime();
        st.setShowtimeId(rs.getInt("showtime_id"));
        st.setMovieId(rs.getInt("movie_id"));
        st.setRoomId(rs.getInt("room_id"));
        st.setRoomName(rs.getNString("room_name"));
        st.setRoomType(rs.getString("room_type"));
        st.setRoomActive(rs.getBoolean("room_status"));
        st.setMovieTitle(rs.getNString("movie_title"));
        st.setMovieEnTitle(rs.getNString("movie_en_title"));
        st.setMoviePoster(rs.getString("poster_url"));
        st.setMovieAgeRating(rs.getString("age_rating"));
        st.setMovieDuration(rs.getInt("duration"));
        st.setShowDate(rs.getDate("show_date"));
        st.setStartTime(rs.getTime("start_time"));
        st.setEndTime(rs.getTime("end_time"));
        st.setBasePrice(rs.getBigDecimal("base_price"));
        st.setStatus(rs.getString("status"));
        st.setTotalSeats(rs.getInt("total_seats"));
        st.setAvailableSeats(rs.getInt("available_seats"));
        return st;
    }
}
