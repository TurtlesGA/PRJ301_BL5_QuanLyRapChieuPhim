package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.PricingRule;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PricingRuleDAO {

    private final DBContext dbContext = new DBContext();

    public List<PricingRule> getActiveRules() {
        String sql = "SELECT rule_id, rule_code, rule_name, rule_name_en, rule_type, "
                + "condition_key, adjustment_type, adjustment_value, is_active "
                + "FROM PricingRules WHERE is_active = 1 ORDER BY rule_id ASC";
        List<PricingRule> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                PricingRule r = new PricingRule();
                r.setRuleId(rs.getInt("rule_id"));
                r.setRuleCode(rs.getString("rule_code"));
                r.setRuleName(rs.getNString("rule_name"));
                r.setRuleNameEn(rs.getNString("rule_name_en"));
                r.setRuleType(rs.getString("rule_type"));
                r.setConditionKey(rs.getString("condition_key"));
                r.setAdjustmentType(rs.getString("adjustment_type"));
                r.setAdjustmentValue(rs.getBigDecimal("adjustment_value"));
                r.setActive(rs.getBoolean("is_active"));
                list.add(r);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
