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
import java.util.Map;

public class MovieDAO {

    private static final Map<String, List<String>> GENRE_TOKENS = Map.ofEntries(
            Map.entry("action", List.of("Hành Động", "Action")),
            Map.entry("comedy", List.of("Hài Hước", "Comedy")),
            Map.entry("romance", List.of("Tình Cảm", "Romance")),
            Map.entry("drama", List.of("Tâm Lý", "Drama")),
            Map.entry("horror", List.of("Kinh Dị", "Horror")),
            Map.entry("thriller", List.of("Giật Gân", "Thriller")),
            Map.entry("science-fiction", List.of("Khoa Học Viễn Tưởng", "Sci-Fi", "Science Fiction")),
            Map.entry("fantasy", List.of("Giả Tưởng", "Fantasy")),
            Map.entry("animation", List.of("Hoạt Hình", "Animation")),
            Map.entry("documentary", List.of("Tài Liệu", "Documentary")),
            Map.entry("musical", List.of("Âm Nhạc", "Ca Nhạc", "Musical", "Music")),
            Map.entry("mystery", List.of("Bí Ẩn", "Mystery")),
            Map.entry("adventure", List.of("Phiêu Lưu", "Adventure")),
            Map.entry("crime", List.of("Tội Phạm", "Crime")),
            Map.entry("historical", List.of("Lịch Sử", "Historical"))
    );

    private static String buildBaseSelect(boolean includeStaffAdminReviews) {
        String ratingFilter = "FROM MovieReviews mr JOIN Users u ON mr.user_id = u.user_id WHERE mr.movie_id = m.movie_id";
        return "SELECT m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
                + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
                + "m.age_rating, m.formats, m.status, m.language, m.country, "
                + "mt.title AS en_title, mt.genre AS en_genre, mt.description AS en_description, "
                + "COALESCE((SELECT AVG(CAST(mr.rating AS FLOAT)) " + ratingFilter + "), 0) AS avg_rating, "
                + "(SELECT COUNT(*) " + ratingFilter + ") AS review_count "
                + "FROM Movies m "
                + "LEFT JOIN MovieTranslations mt ON m.movie_id = mt.movie_id AND mt.lang_code = 'en' ";
    }

    private final DBContext dbContext = new DBContext();

    public List<Movie> getMoviesByStatus(String status) {
        return getMoviesByStatus(status, false);
    }

    public List<Movie> getMoviesByStatus(String status, boolean includeStaffAdminReviews) {
        String sql = buildBaseSelect(includeStaffAdminReviews) + "WHERE m.status = ? ORDER BY m.release_date ASC, m.movie_id ASC";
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
        return getHeroMovies(false);
    }

    public List<Movie> getHeroMovies(boolean includeStaffAdminReviews) {
        return getMoviesByStatus("NOW_SHOWING", includeStaffAdminReviews);
    }

    public Movie getMovieById(int movieId) {
        return getMovieById(movieId, false);
    }

    public Movie getMovieById(int movieId, boolean includeStaffAdminReviews) {
        String sql = buildBaseSelect(includeStaffAdminReviews) + "WHERE m.movie_id = ?";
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
        return getRecommendedMovies(excludeMovieId, limit, false);
    }

    public List<Movie> getRecommendedMovies(int excludeMovieId, int limit, boolean includeStaffAdminReviews) {
        String ratingFilter = "FROM MovieReviews mr JOIN Users u ON mr.user_id = u.user_id WHERE mr.movie_id = m.movie_id";
        String sql = "SELECT TOP (?) m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
                + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
                + "m.age_rating, m.formats, m.status, m.language, m.country, "
                + "mt.title AS en_title, mt.genre AS en_genre, mt.description AS en_description, "
                + "COALESCE((SELECT AVG(CAST(mr.rating AS FLOAT)) " + ratingFilter + "), 0) AS avg_rating, "
                + "(SELECT COUNT(*) " + ratingFilter + ") AS review_count "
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
        return searchMovies(keyword, status, null, "vi");
    }

