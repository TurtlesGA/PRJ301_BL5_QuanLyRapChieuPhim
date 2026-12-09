package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Movie;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class WatchlistDAO {

    private final DBContext dbContext = new DBContext();

    public Set<Integer> getWatchlistMovieIds(int userId) {
        Set<Integer> ids = new HashSet<>();
        if (userId <= 0) {
            return ids;
        }
        String sql = "SELECT movie_id FROM MovieWatchlist WHERE user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ids.add(rs.getInt("movie_id"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return ids;
    }

    public List<Movie> getWatchlistMovies(int userId) {
        List<Movie> list = new ArrayList<>();
        if (userId <= 0) {
            return list;
        }
        String sql = "SELECT m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
                + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
                + "m.age_rating, m.formats, m.status, m.language, m.country, "
                + "mt.title AS en_title, mt.genre AS en_genre, mt.description AS en_description, "
                + "COALESCE((SELECT AVG(CAST(mr.rating AS FLOAT)) FROM MovieReviews mr WHERE mr.movie_id = m.movie_id), 0) AS avg_rating, "
                + "(SELECT COUNT(*) FROM MovieReviews mr WHERE mr.movie_id = m.movie_id) AS review_count "
                + "FROM MovieWatchlist mw "
                + "JOIN Movies m ON mw.movie_id = m.movie_id "
                + "LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' "
                + "WHERE mw.user_id = ? "
                + "ORDER BY mw.created_at DESC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Movie m = new Movie();
                    m.setMovieId(rs.getInt("movie_id"));
                    m.setTitle(rs.getNString("title"));
                    m.setEnglishTitle(rs.getNString("english_title"));
                    m.setGenre(rs.getNString("genre"));
                    m.setDuration(rs.getInt("duration"));
                    m.setReleaseDate(rs.getDate("release_date"));
                    m.setEndDate(rs.getDate("end_date"));
                    m.setDirector(rs.getNString("director"));
                    m.setCast(rs.getNString("cast"));
                    m.setDescription(rs.getNString("description"));
                    m.setPosterUrl(rs.getString("poster_url"));
                    m.setBackdropUrl(rs.getString("backdrop_url"));
                    m.setTrailerUrl(rs.getString("trailer_url"));
                    m.setAgeRating(rs.getString("age_rating"));
                    m.setFormats(rs.getString("formats"));
                    m.setStatus(rs.getString("status"));
                    m.setLanguage(rs.getNString("language"));
                    m.setCountry(rs.getNString("country"));
                    m.setEnTitle(rs.getNString("en_title"));
                    m.setEnGenre(rs.getNString("en_genre"));
                    m.setEnDescription(rs.getNString("en_description"));
                    m.setAvgRating(rs.getDouble("avg_rating"));
                    m.setReviewCount(rs.getInt("review_count"));
                    list.add(m);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean toggleWatchlist(int userId, int movieId) {
        String checkSql = "SELECT 1 FROM MovieWatchlist WHERE user_id = ? AND movie_id = ?";
        String deleteSql = "DELETE FROM MovieWatchlist WHERE user_id = ? AND movie_id = ?";
        String insertSql = "INSERT INTO MovieWatchlist (user_id, movie_id) VALUES (?, ?)";
        try (Connection conn = dbContext.getConnection()) {
            boolean exists = false;
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setInt(1, userId);
                ps.setInt(2, movieId);
                try (ResultSet rs = ps.executeQuery()) {
                    exists = rs.next();
                }
            }
            if (exists) {
                try (PreparedStatement psDel = conn.prepareStatement(deleteSql)) {
                    psDel.setInt(1, userId);
                    psDel.setInt(2, movieId);
                    psDel.executeUpdate();
                }
                return false;
            } else {
                try (PreparedStatement psIns = conn.prepareStatement(insertSql)) {
                    psIns.setInt(1, userId);
                    psIns.setInt(2, movieId);
                    psIns.executeUpdate();
                }
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
