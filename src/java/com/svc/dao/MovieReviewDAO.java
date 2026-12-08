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
        String sql = "SELECT mr.review_id, mr.movie_id, mr.user_id, u.full_name, u.role, "
                + "mr.rating, mr.comment, mr.is_anonymous, mr.created_at, mr.updated_at "
                + "FROM MovieReviews mr "
                + "JOIN Users u ON mr.user_id = u.user_id "
                + "WHERE mr.movie_id = ? "
                + "ORDER BY mr.created_at DESC, mr.review_id DESC";
        List<MovieReview> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapReview(rs));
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
                    return mapReview(rs);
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

    private MovieReview mapReview(ResultSet rs) throws SQLException {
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
        return r;
    }
}
