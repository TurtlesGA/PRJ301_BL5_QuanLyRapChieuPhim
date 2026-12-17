package com.svc.dao;

import com.svc.context.DBContext;
import static com.svc.util.SqlOrderUtil.naturalOrderExpr;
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

    private static final String EFFECTIVE_STATUS_EXPR =
            "CASE WHEN s.status = 'CLOSED' "
            + "OR s.show_date < CAST(GETDATE() AS DATE) "
            + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time < CAST(GETDATE() AS TIME)) "
            + "THEN 'CLOSED' ELSE 'OPEN' END";

    private static final Map<String, String> SORT_COLUMNS = Map.of(
            "id", "s.showtime_id",
            "movie", "m.title",
            "room", "r.room_name",
            "date", "s.show_date",
            "time", "s.start_time",
            "price", "s.base_price",
            "status", EFFECTIVE_STATUS_EXPR
    );

    private final DBContext dbContext = new DBContext();

    public int countShowtimes(Integer movieId, Date showDate) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM Showtimes s WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, movieId, showDate);
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Map<String, Object>> getShowtimesPaged(Integer movieId, Date showDate, int offset, int limit, String sortKey, String sortDir) {
        StringBuilder sql = new StringBuilder(
                "SELECT s.showtime_id, s.movie_id, s.room_id, m.title AS movie_title, r.room_name, s.show_date, "
                + "s.start_time, s.end_time, s.base_price, s.status, "
                + EFFECTIVE_STATUS_EXPR + " AS effective_status, "
                + "CASE WHEN s.show_date < CAST(GETDATE() AS DATE) "
                + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time < CAST(GETDATE() AS TIME)) "
                + "THEN 1 ELSE 0 END AS is_expired, "
                + "(SELECT COUNT(*) FROM Bookings b WHERE b.showtime_id = s.showtime_id) AS booking_count "
                + "FROM Showtimes s JOIN Movies m ON m.movie_id = s.movie_id JOIN Rooms r ON r.room_id = s.room_id WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, movieId, showDate);
        sql.append(buildOrderBy(sortKey, sortDir)).append(" OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
        params.add(Math.max(0, offset));
        params.add(Math.max(1, limit));
        return executeShowtimeQuery(sql.toString(), params);
    }

    public List<Map<String, Object>> getAllShowtimesSorted(Integer movieId, Date showDate, String sortKey, String sortDir) {
        StringBuilder sql = new StringBuilder(
                "SELECT s.showtime_id, s.movie_id, s.room_id, m.title AS movie_title, r.room_name, s.show_date, "
                + "s.start_time, s.end_time, s.base_price, s.status, "
                + EFFECTIVE_STATUS_EXPR + " AS effective_status, "
                + "CASE WHEN s.show_date < CAST(GETDATE() AS DATE) "
                + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time < CAST(GETDATE() AS TIME)) "
                + "THEN 1 ELSE 0 END AS is_expired, "
                + "(SELECT COUNT(*) FROM Bookings b WHERE b.showtime_id = s.showtime_id) AS booking_count "
                + "FROM Showtimes s JOIN Movies m ON m.movie_id = s.movie_id JOIN Rooms r ON r.room_id = s.room_id WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendFilters(sql, params, movieId, showDate);
        sql.append(buildOrderBy(sortKey, sortDir));
        return executeShowtimeQuery(sql.toString(), params);
    }

    private List<Map<String, Object>> executeShowtimeQuery(String sql, List<Object> params) {
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    Date sd = rs.getDate("show_date");
                    row.put("showtimeId", rs.getInt("showtime_id"));
                    row.put("movieId", rs.getInt("movie_id"));
                    row.put("roomId", rs.getInt("room_id"));
                    row.put("movieTitle", rs.getNString("movie_title"));
                    row.put("roomName", rs.getNString("room_name"));
                    row.put("showDate", sd);
                    row.put("rawDate", sd != null ? sd.toString() : "");
                    row.put("startTime", rs.getTime("start_time").toString().substring(0, 5));
                    row.put("endTime", rs.getTime("end_time").toString().substring(0, 5));
                    row.put("basePrice", rs.getBigDecimal("base_price"));
                    row.put("rawStatus", rs.getString("status"));
                    row.put("status", rs.getString("effective_status"));
                    row.put("expired", rs.getInt("is_expired") == 1);
                    row.put("bookingCount", rs.getInt("booking_count"));
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private String buildOrderBy(String sortKey, String sortDir) {
        String col = SORT_COLUMNS.getOrDefault(sortKey, "s.show_date");
        String dir = "asc".equalsIgnoreCase(sortDir) ? "ASC" : "DESC";
        if ("s.showtime_id".equals(col)) {
            return " ORDER BY s.showtime_id " + dir;
        }
        if ("s.start_time".equals(col)) {
            return " ORDER BY s.start_time " + dir + ", s.show_date DESC, s.showtime_id ASC";
        }
        String expr = "r.room_name".equals(col) ? naturalOrderExpr(col, dir) : (col + " " + dir);
        return " ORDER BY " + expr + ", s.start_time ASC, s.showtime_id ASC";
    }

    private void appendFilters(StringBuilder sql, List<Object> params, Integer movieId, Date showDate) {
        if (movieId != null && movieId > 0) {
            sql.append(" AND s.movie_id = ?");
            params.add(movieId);
        }
        if (showDate != null) {
            sql.append(" AND s.show_date = ?");
            params.add(showDate);
        }
    }

    private void bindParams(PreparedStatement ps, List<Object> params) throws Exception {
        for (int i = 0; i < params.size(); i++) {
            Object val = params.get(i);
            if (val instanceof Integer) {
                ps.setInt(i + 1, (Integer) val);
            } else if (val instanceof Date) {
                ps.setDate(i + 1, (Date) val);
            } else {
                ps.setString(i + 1, String.valueOf(val));
            }
        }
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

    public boolean isRoomActive(int roomId) {
        String sql = "SELECT 1 FROM Rooms WHERE room_id = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, roomId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean hasOverlap(int roomId, Date showDate, int newStartMin, int newEndMin) {
        return hasOverlap(roomId, showDate, newStartMin, newEndMin, null);
    }

    public boolean hasOverlap(int roomId, Date showDate, int newStartMin, int newEndMin, Integer excludeShowtimeId) {
        String excl = (excludeShowtimeId != null && excludeShowtimeId > 0) ? " AND showtime_id <> ?" : "";
        String sameDaySql = "SELECT COUNT(*) FROM Showtimes WHERE room_id = ? AND show_date = ? "
                + "AND DATEDIFF(MINUTE, '00:00:00', start_time) < ? "
                + "AND (CASE WHEN end_time <= start_time THEN DATEDIFF(MINUTE, '00:00:00', end_time) + 1440 "
                + "          ELSE DATEDIFF(MINUTE, '00:00:00', end_time) END) > ?" + excl;
        String prevDaySql = "SELECT COUNT(*) FROM Showtimes WHERE room_id = ? "
                + "AND show_date = DATEADD(DAY, -1, ?) AND end_time <= start_time "
                + "AND DATEDIFF(MINUTE, '00:00:00', end_time) > ?" + excl;
        String nextDaySql = "SELECT COUNT(*) FROM Showtimes WHERE room_id = ? "
                + "AND show_date = DATEADD(DAY, 1, ?) "
                + "AND DATEDIFF(MINUTE, '00:00:00', start_time) < ?" + excl;
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(sameDaySql)) {
                ps.setInt(1, roomId);
                ps.setDate(2, showDate);
                ps.setInt(3, newEndMin);
                ps.setInt(4, newStartMin);
                if (!excl.isEmpty()) ps.setInt(5, excludeShowtimeId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) return true;
                }
            }
            try (PreparedStatement psPrev = conn.prepareStatement(prevDaySql)) {
                psPrev.setInt(1, roomId);
                psPrev.setDate(2, showDate);
                psPrev.setInt(3, newStartMin);
                if (!excl.isEmpty()) psPrev.setInt(4, excludeShowtimeId);
                try (ResultSet rs = psPrev.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) return true;
                }
            }
            if (newEndMin > 1440) {
                try (PreparedStatement psNext = conn.prepareStatement(nextDaySql)) {
                    psNext.setInt(1, roomId);
                    psNext.setDate(2, showDate);
                    psNext.setInt(3, newEndMin - 1440);
                    if (!excl.isEmpty()) psNext.setInt(4, excludeShowtimeId);
                    try (ResultSet rs = psNext.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) return true;
                    }
                }
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return true;
        }
    }

    public int getRoomIdOfShowtime(int showtimeId) {
        String sql = "SELECT room_id FROM Showtimes WHERE showtime_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean updateShowtime(int showtimeId, int movieId, int roomId, Date showDate, Time start, Time end, BigDecimal price) {
        String sql = "UPDATE Showtimes SET movie_id = ?, room_id = ?, show_date = ?, start_time = ?, end_time = ?, base_price = ? "
                + "WHERE showtime_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ps.setInt(2, roomId);
            ps.setDate(3, showDate);
            ps.setTime(4, start);
            ps.setTime(5, end);
            ps.setBigDecimal(6, price);
            ps.setInt(7, showtimeId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean toggleShowtimeStatus(int showtimeId) {
        String sql = "UPDATE Showtimes SET status = CASE WHEN status = 'OPEN' THEN 'CLOSED' ELSE 'OPEN' END "
                + "WHERE showtime_id = ? AND (status = 'OPEN' "
                + "OR show_date > CAST(GETDATE() AS DATE) "
                + "OR (show_date = CAST(GETDATE() AS DATE) AND end_time >= CAST(GETDATE() AS TIME)))";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean hasOverlap(int roomId, Date showDate, Time start, Time end) {
        int startMin = start.toLocalTime().getHour() * 60 + start.toLocalTime().getMinute();
        int endMin = end.toLocalTime().getHour() * 60 + end.toLocalTime().getMinute();
        if (endMin <= startMin) endMin += 1440;
        return hasOverlap(roomId, showDate, startMin, endMin);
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

    public int[] cleanupExpired() {
        int deletedShowtimes = 0;
        int closedShowtimes = 0;
        int endedMovies = 0;

        String sqlDeleteSeatLocks = "DELETE FROM SeatLocks WHERE expires_at <= GETDATE()";
        String sqlDeleteUnbooked = "DELETE s FROM Showtimes s "
                + "WHERE (s.show_date < CAST(GETDATE() AS DATE) "
                + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time < CAST(GETDATE() AS TIME))) "
                + "AND NOT EXISTS (SELECT 1 FROM Bookings b WHERE b.showtime_id = s.showtime_id)";
        String sqlCloseBooked = "UPDATE Showtimes SET status = 'CLOSED' "
                + "WHERE status = 'OPEN' "
                + "AND (show_date < CAST(GETDATE() AS DATE) "
                + "OR (show_date = CAST(GETDATE() AS DATE) AND end_time < CAST(GETDATE() AS TIME)))";
        String sqlEndMovies = "UPDATE Movies SET status = 'ENDED' "
                + "WHERE status = 'NOW_SHOWING' AND end_date IS NOT NULL AND end_date < CAST(GETDATE() AS DATE)";

        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = conn.prepareStatement(sqlDeleteSeatLocks)) {
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = conn.prepareStatement(sqlDeleteUnbooked)) {
                    deletedShowtimes = ps.executeUpdate();
                }
                try (PreparedStatement ps = conn.prepareStatement(sqlCloseBooked)) {
                    closedShowtimes = ps.executeUpdate();
                }
                try (PreparedStatement ps = conn.prepareStatement(sqlEndMovies)) {
                    endedMovies = ps.executeUpdate();
                }
                conn.commit();
            } catch (Exception ex) {
                conn.rollback();
                throw ex;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new int[]{deletedShowtimes, closedShowtimes, endedMovies};
    }

    public int[] countExpiredSummary() {
        int expiredShowtimes = 0;
        int expiredMovies = 0;
        String sqlShowtimes = "SELECT COUNT(*) FROM Showtimes s "
                + "WHERE (s.show_date < CAST(GETDATE() AS DATE) "
                + "OR (s.show_date = CAST(GETDATE() AS DATE) AND s.end_time < CAST(GETDATE() AS TIME))) "
                + "AND (s.status = 'OPEN' OR NOT EXISTS (SELECT 1 FROM Bookings b WHERE b.showtime_id = s.showtime_id))";
        String sqlMovies = "SELECT COUNT(*) FROM Movies "
                + "WHERE status = 'NOW_SHOWING' AND end_date IS NOT NULL AND end_date < CAST(GETDATE() AS DATE)";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(sqlShowtimes);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) expiredShowtimes = rs.getInt(1);
            }
            try (PreparedStatement ps = conn.prepareStatement(sqlMovies);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) expiredMovies = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new int[]{expiredShowtimes, expiredMovies};
    }
}
