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
    private static final BigDecimal MIN_TICKET_PRICE = new BigDecimal("30000");

    public static class PricingBreakdown {
        private final List<PricingRule> appliedRules;
        private final BigDecimal perTicketAdjustment;
        private final BigDecimal u22DiscountAmount;
        private final String audienceType;

        public PricingBreakdown(List<PricingRule> appliedRules, BigDecimal perTicketAdjustment,
                                BigDecimal u22DiscountAmount, String audienceType) {
            this.appliedRules = appliedRules;
            this.perTicketAdjustment = perTicketAdjustment;
            this.u22DiscountAmount = u22DiscountAmount;
            this.audienceType = audienceType;
        }

        public List<PricingRule> getAppliedRules() {
            return appliedRules;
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
            return new PricingBreakdown(Collections.emptyList(), BigDecimal.ZERO, BigDecimal.ZERO, AUDIENCE_STANDARD);
        }

        String audienceType = AUDIENCE_U22.equalsIgnoreCase(rawAudienceType) ? AUDIENCE_U22 : AUDIENCE_STANDARD;
        List<PricingRule> activeRules = ruleDAO.getActiveRules();
        List<PricingRule> applied = new ArrayList<>();
        BigDecimal totalAdj = BigDecimal.ZERO;
        BigDecimal u22Discount = BigDecimal.ZERO;
        BigDecimal base = showtime.getBasePrice() != null ? showtime.getBasePrice() : BigDecimal.ZERO;

        LocalTime start = showtime.getStartTime() != null ? showtime.getStartTime().toLocalTime() : null;
        LocalDate date = showtime.getShowDate() != null ? showtime.getShowDate().toLocalDate() : null;

        String timeKey = null;
        if (start != null) {
            if (start.isBefore(LocalTime.of(10, 0))) {
                timeKey = "EARLY_BIRD";
            } else if (!start.isBefore(LocalTime.of(22, 0))) {
                timeKey = "LATE_NIGHT";
            }
        }

        String dayKey = null;
        if (date != null) {
            DayOfWeek dow = date.getDayOfWeek();
            if (dow == DayOfWeek.FRIDAY || dow == DayOfWeek.SATURDAY || dow == DayOfWeek.SUNDAY) {
                dayKey = "WEEKEND";
            } else {
                dayKey = "WEEKDAY";
            }
        }

        for (PricingRule rule : activeRules) {
            BigDecimal delta = computeRuleDelta(rule, base);
            if ("AUDIENCE".equalsIgnoreCase(rule.getRuleType())
                    && AUDIENCE_U22.equalsIgnoreCase(rule.getConditionKey())) {
                u22Discount = delta;
                if (AUDIENCE_U22.equals(audienceType)) {
                    applied.add(rule);
                    totalAdj = totalAdj.add(delta);
                }
                continue;
            }
            if ("TIME_SLOT".equalsIgnoreCase(rule.getRuleType())
                    && timeKey != null && timeKey.equalsIgnoreCase(rule.getConditionKey())) {
                applied.add(rule);
                totalAdj = totalAdj.add(delta);
            } else if ("DAY_TYPE".equalsIgnoreCase(rule.getRuleType())
                    && dayKey != null && dayKey.equalsIgnoreCase(rule.getConditionKey())) {
                applied.add(rule);
                totalAdj = totalAdj.add(delta);
            }
        }

        return new PricingBreakdown(applied, totalAdj, u22Discount, audienceType);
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
