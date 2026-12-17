package com.svc.dao;

import com.svc.context.DBContext;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminComboDAO {

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getAllCombos() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT c.combo_id, c.combo_code, c.combo_name, c.combo_name_en, "
                + "c.description, c.description_en, c.price, c.image_url, c.badge_text, c.status, "
                + "(SELECT COUNT(*) FROM BookingCombos bc WHERE bc.combo_id = c.combo_id) "
                + "+ (SELECT COUNT(*) FROM ComboOrderItems coi WHERE coi.combo_id = c.combo_id) AS usage_count "
                + "FROM Combos c ORDER BY c.combo_id ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("comboId", rs.getInt("combo_id"));
                row.put("comboCode", rs.getString("combo_code"));
                row.put("comboName", rs.getNString("combo_name"));
                row.put("comboNameEn", rs.getNString("combo_name_en"));
                row.put("description", rs.getNString("description"));
                row.put("descriptionEn", rs.getNString("description_en"));
                row.put("price", rs.getBigDecimal("price"));
                row.put("imageUrl", rs.getString("image_url"));
                row.put("badgeText", rs.getNString("badge_text"));
                row.put("status", rs.getBoolean("status"));
                row.put("usageCount", rs.getInt("usage_count"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public int insertCombo(String code, String name, String nameEn, String desc, String descEn,
                           BigDecimal price, String imageUrl, String badgeText) {
        String dupSql = "SELECT 1 FROM Combos WHERE UPPER(combo_code) = UPPER(?)";
        String insSql = "INSERT INTO Combos (combo_code, combo_name, combo_name_en, description, description_en, price, image_url, badge_text, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setString(1, code);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(insSql)) {
                ps.setString(1, code);
                ps.setNString(2, name);
                ps.setNString(3, isBlank(nameEn) ? name : nameEn);
                ps.setNString(4, desc);
                ps.setNString(5, isBlank(descEn) ? desc : descEn);
                ps.setBigDecimal(6, price);
                ps.setString(7, isBlank(imageUrl) ? null : imageUrl);
                ps.setNString(8, isBlank(badgeText) ? null : badgeText);
                return ps.executeUpdate() > 0 ? 1 : -1;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public int updateCombo(int comboId, String code, String name, String nameEn, String desc, String descEn,
                           BigDecimal price, String imageUrl, String badgeText) {
        String dupSql = "SELECT 1 FROM Combos WHERE UPPER(combo_code) = UPPER(?) AND combo_id <> ?";
        String updSql = "UPDATE Combos SET combo_code = ?, combo_name = ?, combo_name_en = ?, "
                + "description = ?, description_en = ?, price = ?, image_url = ?, badge_text = ? WHERE combo_id = ?";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setString(1, code);
                psDup.setInt(2, comboId);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(updSql)) {
                ps.setString(1, code);
                ps.setNString(2, name);
                ps.setNString(3, isBlank(nameEn) ? name : nameEn);
                ps.setNString(4, desc);
                ps.setNString(5, isBlank(descEn) ? desc : descEn);
                ps.setBigDecimal(6, price);
                ps.setString(7, isBlank(imageUrl) ? null : imageUrl);
                ps.setNString(8, isBlank(badgeText) ? null : badgeText);
                ps.setInt(9, comboId);
                return ps.executeUpdate() > 0 ? 1 : -1;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public boolean toggleComboStatus(int comboId) {
        String sql = "UPDATE Combos SET status = CASE WHEN status = 1 THEN 0 ELSE 1 END WHERE combo_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comboId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int countUsage(int comboId) {
        String sql = "SELECT (SELECT COUNT(*) FROM BookingCombos WHERE combo_id = ?) "
                + "+ (SELECT COUNT(*) FROM ComboOrderItems WHERE combo_id = ?)";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comboId);
            ps.setInt(2, comboId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean deleteCombo(int comboId) {
        String sql = "DELETE FROM Combos WHERE combo_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comboId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}
