package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * DAO managing cinema complexes (Cinemas table).
 */
public class CinemaDAO {

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getAllCinemas(String cityFilter, String sort, String dir) {
        List<Map<String, Object>> list = new ArrayList<>();
        String orderCol;
        switch (sort == null ? "" : sort.toLowerCase()) {
            case "name" -> orderCol = "name_vi";
            case "city" -> orderCol = "city_vi";
            case "status" -> orderCol = "is_active";
            default -> orderCol = "cinema_id";
        }
        String orderDir = "desc".equalsIgnoreCase(dir) ? "DESC" : "ASC";
        boolean hasCityFilter = cityFilter != null && !cityFilter.isBlank() && !"ALL".equalsIgnoreCase(cityFilter);

        StringBuilder sql = new StringBuilder(
                "SELECT cinema_id, city_vi, city_en, name_vi, name_en, address_vi, address_en, "
                + "fax, hotline, latitude, longitude, map_query, image_urls, is_active, updated_at "
                + "FROM Cinemas");
        if (hasCityFilter) {
            sql.append(" WHERE city_vi = ?");
        }
        sql.append(" ORDER BY ").append(orderCol).append(" ").append(orderDir);
        if (!"cinema_id".equals(orderCol)) {
            sql.append(", cinema_id ASC");
        }

        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            if (hasCityFilter) {
                ps.setString(1, cityFilter.trim());
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return list;
    }

    public List<String> getDistinctCities() {
        List<String> cities = new ArrayList<>();
        String sql = "SELECT DISTINCT city_vi FROM Cinemas ORDER BY city_vi ASC";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String c = rs.getString("city_vi");
                if (c != null && !c.isBlank()) {
                    cities.add(c);
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return cities;
    }

    public List<Map<String, Object>> getActiveCinemas() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT cinema_id, city_vi, city_en, name_vi, name_en, address_vi, address_en, "
                + "fax, hotline, latitude, longitude, map_query, image_urls, is_active, updated_at "
                + "FROM Cinemas WHERE is_active = 1 ORDER BY cinema_id ASC";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return list;
    }

    public boolean insertCinema(String cityVi, String cityEn, String nameVi, String nameEn,
            String addressVi, String addressEn, String fax, String hotline,
            double lat, double lng, String mapQuery, String imageUrls) {
        String sql = "INSERT INTO Cinemas (city_vi, city_en, name_vi, name_en, address_vi, address_en, "
                + "fax, hotline, latitude, longitude, map_query, image_urls, is_active) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            bindFields(ps, cityVi, cityEn, nameVi, nameEn, addressVi, addressEn,
                    fax, hotline, lat, lng, mapQuery, imageUrls);
            return ps.executeUpdate() > 0;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean updateCinema(int cinemaId, String cityVi, String cityEn, String nameVi, String nameEn,
            String addressVi, String addressEn, String fax, String hotline,
            double lat, double lng, String mapQuery, String imageUrls) {
        String sql = "UPDATE Cinemas SET city_vi = ?, city_en = ?, name_vi = ?, name_en = ?, "
                + "address_vi = ?, address_en = ?, fax = ?, hotline = ?, "
                + "latitude = ?, longitude = ?, map_query = ?, image_urls = ?, updated_at = GETDATE() "
                + "WHERE cinema_id = ?";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            bindFields(ps, cityVi, cityEn, nameVi, nameEn, addressVi, addressEn,
                    fax, hotline, lat, lng, mapQuery, imageUrls);
            ps.setInt(13, cinemaId);
            return ps.executeUpdate() > 0;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean toggleCinema(int cinemaId) {
        String sql = "UPDATE Cinemas SET is_active = CASE WHEN is_active = 1 THEN 0 ELSE 1 END, "
                + "updated_at = GETDATE() WHERE cinema_id = ?";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cinemaId);
            return ps.executeUpdate() > 0;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean deleteCinema(int cinemaId) {
        String sql = "DELETE FROM Cinemas WHERE cinema_id = ?";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, cinemaId);
            return ps.executeUpdate() > 0;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    private void bindFields(PreparedStatement ps, String cityVi, String cityEn, String nameVi, String nameEn,
            String addressVi, String addressEn, String fax, String hotline,
            double lat, double lng, String mapQuery, String imageUrls) throws SQLException {
        ps.setString(1, cityVi);
        ps.setString(2, cityEn);
        ps.setString(3, nameVi);
        ps.setString(4, nameEn);
        ps.setString(5, addressVi);
        ps.setString(6, addressEn);
        if (fax == null || fax.isBlank()) {
            ps.setNull(7, java.sql.Types.VARCHAR);
        } else {
            ps.setString(7, fax);
        }
        ps.setString(8, hotline);
        ps.setDouble(9, lat);
        ps.setDouble(10, lng);
        if (mapQuery == null || mapQuery.isBlank()) {
            ps.setNull(11, java.sql.Types.NVARCHAR);
        } else {
            ps.setString(11, mapQuery);
        }
        if (imageUrls == null || imageUrls.isBlank()) {
            ps.setNull(12, java.sql.Types.NVARCHAR);
        } else {
            ps.setString(12, imageUrls);
        }
    }

    private Map<String, Object> mapRow(ResultSet rs) throws SQLException {
        Map<String, Object> row = new HashMap<>();
        String rawImages = rs.getString("image_urls");
        String imageUrls = rawImages == null ? "" : rawImages;
        String firstImageUrl = "";
        for (String line : imageUrls.split("\\r?\\n")) {
            String trimmed = line.trim();
            if (!trimmed.isEmpty()) {
                firstImageUrl = trimmed;
                break;
            }
        }
        row.put("cinemaId", rs.getInt("cinema_id"));
        row.put("cityVi", rs.getString("city_vi"));
        row.put("cityEn", rs.getString("city_en"));
        row.put("nameVi", rs.getString("name_vi"));
        row.put("nameEn", rs.getString("name_en"));
        row.put("addressVi", rs.getString("address_vi"));
        row.put("addressEn", rs.getString("address_en"));
        row.put("fax", rs.getString("fax") == null ? "" : rs.getString("fax"));
        row.put("hotline", rs.getString("hotline"));
        row.put("latitude", rs.getDouble("latitude"));
        row.put("longitude", rs.getDouble("longitude"));
        row.put("mapQuery", rs.getString("map_query") == null ? "" : rs.getString("map_query"));
        row.put("imageUrls", imageUrls);
        row.put("firstImageUrl", firstImageUrl);
        row.put("active", rs.getBoolean("is_active"));
        row.put("updatedAt", rs.getTimestamp("updated_at"));
        return row;
    }
}
