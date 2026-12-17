package com.svc.service;

import com.svc.dao.PricingRuleDAO;
import com.svc.model.PricingRule;
import com.svc.model.Showtime;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class PricingService {

    public static final String AUDIENCE_STANDARD = "STANDARD";
    public static final String AUDIENCE_U22 = "U22_STUDENT";
    private static final BigDecimal MIN_TICKET_PRICE = new BigDecimal("45000");

    public static class AudienceOption {
        private final String code;
        private final String nameVi;
        private final String nameEn;
        private final BigDecimal adjustmentAmount;
        private final String adjustmentType;
        private final BigDecimal adjustmentValue;

        public AudienceOption(String code, String nameVi, String nameEn, BigDecimal adjustmentAmount,
                              String adjustmentType, BigDecimal adjustmentValue) {
            this.code = code;
            this.nameVi = nameVi;
            this.nameEn = nameEn;
            this.adjustmentAmount = adjustmentAmount;
            this.adjustmentType = adjustmentType;
            this.adjustmentValue = adjustmentValue;
        }

        public String getCode() {
            return code;
        }

        public String getNameVi() {
            return nameVi;
        }

        public String getNameEn() {
            return nameEn;
        }

        public BigDecimal getAdjustmentAmount() {
            return adjustmentAmount;
        }

        public String getAdjustmentType() {
            return adjustmentType;
        }

        public BigDecimal getAdjustmentValue() {
            return adjustmentValue;
        }
    }

    public static class PricingBreakdown {
        private final List<PricingRule> appliedRules;
        private final List<AudienceOption> audienceOptions;
        private final BigDecimal perTicketAdjustment;
        private final BigDecimal u22DiscountAmount;
        private final String audienceType;

        public PricingBreakdown(List<PricingRule> appliedRules, List<AudienceOption> audienceOptions,
                                BigDecimal perTicketAdjustment, BigDecimal u22DiscountAmount, String audienceType) {
            this.appliedRules = appliedRules;
            this.audienceOptions = audienceOptions != null ? audienceOptions : Collections.emptyList();
            this.perTicketAdjustment = perTicketAdjustment;
            this.u22DiscountAmount = u22DiscountAmount;
            this.audienceType = audienceType;
        }

        public List<PricingRule> getAppliedRules() {
            return appliedRules;
        }

        public List<AudienceOption> getAudienceOptions() {
            return audienceOptions;
        }

        public BigDecimal getPerTicketAdjustment() {
            return perTicketAdjustment;
        }

        public BigDecimal getU22DiscountAmount() {
            return u22DiscountAmount;
        }

        public String getAudienceType() {
            return audienceType;
        }

        public BigDecimal computeSeatPrice(BigDecimal basePrice, BigDecimal seatModifier) {
            BigDecimal base = basePrice != null ? basePrice : BigDecimal.ZERO;
            BigDecimal mod = seatModifier != null ? seatModifier : BigDecimal.ZERO;
            BigDecimal total = base.add(mod).add(perTicketAdjustment);
            return total.compareTo(MIN_TICKET_PRICE) < 0 ? MIN_TICKET_PRICE : total;
        }
    }

    private final PricingRuleDAO ruleDAO = new PricingRuleDAO();

    public PricingBreakdown evaluate(Showtime showtime, String rawAudienceType) {
        if (showtime == null) {
            return new PricingBreakdown(Collections.emptyList(), Collections.emptyList(),
                    BigDecimal.ZERO, BigDecimal.ZERO, AUDIENCE_STANDARD);
        }

        String requestedAudience = rawAudienceType != null ? rawAudienceType.trim() : "";
        String resolvedAudience = AUDIENCE_STANDARD;
        List<PricingRule> activeRules = ruleDAO.getActiveRules();
        List<PricingRule> applied = new ArrayList<>();
        List<AudienceOption> audienceOptions = new ArrayList<>();
        BigDecimal totalAdj = BigDecimal.ZERO;
        BigDecimal u22Discount = BigDecimal.ZERO;
        BigDecimal base = showtime.getBasePrice() != null ? showtime.getBasePrice() : BigDecimal.ZERO;

        LocalTime start = showtime.getStartTime() != null ? showtime.getStartTime().toLocalTime() : null;
        LocalDate date = showtime.getShowDate() != null ? showtime.getShowDate().toLocalDate() : null;

        for (PricingRule rule : activeRules) {
            BigDecimal delta = computeRuleDelta(rule, base);
            String ruleType = rule.getRuleType() != null ? rule.getRuleType().trim() : "";
            String condKey = rule.getConditionKey() != null ? rule.getConditionKey().trim() : "";

            if ("AUDIENCE".equalsIgnoreCase(ruleType)) {
                if (AUDIENCE_U22.equalsIgnoreCase(condKey)) {
                    u22Discount = delta;
                }
                audienceOptions.add(new AudienceOption(
                        condKey.toUpperCase(),
                        rule.getRuleName(),
                        rule.getRuleNameEn(),
                        delta,
                        rule.getAdjustmentType(),
                        rule.getAdjustmentValue()
                ));
                if (!requestedAudience.isEmpty() && condKey.equalsIgnoreCase(requestedAudience)) {
                    resolvedAudience = condKey.toUpperCase();
                    applied.add(rule);
                    totalAdj = totalAdj.add(delta);
                }
                continue;
            }

            if ("TIME_SLOT".equalsIgnoreCase(ruleType) && matchesTimeSlot(condKey, start, date)) {
                applied.add(rule);
                totalAdj = totalAdj.add(delta);
            } else if ("DAY_TYPE".equalsIgnoreCase(ruleType) && matchesDayType(condKey, date)) {
                applied.add(rule);
                totalAdj = totalAdj.add(delta);
            }
        }

        return new PricingBreakdown(applied, audienceOptions, totalAdj, u22Discount, resolvedAudience);
    }

    private static boolean matchesTimeSlot(String condKey, LocalTime start, LocalDate date) {
        if (start == null || condKey == null || condKey.isBlank()) {
            return false;
        }
        String key = condKey.trim();
        if ("EARLY_BIRD".equalsIgnoreCase(key)) {
            return start.isBefore(LocalTime.of(10, 0));
        }
        if ("LATE_NIGHT".equalsIgnoreCase(key)) {
            return !start.isBefore(LocalTime.of(22, 0));
        }
        if (key.toUpperCase().startsWith("TIME:")) {
            try {
                String body = key.substring(5).trim();
                String timeRange = body;
                int atIdx = body.indexOf('@');
                if (atIdx >= 0) {
                    timeRange = body.substring(0, atIdx).trim();
                    String dateStr = body.substring(atIdx + 1).trim();
                    if (!dateStr.isEmpty()) {
                        if (date == null || !date.equals(LocalDate.parse(dateStr))) {
                            return false;
                        }
                    }
                }
                String[] parts = timeRange.split("-");
                if (parts.length != 2) {
                    return false;
                }
                LocalTime from = LocalTime.parse(parts[0].trim());
                LocalTime to = LocalTime.parse(parts[1].trim());
                if (!from.isAfter(to)) {
                    return !start.isBefore(from) && !start.isAfter(to);
                }
                return !start.isBefore(from) || !start.isAfter(to);
            } catch (Exception e) {
                return false;
            }
        }
        return false;
    }

    private static boolean matchesDayType(String condKey, LocalDate date) {
        if (date == null || condKey == null || condKey.isBlank()) {
            return false;
        }
        String key = condKey.trim();
        DayOfWeek dow = date.getDayOfWeek();
        boolean isWeekend = (dow == DayOfWeek.FRIDAY || dow == DayOfWeek.SATURDAY || dow == DayOfWeek.SUNDAY);
        if ("WEEKEND".equalsIgnoreCase(key)) {
            return isWeekend;
        }
        if ("WEEKDAY".equalsIgnoreCase(key)) {
            return !isWeekend;
        }
        if (key.toUpperCase().startsWith("RANGE:")) {
            try {
                String body = key.substring(6).trim();
                String[] parts = body.split("\\.\\.");
                if (parts.length != 2) {
                    return false;
                }
                LocalDate from = LocalDate.parse(parts[0].trim());
                LocalDate to = LocalDate.parse(parts[1].trim());
                return !date.isBefore(from) && !date.isAfter(to);
            } catch (Exception e) {
                return false;
            }
        }
        return false;
    }

    private static BigDecimal computeRuleDelta(PricingRule rule, BigDecimal basePrice) {
        BigDecimal val = rule.getAdjustmentValue();
        if ("PERCENT".equalsIgnoreCase(rule.getAdjustmentType())) {
            return basePrice.multiply(val)
                    .divide(new BigDecimal("100"), 0, RoundingMode.HALF_UP);
        }
        return val;
    }
}