    public List<Movie> searchMovies(String keyword, String status, String genre) {
        return searchMovies(keyword, status, genre, "vi");
    }

    public List<Movie> searchMovies(String keyword, String status, String genre, String lang) {
        return searchMovies(keyword, status, genre, lang, false);
    }

    public List<Movie> searchMovies(String keyword, String status, String genre, String lang,
                                    boolean includeStaffAdminReviews) {
        return searchMovies(keyword, status, genre, null, lang, includeStaffAdminReviews);
    }

    public List<Movie> searchMovies(String keyword, String status, String genre, String ageRating, String lang,
                                    boolean includeStaffAdminReviews) {
        StringBuilder sql = new StringBuilder(buildBaseSelect(includeStaffAdminReviews)).append("WHERE 1=1 ");
        List<String> params = new ArrayList<>();

        if (status != null && !status.trim().isEmpty() && !"ALL".equalsIgnoreCase(status.trim())) {
            sql.append("AND m.status = ? ");
            params.add(status.trim());
        }

        if (ageRating != null && !ageRating.trim().isEmpty() && !"ALL".equalsIgnoreCase(ageRating.trim())) {
            sql.append("AND UPPER(LTRIM(RTRIM(m.age_rating))) = ? ");
            params.add(ageRating.trim().toUpperCase());
        }

        String cleanKeyword = sanitizeKeyword(keyword);
        String titleExpr = "en".equalsIgnoreCase(lang)
                ? "COALESCE(mt.title, m.english_title, m.title)"
                : "m.title";
        String escapedKeyword = null;
        if (!cleanKeyword.isEmpty()) {
            escapedKeyword = escapeLike(cleanKeyword);
            sql.append("AND ").append(titleExpr).append(" LIKE ? ESCAPE '\\' ");
            params.add("%" + escapedKeyword + "%");
        }

        if (genre != null && !genre.trim().isEmpty() && !"ALL".equalsIgnoreCase(genre.trim())) {
            String normalizedGenre = genre.trim().toLowerCase();
            List<String> tokens = GENRE_TOKENS.get(normalizedGenre);
            if (tokens != null && !tokens.isEmpty()) {
                sql.append("AND (");
                for (int i = 0; i < tokens.size(); i++) {
                    if (i > 0) {
                        sql.append(" OR ");
                    }
                    sql.append("(m.genre LIKE ? OR mt.genre LIKE ?)");
                    String tokenPattern = "%" + tokens.get(i) + "%";
                    params.add(tokenPattern);
                    params.add(tokenPattern);
                }
                sql.append(") ");
            } else {
                sql.append("AND (m.genre LIKE ? OR mt.genre LIKE ?) ");
                String genrePattern = "%" + genre.trim() + "%";
                params.add(genrePattern);
                params.add(genrePattern);
            }
        }

        sql.append("ORDER BY ");
        if (escapedKeyword != null) {
            sql.append("CASE WHEN ").append(titleExpr).append(" LIKE ? ESCAPE '\\' THEN 0 ELSE 1 END, ");
            params.add(escapedKeyword + "%");
        }
        sql.append("CASE WHEN m.status = 'NOW_SHOWING' THEN 0 ELSE 1 END, m.release_date ASC");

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

    private static String sanitizeKeyword(String keyword) {
        if (keyword == null) {
            return "";
        }
        String collapsed = keyword.trim().replaceAll("\\s+", " ");
        return collapsed.length() > 100 ? collapsed.substring(0, 100) : collapsed;
    }

    private static String escapeLike(String value) {
        return value
                .replace("\\", "\\\\")
                .replace("%", "\\%")
                .replace("_", "\\_")
                .replace("[", "\\[");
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
        m.setAvgRating(rs.getDouble("avg_rating"));
        m.setReviewCount(rs.getInt("review_count"));
        return m;
    }
}
