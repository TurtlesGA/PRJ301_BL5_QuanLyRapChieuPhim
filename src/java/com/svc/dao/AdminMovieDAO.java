package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Types;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AdminMovieDAO {

    private static final Map<String, String> SORT_COLUMNS = Map.of(
            "id", "m.movie_id",
            "title", "m.title",
            "genre", "m.genre",
            "duration", "m.duration",
            "release", "m.release_date",
            "age", "m.age_rating",
            "status", "m.status"
    );

    private final DBContext dbContext = new DBContext();

    public int countMovies(String statusFilter) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM Movies m WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendStatusFilter(sql, params, statusFilter);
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

    public List<Map<String, Object>> getMoviesPaged(String statusFilter, int offset, int limit, String sortKey, String sortDir) {
        StringBuilder sql = new StringBuilder(
                "SELECT m.movie_id, m.title, COALESCE(mt.title, m.english_title, m.title) AS en_title, "
                + "m.genre, COALESCE(mt.genre, m.genre) AS en_genre, m.duration, m.release_date, m.end_date, "
                + "m.poster_url, m.age_rating, m.status, "
                + "(SELECT COUNT(*) FROM Showtimes s WHERE s.movie_id = m.movie_id) AS showtime_count "
                + "FROM Movies m "
                + "LEFT JOIN MovieTranslations mt ON mt.movie_id = m.movie_id AND mt.lang_code = 'en' "
                + "WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendStatusFilter(sql, params, statusFilter);
        sql.append(buildOrderBy(sortKey, sortDir)).append(" OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
        params.add(Math.max(0, offset));
        params.add(Math.max(1, limit));
        return executeMovieListQuery(sql.toString(), params);
    }

    public List<Map<String, Object>> getAllMoviesSorted(String statusFilter, String sortKey, String sortDir) {
        StringBuilder sql = new StringBuilder(
                "SELECT m.movie_id, m.title, COALESCE(mt.title, m.english_title, m.title) AS en_title, "
                + "m.genre, COALESCE(mt.genre, m.genre) AS en_genre, m.duration, m.release_date, m.end_date, "
                + "m.poster_url, m.age_rating, m.status, "
                + "(SELECT COUNT(*) FROM Showtimes s WHERE s.movie_id = m.movie_id) AS showtime_count "
                + "FROM Movies m "
                + "LEFT JOIN MovieTranslations mt ON mt.movie_id = m.movie_id AND mt.lang_code = 'en' "
                + "WHERE 1=1");
        List<Object> params = new ArrayList<>();
        appendStatusFilter(sql, params, statusFilter);
        sql.append(buildOrderBy(sortKey, sortDir));
        return executeMovieListQuery(sql.toString(), params);
    }

    private List<Map<String, Object>> executeMovieListQuery(String sql, List<Object> params) {
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            bindParams(ps, params);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("movieId", rs.getInt("movie_id"));
                    row.put("title", rs.getNString("title"));
                    row.put("enTitle", rs.getNString("en_title"));
                    row.put("genre", rs.getNString("genre"));
                    row.put("enGenre", rs.getNString("en_genre"));
                    row.put("duration", rs.getInt("duration"));
                    row.put("releaseDate", rs.getDate("release_date"));
                    row.put("endDate", rs.getDate("end_date"));
                    row.put("posterUrl", rs.getString("poster_url"));
                    row.put("ageRating", rs.getString("age_rating"));
                    row.put("status", rs.getString("status"));
                    row.put("showtimeCount", rs.getInt("showtime_count"));
                    list.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Map<String, String>> getAvailableGenrePairs() {
        Map<String, String> pairs = new LinkedHashMap<>();
        String sql = "SELECT DISTINCT m.genre AS vi_genre, COALESCE(mt.genre, m.genre) AS en_genre "
                + "FROM Movies m "
                + "LEFT JOIN MovieTranslations mt ON mt.movie_id = m.movie_id AND mt.lang_code = 'en' "
                + "WHERE m.genre IS NOT NULL AND LTRIM(RTRIM(m.genre)) <> '' "
                + "ORDER BY m.genre ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String vi = rs.getNString("vi_genre").trim();
                String en = rs.getNString("en_genre").trim();
                pairs.putIfAbsent(vi, en);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        List<Map<String, String>> list = new ArrayList<>();
        for (Map.Entry<String, String> entry : pairs.entrySet()) {
            Map<String, String> item = new HashMap<>();
            item.put("vi", entry.getKey());
            item.put("en", entry.getValue());
            list.add(item);
        }
        return list;
    }

    public Map<String, Object> findMovieForEdit(int movieId) {
        String sql = "SELECT m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
                + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
                + "m.age_rating, m.formats, m.status, "
                + "mtVi.title AS vi_title, mtVi.genre AS vi_genre, mtVi.director AS vi_director, mtVi.description AS vi_desc, "
                + "mtEn.title AS en_title, mtEn.genre AS en_genre, mtEn.director AS en_director, mtEn.description AS en_desc, "
                + "CASE WHEN mtEn.translation_id IS NOT NULL THEN 1 ELSE 0 END AS has_en "
                + "FROM Movies m "
                + "LEFT JOIN MovieTranslations mtVi ON mtVi.movie_id = m.movie_id AND mtVi.lang_code = 'vi' "
                + "LEFT JOIN MovieTranslations mtEn ON mtEn.movie_id = m.movie_id AND mtEn.lang_code = 'en' "
                + "WHERE m.movie_id = ?";
        String castSqlWithActors = "SELECT mc.actor_name, mc.role_name, mc.avatar_url, a.actor_id "
                + "FROM MovieCast mc "
                + "LEFT JOIN Actors a ON a.actor_name = mc.actor_name "
                + "WHERE mc.movie_id = ? ORDER BY mc.cast_id ASC";
        String castSqlPlain = "SELECT mc.actor_name, mc.role_name, mc.avatar_url "
                + "FROM MovieCast mc WHERE mc.movie_id = ? ORDER BY mc.cast_id ASC";
        String baseMovieSql = "SELECT m.movie_id, m.title, m.english_title, m.genre, m.duration, m.release_date, m.end_date, "
                + "m.director, m.cast, m.description, m.poster_url, m.backdrop_url, m.trailer_url, "
                + "m.age_rating, m.formats, m.status FROM Movies m WHERE m.movie_id = ?";
        DateTimeFormatter dmyFmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        try (Connection conn = dbContext.getConnection()) {
            Map<String, Object> m = null;
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, movieId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        m = new HashMap<>();
                        m.put("movieId", rs.getInt("movie_id"));
                        m.put("duration", rs.getInt("duration"));
                        m.put("releaseDate", rs.getDate("release_date") != null ? rs.getDate("release_date").toLocalDate().format(dmyFmt) : "");
                        m.put("endDate", rs.getDate("end_date") != null ? rs.getDate("end_date").toLocalDate().format(dmyFmt) : "");
                        m.put("ageRating", rs.getString("age_rating"));
                        m.put("formats", firstNonBlank(rs.getString("formats"), "2D"));
                        m.put("status", rs.getString("status"));
                        m.put("posterUrl", rs.getString("poster_url"));
                        m.put("trailerUrl", rs.getString("trailer_url"));
                        m.put("titleVi", firstNonBlank(rs.getNString("vi_title"), rs.getNString("title")));
                        m.put("genreVi", firstNonBlank(rs.getNString("vi_genre"), rs.getNString("genre")));
                        m.put("directorVi", firstNonBlank(rs.getNString("vi_director"), rs.getNString("director")));
                        m.put("descVi", firstNonBlank(rs.getNString("vi_desc"), rs.getNString("description")));
                        m.put("hasEn", rs.getInt("has_en") == 1 || !isBlank(rs.getNString("english_title")));
                        m.put("titleEn", firstNonBlank(rs.getNString("en_title"), rs.getNString("english_title")));
                        m.put("genreEn", rs.getNString("en_genre"));
                        m.put("directorEn", firstNonBlank(rs.getNString("en_director"), rs.getNString("director")));
                        m.put("descEn", rs.getNString("en_desc"));
                    }
                }
            } catch (Exception transEx) {
                transEx.printStackTrace();
                try (PreparedStatement psBase = conn.prepareStatement(baseMovieSql)) {
                    psBase.setInt(1, movieId);
                    try (ResultSet rs = psBase.executeQuery()) {
                        if (rs.next()) {
                            m = new HashMap<>();
                            m.put("movieId", rs.getInt("movie_id"));
                            m.put("duration", rs.getInt("duration"));
                            m.put("releaseDate", rs.getDate("release_date") != null ? rs.getDate("release_date").toLocalDate().format(dmyFmt) : "");
                            m.put("endDate", rs.getDate("end_date") != null ? rs.getDate("end_date").toLocalDate().format(dmyFmt) : "");
                            m.put("ageRating", rs.getString("age_rating"));
                            m.put("formats", firstNonBlank(rs.getString("formats"), "2D"));
                            m.put("status", rs.getString("status"));
                            m.put("posterUrl", rs.getString("poster_url"));
                            m.put("trailerUrl", rs.getString("trailer_url"));
                            m.put("titleVi", rs.getNString("title"));
                            m.put("genreVi", rs.getNString("genre"));
                            m.put("directorVi", rs.getNString("director"));
                            m.put("descVi", rs.getNString("description"));
                            m.put("hasEn", !isBlank(rs.getNString("english_title")));
                            m.put("titleEn", rs.getNString("english_title"));
                            m.put("genreEn", null);
                            m.put("directorEn", rs.getNString("director"));
                            m.put("descEn", null);
                        }
                    }
                }
            }
            if (m == null) return null;

            List<Map<String, Object>> castList = new ArrayList<>();
            try (PreparedStatement psCast = conn.prepareStatement(castSqlWithActors)) {
                psCast.setInt(1, movieId);
                try (ResultSet rsCast = psCast.executeQuery()) {
                    while (rsCast.next()) {
                        Map<String, Object> c = new HashMap<>();
                        c.put("actorId", rsCast.getObject("actor_id") != null ? rsCast.getInt("actor_id") : 0);
                        c.put("actorName", rsCast.getNString("actor_name"));
                        c.put("roleName", rsCast.getNString("role_name"));
                        c.put("avatarUrl", rsCast.getString("avatar_url"));
                        castList.add(c);
                    }
                }
            } catch (Exception castEx) {
                castEx.printStackTrace();
                try (PreparedStatement psPlain = conn.prepareStatement(castSqlPlain)) {
                    psPlain.setInt(1, movieId);
                    try (ResultSet rsCast = psPlain.executeQuery()) {
                        while (rsCast.next()) {
                            Map<String, Object> c = new HashMap<>();
                            c.put("actorId", 0);
                            c.put("actorName", rsCast.getNString("actor_name"));
                            c.put("roleName", rsCast.getNString("role_name"));
                            c.put("avatarUrl", rsCast.getString("avatar_url"));
                            castList.add(c);
                        }
                    }
                } catch (Exception ignored) {
                }
            }
            m.put("castList", castList);

            List<Map<String, Object>> galleryList = new ArrayList<>();
            String gallerySql = "SELECT gallery_id, image_url, caption FROM MovieGallery WHERE movie_id = ? ORDER BY gallery_id ASC";
            try (PreparedStatement psGal = conn.prepareStatement(gallerySql)) {
                psGal.setInt(1, movieId);
                try (ResultSet rsGal = psGal.executeQuery()) {
                    while (rsGal.next()) {
                        Map<String, Object> g = new HashMap<>();
                        g.put("galleryId", rsGal.getInt("gallery_id"));
                        g.put("imageUrl", rsGal.getString("image_url"));
                        g.put("caption", rsGal.getNString("caption") != null ? rsGal.getNString("caption") : "");
                        galleryList.add(g);
                    }
                }
            } catch (Exception ignored) {
            }
            m.put("galleryList", galleryList);
            return m;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean saveMovie(Integer movieId, Map<String, Object> data,
                             List<Map<String, String>> castList, List<Map<String, String>> galleryList) {
        String titleVi = (String) data.get("titleVi");
        String genreVi = (String) data.get("genreVi");
        String directorVi = (String) data.get("directorVi");
        String descVi = (String) data.get("descVi");
        boolean hasEn = Boolean.TRUE.equals(data.get("hasEn"));
        String titleEn = (String) data.get("titleEn");
        String genreEn = (String) data.get("genreEn");
        String directorEn = (String) data.get("directorEn");
        String descEn = (String) data.get("descEn");
        int duration = (Integer) data.get("duration");
        Date releaseDate = (Date) data.get("releaseDate");
        Date endDate = (Date) data.get("endDate");
        String ageRating = (String) data.get("ageRating");
        String formats = (String) data.get("formats");
        if (isBlank(formats)) formats = "2D";
        String status = (String) data.get("status");
        String posterUrl = (String) data.get("posterUrl");
        String trailerUrl = (String) data.get("trailerUrl");
        String castCsv = (String) data.get("castCsv");

        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int targetMovieId;
                if (movieId == null) {
                    String insertSql = "INSERT INTO Movies (title, english_title, genre, duration, release_date, end_date, "
                            + "director, cast, description, poster_url, backdrop_url, trailer_url, age_rating, formats, status) "
                            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                    try (PreparedStatement ps = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
                        ps.setNString(1, titleVi);
                        ps.setString(2, hasEn && !isBlank(titleEn) ? titleEn : titleVi);
                        ps.setNString(3, genreVi);
                        ps.setInt(4, duration);
                        ps.setDate(5, releaseDate);
                        if (endDate != null) ps.setDate(6, endDate); else ps.setNull(6, Types.DATE);
                        ps.setNString(7, directorVi);
                        ps.setNString(8, castCsv);
                        ps.setNString(9, descVi);
                        ps.setString(10, posterUrl);
                        ps.setString(11, posterUrl);
                        ps.setString(12, trailerUrl);
                        ps.setString(13, ageRating);
                        ps.setString(14, formats);
                        ps.setString(15, status);
                        ps.executeUpdate();
                        try (ResultSet keys = ps.getGeneratedKeys()) {
                            keys.next();
                            targetMovieId = keys.getInt(1);
                        }
                    }
                } else {
                    targetMovieId = movieId;
                    String updateSql = "UPDATE Movies SET title = ?, english_title = ?, genre = ?, duration = ?, "
                            + "release_date = ?, end_date = ?, director = ?, cast = ?, description = ?, "
                            + "poster_url = ?, trailer_url = ?, age_rating = ?, formats = ?, status = ? WHERE movie_id = ?";
                    try (PreparedStatement ps = conn.prepareStatement(updateSql)) {
                        ps.setNString(1, titleVi);
                        ps.setString(2, hasEn && !isBlank(titleEn) ? titleEn : titleVi);
                        ps.setNString(3, genreVi);
                        ps.setInt(4, duration);
                        ps.setDate(5, releaseDate);
                        if (endDate != null) ps.setDate(6, endDate); else ps.setNull(6, Types.DATE);
                        ps.setNString(7, directorVi);
                        ps.setNString(8, castCsv);
                        ps.setNString(9, descVi);
                        ps.setString(10, posterUrl);
                        ps.setString(11, trailerUrl);
                        ps.setString(12, ageRating);
                        ps.setString(13, formats);
                        ps.setString(14, status);
                        ps.setInt(15, targetMovieId);
                        if (ps.executeUpdate() <= 0) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                upsertTranslation(conn, targetMovieId, "vi", titleVi, genreVi, descVi, directorVi, castCsv);
                if (hasEn && !isBlank(titleEn)) {
                    upsertTranslation(conn, targetMovieId, "en", titleEn, !isBlank(genreEn) ? genreEn : genreVi,
                            !isBlank(descEn) ? descEn : descVi, !isBlank(directorEn) ? directorEn : directorVi, castCsv);
                } else {
                    try (PreparedStatement psDelEn = conn.prepareStatement(
                            "DELETE FROM MovieTranslations WHERE movie_id = ? AND lang_code = 'en'")) {
                        psDelEn.setInt(1, targetMovieId);
                        psDelEn.executeUpdate();
                    }
                }

                try (PreparedStatement psDelCast = conn.prepareStatement("DELETE FROM MovieCast WHERE movie_id = ?")) {
                    psDelCast.setInt(1, targetMovieId);
                    psDelCast.executeUpdate();
                }
                if (castList != null && !castList.isEmpty()) {
                    String insCast = "INSERT INTO MovieCast (movie_id, actor_name, role_name, avatar_url) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement psIns = conn.prepareStatement(insCast)) {
                        for (Map<String, String> c : castList) {
                            psIns.setInt(1, targetMovieId);
                            psIns.setNString(2, c.get("actorName"));
                            psIns.setNString(3, c.get("roleName"));
                            psIns.setString(4, c.get("avatarUrl"));
                            psIns.addBatch();
                        }
                        psIns.executeBatch();
                    }
                }

                if (galleryList != null) {
                    try (PreparedStatement psDelGal = conn.prepareStatement("DELETE FROM MovieGallery WHERE movie_id = ?")) {
                        psDelGal.setInt(1, targetMovieId);
                        psDelGal.executeUpdate();
                    }
                    if (!galleryList.isEmpty()) {
                        String insGal = "INSERT INTO MovieGallery (movie_id, image_url, caption) VALUES (?, ?, ?)";
                        try (PreparedStatement psInsGal = conn.prepareStatement(insGal)) {
                            for (Map<String, String> g : galleryList) {
                                psInsGal.setInt(1, targetMovieId);
                                psInsGal.setString(2, g.get("imageUrl"));
                                String cap = g.get("caption");
                                if (isBlank(cap)) {
                                    psInsGal.setNull(3, Types.NVARCHAR);
                                } else {
                                    psInsGal.setNString(3, cap);
                                }
                                psInsGal.addBatch();
                            }
                            psInsGal.executeBatch();
                        }
                    }
                }

                conn.commit();
                return true;
            } catch (Exception ex) {
                conn.rollback();
                throw ex;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private void upsertTranslation(Connection conn, int movieId, String langCode, String title,
                                   String genre, String desc, String director, String cast) throws Exception {
        String upd = "UPDATE MovieTranslations SET title = ?, genre = ?, description = ?, director = ?, cast = ? "
                + "WHERE movie_id = ? AND lang_code = ?";
        try (PreparedStatement ps = conn.prepareStatement(upd)) {
            ps.setNString(1, title);
            ps.setNString(2, genre);
            ps.setNString(3, desc);
            ps.setNString(4, director);
            ps.setNString(5, cast);
            ps.setInt(6, movieId);
            ps.setString(7, langCode);
            if (ps.executeUpdate() > 0) return;
        }
        String ins = "INSERT INTO MovieTranslations (movie_id, lang_code, title, genre, description, director, cast) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(ins)) {
            ps.setInt(1, movieId);
            ps.setString(2, langCode);
            ps.setNString(3, title);
            ps.setNString(4, genre);
            ps.setNString(5, desc);
            ps.setNString(6, director);
            ps.setNString(7, cast);
            ps.executeUpdate();
        }
    }

    public int countShowtimesForMovie(int movieId) {
        String sql = "SELECT COUNT(*) FROM Showtimes WHERE movie_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean deleteMovie(int movieId) {
        String sql = "DELETE FROM Movies WHERE movie_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private void appendStatusFilter(StringBuilder sql, List<Object> params, String statusFilter) {
        if ("NOW_SHOWING".equals(statusFilter) || "COMING_SOON".equals(statusFilter) || "ENDED".equals(statusFilter)) {
            sql.append(" AND m.status = ?");
            params.add(statusFilter);
        }
    }

    private String buildOrderBy(String sortKey, String sortDir) {
        String col = SORT_COLUMNS.getOrDefault(sortKey, "m.movie_id");
        String dir = "asc".equalsIgnoreCase(sortDir) ? "ASC" : "DESC";
        return " ORDER BY " + col + " " + dir + ("m.movie_id".equals(col) ? "" : ", m.movie_id DESC");
    }

    private void bindParams(PreparedStatement ps, List<Object> params) throws Exception {
        for (int i = 0; i < params.size(); i++) {
            Object val = params.get(i);
            if (val instanceof Integer) {
                ps.setInt(i + 1, (Integer) val);
            } else {
                ps.setString(i + 1, String.valueOf(val));
            }
        }
    }

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private static String firstNonBlank(String a, String b) {
        return !isBlank(a) ? a : (b != null ? b : "");
    }
}
