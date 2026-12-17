package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class FaqDAO {

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getAllFaqs() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT faq_id, category_vi, category_en, question_vi, question_en, "
                + "answer_vi, answer_en, sort_order, is_active, updated_at "
                + "FROM FaqItems ORDER BY sort_order ASC, faq_id ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Map<String, Object>> getActiveFaqsGrouped() {
        Map<String, Map<String, Object>> groups = new LinkedHashMap<>();
        String sql = "SELECT faq_id, category_vi, category_en, question_vi, question_en, "
                + "answer_vi, answer_en, sort_order, is_active, updated_at "
                + "FROM FaqItems WHERE is_active = 1 ORDER BY sort_order ASC, faq_id ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = mapRow(rs);
                String catVi = (String) row.get("categoryVi");
                String catEn = (String) row.get("categoryEn");
                Map<String, Object> grp = groups.computeIfAbsent(catVi, k -> {
                    Map<String, Object> g = new HashMap<>();
                    g.put("categoryVi", catVi);
                    g.put("categoryEn", catEn);
                    g.put("items", new ArrayList<Map<String, Object>>());
                    return g;
                });
                @SuppressWarnings("unchecked")
                List<Map<String, Object>> items = (List<Map<String, Object>>) grp.get("items");
                items.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new ArrayList<>(groups.values());
    }

    public boolean insertFaq(String catVi, String catEn, String qVi, String qEn, String aVi, String aEn, int sortOrder) {
        String sql = "INSERT INTO FaqItems (category_vi, category_en, question_vi, question_en, answer_vi, answer_en, sort_order, is_active) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, catVi);
            ps.setNString(2, isBlank(catEn) ? catVi : catEn);
            ps.setNString(3, qVi);
            ps.setNString(4, isBlank(qEn) ? qVi : qEn);
            ps.setNString(5, aVi);
            ps.setNString(6, isBlank(aEn) ? aVi : aEn);
            ps.setInt(7, Math.max(1, sortOrder));
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateFaq(int faqId, String catVi, String catEn, String qVi, String qEn, String aVi, String aEn, int sortOrder) {
        String sql = "UPDATE FaqItems SET category_vi = ?, category_en = ?, question_vi = ?, question_en = ?, "
                + "answer_vi = ?, answer_en = ?, sort_order = ?, updated_at = GETDATE() WHERE faq_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, catVi);
            ps.setNString(2, isBlank(catEn) ? catVi : catEn);
            ps.setNString(3, qVi);
            ps.setNString(4, isBlank(qEn) ? qVi : qEn);
            ps.setNString(5, aVi);
            ps.setNString(6, isBlank(aEn) ? aVi : aEn);
            ps.setInt(7, Math.max(1, sortOrder));
            ps.setInt(8, faqId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean toggleFaq(int faqId) {
        String sql = "UPDATE FaqItems SET is_active = CASE WHEN is_active = 1 THEN 0 ELSE 1 END, updated_at = GETDATE() WHERE faq_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, faqId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteFaq(int faqId) {
        String sql = "DELETE FROM FaqItems WHERE faq_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, faqId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private Map<String, Object> mapRow(ResultSet rs) throws Exception {
        Map<String, Object> row = new HashMap<>();
        row.put("faqId", rs.getInt("faq_id"));
        row.put("categoryVi", rs.getNString("category_vi"));
        row.put("categoryEn", rs.getNString("category_en"));
        row.put("questionVi", rs.getNString("question_vi"));
        row.put("questionEn", rs.getNString("question_en"));
        row.put("answerVi", rs.getNString("answer_vi"));
        row.put("answerEn", rs.getNString("answer_en"));
        row.put("sortOrder", rs.getInt("sort_order"));
        row.put("active", rs.getBoolean("is_active"));
        row.put("updatedAt", rs.getTimestamp("updated_at"));
        return row;
    }

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}
