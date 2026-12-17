package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * DAO managing customizable info pages (InfoPages table).
 */
public class InfoPageDAO {

    private static final Map<String, String[]> DEFAULT_TITLES = Map.ofEntries(
            Map.entry("about", new String[]{"Giới Thiệu Starlight View Cinema (SVC)", "About Starlight View Cinema (SVC)"}),
            Map.entry("careers", new String[]{"Tuyển Dụng & Cơ Hội Nghề Nghiệp", "Careers & Opportunities"}),
            Map.entry("ads", new String[]{"Liên Hệ Quảng Cáo Tại Rạp SVC", "Cinema Advertising at SVC"}),
            Map.entry("partners", new String[]{"Hợp Tác & Nhượng Quyền Doanh Nghiệp", "Corporate Partnerships & Franchising"}),
            Map.entry("terms", new String[]{"Điều Khoản Chung Sử Dụng Dịch Vụ", "General Terms of Service"}),
            Map.entry("transaction-terms", new String[]{"Điều Khoản Giao Dịch Trực Tuyến", "Online Transaction Terms"}),
            Map.entry("payment-policy", new String[]{"Chính Sách Thanh Toán", "Payment Policy"}),
            Map.entry("privacy-policy", new String[]{"Chính Sách Bảo Mật", "Privacy Policy"}),
            Map.entry("theater-rules", new String[]{"Những Quy Định Tại Rạp Phim", "Theater Rules & Regulations"})
    );

    private final DBContext dbContext = new DBContext();

    /**
     * Returns all 9 info pages ordered by sort_order.
     */
    public List<Map<String, Object>> getAllPages() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT page_key, label_vi, label_en, title_vi, title_en, "
                + "content_vi, content_en, hero_image_url, sort_order, is_custom, updated_at "
                + "FROM InfoPages ORDER BY sort_order ASC, page_key ASC";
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

    /**
     * Returns only customized pages (is_custom = 1) keyed by page_key.
     */
    public Map<String, Map<String, Object>> getCustomPagesMap() {
        Map<String, Map<String, Object>> map = new LinkedHashMap<>();
        String sql = "SELECT page_key, label_vi, label_en, title_vi, title_en, "
                + "content_vi, content_en, hero_image_url, sort_order, is_custom, updated_at "
                + "FROM InfoPages WHERE is_custom = 1";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = mapRow(rs);
                map.put((String) row.get("pageKey"), row);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return map;
    }

    /**
     * Saves customized title, bilingual content, and optional hero image for a page.
     */
    public boolean saveCustomPage(String pageKey, String titleVi, String titleEn,
            String contentVi, String contentEn, String heroImageUrl) {
        String sql = "UPDATE InfoPages SET title_vi = ?, title_en = ?, "
                + "content_vi = ?, content_en = ?, hero_image_url = ?, "
                + "is_custom = 1, updated_at = GETDATE() WHERE page_key = ?";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, titleVi);
            ps.setString(2, titleEn);
            ps.setString(3, contentVi);
            ps.setString(4, contentEn);
            if (heroImageUrl == null || heroImageUrl.isBlank()) {
                ps.setNull(5, java.sql.Types.NVARCHAR);
            } else {
                ps.setString(5, heroImageUrl);
            }
            ps.setString(6, pageKey);
            return ps.executeUpdate() > 0;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    /**
     * Resets a page back to its built-in default JSP content (is_custom = 0).
     */
    public boolean resetToDefault(String pageKey) {
        String[] def = DEFAULT_TITLES.get(pageKey);
        if (def == null) {
            String sql = "UPDATE InfoPages SET content_vi = NULL, content_en = NULL, "
                    + "hero_image_url = NULL, is_custom = 0, updated_at = GETDATE() "
                    + "WHERE page_key = ?";
            try (Connection conn = dbContext.getConnection();
                    PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, pageKey);
                return ps.executeUpdate() > 0;
            } catch (Exception ex) {
                ex.printStackTrace();
                return false;
            }
        }
        String sql = "UPDATE InfoPages SET title_vi = ?, title_en = ?, "
                + "content_vi = NULL, content_en = NULL, "
                + "hero_image_url = NULL, is_custom = 0, updated_at = GETDATE() "
                + "WHERE page_key = ?";
        try (Connection conn = dbContext.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, def[0]);
            ps.setString(2, def[1]);
            ps.setString(3, pageKey);
            return ps.executeUpdate() > 0;
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    private Map<String, Object> mapRow(ResultSet rs) throws SQLException {
        Map<String, Object> row = new HashMap<>();
        row.put("pageKey", rs.getString("page_key"));
        row.put("labelVi", rs.getString("label_vi"));
        row.put("labelEn", rs.getString("label_en"));
        row.put("titleVi", rs.getString("title_vi"));
        row.put("titleEn", rs.getString("title_en"));
        row.put("contentVi", rs.getString("content_vi") == null ? "" : rs.getString("content_vi"));
        row.put("contentEn", rs.getString("content_en") == null ? "" : rs.getString("content_en"));
        row.put("heroImageUrl", rs.getString("hero_image_url") == null ? "" : rs.getString("hero_image_url"));
        row.put("sortOrder", rs.getInt("sort_order"));
        row.put("isCustom", rs.getBoolean("is_custom"));
        row.put("updatedAt", rs.getTimestamp("updated_at"));
        return row;
    }
}
