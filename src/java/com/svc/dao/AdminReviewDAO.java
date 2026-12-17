package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminReviewDAO {

    private static final Map<String, String> SORT_WORD_COLUMNS = Map.of(
            "id", "word_id",
            "pattern", "pattern",
            "matchType", "match_type",
            "category", "category",
            "severity", "severity",
            "status", "is_active"
    );

    private final DBContext dbContext = new DBContext();

    public int countReviews(Integer movieId, Integer ratingFilter) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM MovieReviews mr WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendReviewFilters(sql, params, movieId, ratingFilter);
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

    public List<Map<String, Object>> getReviewsPaged(Integer movieId, Integer ratingFilter, int offset, int limit) {
        StringBuilder sql = new StringBuilder(
                "SELECT mr.review_id, mr.movie_id, m.title AS movie_title, COALESCE(mt.title, m.english_title, m.title) AS movie_en_title, "
                + "u.username, u.full_name, u.role, mr.rating, mr.comment, mr.is_anonymous, mr.created_at, "
                + "(SELECT COUNT(*) FROM ReviewLikes rl WHERE rl.review_id = mr.review_id) AS like_count "
                + "FROM MovieReviews mr "
                + "JOIN Movies m ON m.movie_id = mr.movie_id "
                + "LEFT JOIN MovieTranslations mt ON mt.movie_id = m.movie_id AND mt.lang_code = 'en' "
                + "JOIN Users u ON u.user_id = mr.user_id "
                + "WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendReviewFilters(sql, params, movieId, ratingFilter);
        sql.append(" ORDER BY mr.created_at DESC, mr.review_id DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
        params.add(Math.max(0, offset));
        params.add(Math.max(1, limit));

        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("reviewId", rs.getInt("review_id"));
                    row.put("movieId", rs.getInt("movie_id"));
                    row.put("movieTitle", rs.getNString("movie_title"));
                    row.put("movieEnTitle", rs.getNString("movie_en_title"));
                    row.put("username", rs.getString("username"));
                    row.put("fullName", rs.getNString("full_name"));
                    row.put("role", rs.getString("role"));
                    row.put("rating", rs.getInt("rating"));
                    row.put("comment", rs.getNString("comment"));
                    row.put("anonymous", rs.getBoolean("is_anonymous"));
                    row.put("createdAt", rs.getTimestamp("created_at"));
                    row.put("likeCount", rs.getInt("like_count"));
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteReview(int reviewId) {
        String sql = "DELETE FROM MovieReviews WHERE review_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reviewId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Map<String, Object>> getMovieOptions() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT movie_id, title FROM Movies ORDER BY title ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("movie_id"));
                row.put("title", rs.getNString("title"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Map<String, Object>> getAllBannedWords() {
        return getAllBannedWords("id", "desc");
    }

    public List<Map<String, Object>> getAllBannedWords(String sortKey, String sortDir) {
        List<Map<String, Object>> list = new ArrayList<>();
        String col = SORT_WORD_COLUMNS.getOrDefault(sortKey, "word_id");
        String dir = "asc".equalsIgnoreCase(sortDir) ? "ASC" : "DESC";
        String orderBy = " ORDER BY " + col + " " + dir + ("word_id".equals(col) ? "" : ", word_id DESC");
        String sql = "SELECT word_id, pattern, match_type, category, severity, is_active, created_at "
                + "FROM BannedWords" + orderBy;
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("wordId", rs.getInt("word_id"));
                row.put("pattern", rs.getNString("pattern"));
                row.put("matchType", rs.getString("match_type"));
                row.put("category", rs.getString("category"));
                row.put("severity", rs.getInt("severity"));
                row.put("active", rs.getBoolean("is_active"));
                row.put("createdAt", rs.getTimestamp("created_at"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public int updateBannedWord(int wordId, String pattern, String matchType, String category, int severity) {
        String dupSql = "SELECT 1 FROM BannedWords WHERE pattern = ? AND word_id <> ?";
        String updSql = "UPDATE BannedWords SET pattern = ?, match_type = ?, category = ?, severity = ? WHERE word_id = ?";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setNString(1, pattern);
                psDup.setInt(2, wordId);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(updSql)) {
                ps.setNString(1, pattern);
                ps.setString(2, matchType);
                ps.setString(3, category);
                ps.setInt(4, severity);
                ps.setInt(5, wordId);
                return ps.executeUpdate() > 0 ? 1 : -1;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public int insertBannedWord(String pattern, String matchType, String category, int severity) {
        String dupSql = "SELECT 1 FROM BannedWords WHERE pattern = ?";
        String insSql = "INSERT INTO BannedWords (pattern, match_type, category, severity, is_active) VALUES (?, ?, ?, ?, 1)";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setNString(1, pattern);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(insSql)) {
                ps.setNString(1, pattern);
                ps.setString(2, matchType);
                ps.setString(3, category);
                ps.setInt(4, severity);
                return ps.executeUpdate() > 0 ? 1 : -1;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public boolean toggleBannedWord(int wordId) {
        String sql = "UPDATE BannedWords SET is_active = CASE WHEN is_active = 1 THEN 0 ELSE 1 END WHERE word_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, wordId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteBannedWord(int wordId) {
        String sql = "DELETE FROM BannedWords WHERE word_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, wordId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private void appendReviewFilters(StringBuilder sql, List<Object> params, Integer movieId, Integer ratingFilter) {
        if (movieId != null && movieId > 0) {
            sql.append(" AND mr.movie_id = ?");
            params.add(movieId);
        }
        if (ratingFilter != null && ratingFilter >= 1 && ratingFilter <= 5) {
            sql.append(" AND mr.rating = ?");
            params.add(ratingFilter);
        }
    }

    private void bindParams(PreparedStatement ps, List<Object> params) throws Exception {
        for (int i = 0; i < params.size(); i++) {
            ps.setInt(i + 1, (Integer) params.get(i));
        }
    }
}
