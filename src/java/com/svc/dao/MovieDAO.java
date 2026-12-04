package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Movie;
import com.svc.model.MovieCastItem;
import com.svc.model.MovieGalleryItem;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MovieDAO {

    private static final String BASE_SELECT =
            "SELECT m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
            + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
            + "m.age_rating, m.formats, m.status, m.language, m.country, "
            + "mt.title AS en_title, mt.genre AS en_genre, mt.description AS en_description "
            + "FROM Movies m "
            + "LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' ";

    private final DBContext dbContext = new DBContext();

    public List<Movie> getMoviesByStatus(String status) {
        String sql = BASE_SELECT + "WHERE m.status = ? ORDER BY m.release_date ASC, m.movie_id ASC";
        List<Movie> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapMovie(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> getHeroMovies() {
        return getMoviesByStatus("NOW_SHOWING");
    }

    public Movie getMovieById(int movieId) {
        String sql = BASE_SELECT + "WHERE m.movie_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapMovie(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Movie> getRecommendedMovies(int excludeMovieId, int limit) {
        String sql = "SELECT TOP (?) m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
                + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
                + "m.age_rating, m.formats, m.status, m.language, m.country, "
                + "mt.title AS en_title, mt.genre AS en_genre, mt.description AS en_description "
                + "FROM Movies m "
                + "LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' "
                + "WHERE m.movie_id <> ? "
                + "ORDER BY CASE WHEN m.status = 'NOW_SHOWING' THEN 0 ELSE 1 END, m.release_date ASC";
        List<Movie> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ps.setInt(2, excludeMovieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapMovie(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<MovieCastItem> getCastByMovieId(int movieId) {
        String sql = "SELECT cast_id, movie_id, actor_name, role_name, avatar_url "
                + "FROM MovieCast WHERE movie_id = ? ORDER BY cast_id ASC";
        List<MovieCastItem> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MovieCastItem item = new MovieCastItem();
                    item.setCastId(rs.getInt("cast_id"));
                    item.setMovieId(rs.getInt("movie_id"));
                    item.setActorName(rs.getNString("actor_name"));
                    item.setRoleName(rs.getNString("role_name"));
                    item.setAvatarUrl(rs.getString("avatar_url"));
                    list.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<MovieGalleryItem> getGalleryByMovieId(int movieId) {
        String sql = "SELECT gallery_id, movie_id, image_url, caption "
                + "FROM MovieGallery WHERE movie_id = ? ORDER BY gallery_id ASC";
        List<MovieGalleryItem> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MovieGalleryItem item = new MovieGalleryItem();
                    item.setGalleryId(rs.getInt("gallery_id"));
                    item.setMovieId(rs.getInt("movie_id"));
                    item.setImageUrl(rs.getString("image_url"));
                    item.setCaption(rs.getNString("caption"));
                    list.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> searchMovies(String keyword, String status) {
        StringBuilder sql = new StringBuilder(BASE_SELECT).append("WHERE 1=1 ");
        List<String> params = new ArrayList<>();

        if (status != null && !status.trim().isEmpty() && !"ALL".equalsIgnoreCase(status.trim())) {
            sql.append("AND m.status = ? ");
            params.add(status.trim());
        }
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (m.title LIKE ? OR m.english_title LIKE ? OR m.genre LIKE ? OR mt.title LIKE ? OR m.cast LIKE ?) ");
            String pattern = "%" + keyword.trim() + "%";
            for (int i = 0; i < 5; i++) {
                params.add(pattern);
            }
        }
        sql.append("ORDER BY CASE WHEN m.status = 'NOW_SHOWING' THEN 0 ELSE 1 END, m.release_date ASC");

        List<Movie> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setNString(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapMovie(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private Movie mapMovie(ResultSet rs) throws SQLException {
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
        return m;
    }
}
