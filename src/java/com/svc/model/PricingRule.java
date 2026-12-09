package com.svc.model;

import java.math.BigDecimal;

public class PricingRule {

    private int ruleId;
    private String ruleCode;
    private String ruleName;
    private String ruleNameEn;
    private String ruleType;
    private String conditionKey;
    private String adjustmentType;
    private BigDecimal adjustmentValue;
    private boolean active;

    public int getRuleId() {
        return ruleId;
    }

    public void setRuleId(int ruleId) {
        this.ruleId = ruleId;
    }

    public String getRuleCode() {
        return ruleCode;
    }

    public void setRuleCode(String ruleCode) {
        this.ruleCode = ruleCode;
    }

    public String getRuleName() {
        return ruleName;
    }

    public void setRuleName(String ruleName) {
        this.ruleName = ruleName;
    }

    public String getRuleNameEn() {
        return ruleNameEn != null && !ruleNameEn.isEmpty() ? ruleNameEn : ruleName;
    }

    public void setRuleNameEn(String ruleNameEn) {
        this.ruleNameEn = ruleNameEn;
    }

    public String getRuleType() {
        return ruleType;
    }

    public void setRuleType(String ruleType) {
        this.ruleType = ruleType;
    }

    public String getConditionKey() {
        return conditionKey;
    }

    public void setConditionKey(String conditionKey) {
        this.conditionKey = conditionKey;
    }

    public String getAdjustmentType() {
        return adjustmentType;
    }

    public void setAdjustmentType(String adjustmentType) {
        this.adjustmentType = adjustmentType;
    }

    public BigDecimal getAdjustmentValue() {
        return adjustmentValue != null ? adjustmentValue : BigDecimal.ZERO;
    }

    public void setAdjustmentValue(BigDecimal adjustmentValue) {
        this.adjustmentValue = adjustmentValue;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }
}
