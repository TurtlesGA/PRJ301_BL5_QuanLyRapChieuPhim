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

public class AdminPricingDAO {

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getAllRules() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT rule_id, rule_code, rule_name, rule_name_en, rule_type, condition_key, "
                + "adjustment_type, adjustment_value, is_active "
                + "FROM PricingRules ORDER BY rule_type ASC, rule_id ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("ruleId", rs.getInt("rule_id"));
                row.put("ruleCode", rs.getString("rule_code"));
                row.put("ruleName", rs.getNString("rule_name"));
                row.put("ruleNameEn", rs.getNString("rule_name_en"));
                row.put("ruleType", rs.getString("rule_type"));
                row.put("conditionKey", rs.getString("condition_key"));
                row.put("adjustmentType", rs.getString("adjustment_type"));
                row.put("adjustmentValue", rs.getBigDecimal("adjustment_value"));
                row.put("active", rs.getBoolean("is_active"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateRule(int ruleId, String ruleName, String ruleNameEn,
                              String conditionKey, String adjustmentType, BigDecimal adjustmentValue) {
        boolean hasCond = conditionKey != null && !conditionKey.isBlank();
        String sql = hasCond
                ? "UPDATE PricingRules SET rule_name = ?, rule_name_en = ?, condition_key = ?, "
                  + "adjustment_type = ?, adjustment_value = ? WHERE rule_id = ?"
                : "UPDATE PricingRules SET rule_name = ?, rule_name_en = ?, "
                  + "adjustment_type = ?, adjustment_value = ? WHERE rule_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, ruleName);
            ps.setNString(2, (ruleNameEn == null || ruleNameEn.isBlank()) ? ruleName : ruleNameEn);
            int idx = 3;
            if (hasCond) {
                ps.setString(idx++, conditionKey);
            }
            ps.setString(idx++, adjustmentType);
            ps.setBigDecimal(idx++, adjustmentValue);
            ps.setInt(idx, ruleId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int insertRule(String ruleCode, String ruleName, String ruleNameEn,
                          String ruleType, String conditionKey, String adjustmentType, BigDecimal adjustmentValue) {
        String dupSql = "SELECT 1 FROM PricingRules WHERE UPPER(rule_code) = UPPER(?)";
        String insSql = "INSERT INTO PricingRules (rule_code, rule_name, rule_name_en, rule_type, condition_key, adjustment_type, adjustment_value, is_active) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setString(1, ruleCode);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(insSql)) {
                ps.setString(1, ruleCode);
                ps.setNString(2, ruleName);
                ps.setNString(3, (ruleNameEn == null || ruleNameEn.isBlank()) ? ruleName : ruleNameEn);
                ps.setString(4, ruleType);
                ps.setString(5, conditionKey);
                ps.setString(6, adjustmentType);
                ps.setBigDecimal(7, adjustmentValue);
                return ps.executeUpdate() > 0 ? 1 : -1;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public boolean deleteRule(int ruleId) {
        String sql = "DELETE FROM PricingRules WHERE rule_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, ruleId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean toggleRule(int ruleId) {
        String sql = "UPDATE PricingRules SET is_active = CASE WHEN is_active = 1 THEN 0 ELSE 1 END WHERE rule_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, ruleId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
