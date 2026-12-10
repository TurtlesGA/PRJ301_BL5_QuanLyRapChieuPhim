package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

public class AdminSettingDAO {

    private final DBContext dbContext = new DBContext();

    // Đọc toàn bộ cài đặt thành map key -> value
    public Map<String, String> getAllSettings() {
        String sql = "SELECT setting_key, setting_value FROM SystemSettings";
        Map<String, String> map = new HashMap<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                // setting_key là VARCHAR nên dùng getString; setting_value là NVARCHAR nên dùng getNString
                map.put(rs.getString("setting_key"), rs.getNString("setting_value"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return map;
    }

    // Có dòng thì cập nhật, chưa có thì thêm mới
    public boolean upsert(String key, String value) {
        String update = "UPDATE SystemSettings SET setting_value = ?, updated_at = GETDATE() WHERE setting_key = ?";
        String insert = "INSERT INTO SystemSettings (setting_key, setting_value) VALUES (?, ?)";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(update)) {
                ps.setNString(1, value);
                ps.setString(2, key);
                if (ps.executeUpdate() > 0) {
                    return true;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(insert)) {
                ps.setString(1, key);
                ps.setNString(2, value);
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}