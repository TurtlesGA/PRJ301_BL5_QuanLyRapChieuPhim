package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.MovieReview;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class MovieReviewDAO {

    private final DBContext dbContext = new DBContext();

    public List<MovieReview> getReviewsByMovieId(int movieId) {
        return getReviewsByMovieId(movieId, 0);
    }

    public List<MovieReview> getReviewsByMovieId(int movieId, int currentUserId) {
        String sql = "SELECT mr.review_id, mr.movie_id, mr.user_id, u.full_name, u.role, "
                + "mr.rating, mr.comment, mr.is_anonymous, mr.created_at, mr.updated_at, "
                + "(SELECT COUNT(*) FROM ReviewLikes rl WHERE rl.review_id = mr.review_id) AS like_count, "
                + "CASE WHEN EXISTS (SELECT 1 FROM ReviewLikes rl WHERE rl.review_id = mr.review_id AND rl.user_id = ?) "
                + " THEN 1 ELSE 0 END AS liked_by_me, "
                + "CASE WHEN EXISTS (SELECT 1 FROM Bookings b JOIN Showtimes s ON b.showtime_id = s.showtime_id "
                + " WHERE b.user_id = mr.user_id AND s.movie_id = mr.movie_id AND b.payment_status = 'PAID' "
                + " AND DATEADD(SECOND, DATEDIFF(SECOND, CAST('00:00:00' AS TIME), s.end_time), CAST(s.show_date AS DATETIME)) <= GETDATE()) "
                + " THEN 1 ELSE 0 END AS verified_viewer "
                + "FROM MovieReviews mr "
                + "JOIN Users u ON mr.user_id = u.user_id "
                + "WHERE mr.movie_id = ? "
                + "ORDER BY mr.created_at DESC, mr.review_id DESC";
        List<MovieReview> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, currentUserId);
            ps.setInt(2, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapReview(rs, true));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public MovieReview getReviewById(int reviewId) {
        String sql = "SELECT mr.review_id, mr.movie_id, mr.user_id, u.full_name, u.role, "
                + "mr.rating, mr.comment, mr.is_anonymous, mr.created_at, mr.updated_at "
                + "FROM MovieReviews mr "
                + "JOIN Users u ON mr.user_id = u.user_id "
                + "WHERE mr.review_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reviewId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapReview(rs, false);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public double getAverageRating(int movieId) {
        String sql = "SELECT COALESCE(CAST(AVG(CAST(rating AS DECIMAL(3,2))) AS DECIMAL(3,1)), 0) "
                + "FROM MovieReviews WHERE movie_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getReviewCount(int movieId) {
        String sql = "SELECT COUNT(*) FROM MovieReviews WHERE movie_id = ?";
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

    public int createReview(int movieId, int userId, int rating, String comment, boolean isAnonymous) {
        String sql = "INSERT INTO MovieReviews (movie_id, user_id, rating, comment, is_anonymous) "
                + "VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, movieId);
            ps.setInt(2, userId);
            ps.setInt(3, rating);
            ps.setNString(4, comment);
            ps.setBoolean(5, isAnonymous);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) {
                        return keys.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean updateReview(int reviewId, int userId, int rating, String comment, boolean isAnonymous) {
        String sql = "UPDATE MovieReviews "
                + "SET rating = ?, comment = ?, is_anonymous = ?, updated_at = GETDATE() "
                + "WHERE review_id = ? AND user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, rating);
            ps.setNString(2, comment);
            ps.setBoolean(3, isAnonymous);
            ps.setInt(4, reviewId);
            ps.setInt(5, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteReview(int reviewId, int userId, boolean isAdmin) {
        String sql = isAdmin
                ? "DELETE FROM MovieReviews WHERE review_id = ?"
                : "DELETE FROM MovieReviews WHERE review_id = ? AND user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reviewId);
            if (!isAdmin) {
                ps.setInt(2, userId);
            }
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int[] toggleLike(int reviewId, int userId) {
        String checkSql = "SELECT 1 FROM ReviewLikes WHERE review_id = ? AND user_id = ?";
        String delSql = "DELETE FROM ReviewLikes WHERE review_id = ? AND user_id = ?";
        String insSql = "INSERT INTO ReviewLikes (review_id, user_id) VALUES (?, ?)";
        String countSql = "SELECT COUNT(*) FROM ReviewLikes WHERE review_id = ?";
        try (Connection conn = dbContext.getConnection()) {
            boolean existed = false;
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setInt(1, reviewId);
                ps.setInt(2, userId);
                try (ResultSet rs = ps.executeQuery()) {
                    existed = rs.next();
                }
            }
            if (existed) {
                try (PreparedStatement ps = conn.prepareStatement(delSql)) {
                    ps.setInt(1, reviewId);
                    ps.setInt(2, userId);
                    ps.executeUpdate();
                }
            } else {
                try (PreparedStatement ps = conn.prepareStatement(insSql)) {
                    ps.setInt(1, reviewId);
                    ps.setInt(2, userId);
                    ps.executeUpdate();
                }
            }
            int count = 0;
            try (PreparedStatement ps = conn.prepareStatement(countSql)) {
                ps.setInt(1, reviewId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        count = rs.getInt(1);
                    }
                }
            }
            return new int[]{existed ? 0 : 1, count};
        } catch (Exception e) {
            e.printStackTrace();
            return new int[]{0, 0};
        }
    }

    public int deleteReviewsByUserAndMovie(int userId, int movieId) {
        if (userId <= 0 || movieId <= 0) {
            return 0;
        }
        String sql = "DELETE FROM MovieReviews WHERE user_id = ? AND movie_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, movieId);
            return ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    private MovieReview mapReview(ResultSet rs, boolean includeExtras) throws SQLException {
        MovieReview r = new MovieReview();
        r.setReviewId(rs.getInt("review_id"));
        r.setMovieId(rs.getInt("movie_id"));
        r.setUserId(rs.getInt("user_id"));
        r.setAuthorName(rs.getNString("full_name"));
        r.setAuthorRole(rs.getString("role"));
        r.setRating(rs.getInt("rating"));
        r.setComment(rs.getNString("comment"));
        r.setAnonymous(rs.getBoolean("is_anonymous"));
        r.setCreatedAt(rs.getTimestamp("created_at"));
        r.setUpdatedAt(rs.getTimestamp("updated_at"));
        if (includeExtras) {
            r.setLikeCount(rs.getInt("like_count"));
            r.setLikedByMe(rs.getInt("liked_by_me") == 1);
            r.setVerifiedViewer(rs.getInt("verified_viewer") == 1);
        }
        return r;
    }
}
