package com.svc.controller;

import com.svc.dao.AdminPricingDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;
import java.util.Set;

@WebServlet(name = "AdminPricingController", urlPatterns = {"/admin/pricing"})
public class AdminPricingController extends HttpServlet {

    private static final Set<String> VALID_RULE_TYPES = Set.of("TIME_SLOT", "DAY_TYPE", "AUDIENCE");
    private final AdminPricingDAO dao = new AdminPricingDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_add", "Đã thêm quy tắc giá vé động mới.",
            "ok_edit", "Đã cập nhật quy tắc giá vé động.",
            "ok_toggle", "Đã bật/tắt quy tắc giá vé động.",
            "ok_delete", "Đã xóa quy tắc giá vé động.",
            "err_dup", "Mã quy tắc này đã tồn tại.",
            "err_invalid", "Dữ liệu không hợp lệ.",
            "err_fail", "Thao tác thất bại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_add", "Dynamic pricing rule added.",
            "ok_edit", "Dynamic pricing rule updated.",
            "ok_toggle", "Dynamic pricing rule toggled.",
            "ok_delete", "Dynamic pricing rule deleted.",
            "err_dup", "Rule code already exists.",
            "err_invalid", "Invalid input.",
            "err_fail", "Operation failed."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = trimOrEmpty(request.getParameter("msg"));
        request.setAttribute("activeAdminPage", "pricing");
        request.setAttribute("rules", dao.getAllRules());
        request.setAttribute("messageVi", code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/pricing.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = trimOrEmpty(request.getParameter("action"));
        String code;

        try {
            if ("add".equals(action)) {
                String ruleCode = trimOrEmpty(request.getParameter("ruleCode")).toUpperCase();
                String ruleName = trimOrEmpty(request.getParameter("ruleName"));
                String ruleNameEn = trimOrEmpty(request.getParameter("ruleNameEn"));
                String ruleType = trimOrEmpty(request.getParameter("ruleType")).toUpperCase();
                String conditionKey = resolveConditionKey(request, ruleType);
                String adjType = trimOrEmpty(request.getParameter("adjustmentType")).toUpperCase();
                BigDecimal adjVal = new BigDecimal(trimOrEmpty(request.getParameter("adjustmentValue")));
                if (ruleCode.isEmpty() || ruleName.isEmpty() || conditionKey.isEmpty()
                        || !VALID_RULE_TYPES.contains(ruleType)
                        || (!"FIXED".equals(adjType) && !"PERCENT".equals(adjType))) {
                    code = "err_invalid";
                } else if ("PERCENT".equals(adjType) && (adjVal.doubleValue() < -100 || adjVal.doubleValue() > 200)) {
                    code = "err_invalid";
                } else {
                    int res = dao.insertRule(ruleCode, ruleName, ruleNameEn, ruleType, conditionKey, adjType, adjVal);
                    code = res == -2 ? "err_dup" : (res > 0 ? "ok_add" : "err_fail");
                }
            } else {
                int ruleId = Integer.parseInt(trimOrEmpty(request.getParameter("ruleId")));
                if ("toggle".equals(action)) {
                    code = dao.toggleRule(ruleId) ? "ok_toggle" : "err_fail";
                } else if ("delete".equals(action)) {
                    code = dao.deleteRule(ruleId) ? "ok_delete" : "err_fail";
                } else if ("edit".equals(action)) {
                    String ruleName = trimOrEmpty(request.getParameter("ruleName"));
                    String ruleNameEn = trimOrEmpty(request.getParameter("ruleNameEn"));
                    String ruleType = trimOrEmpty(request.getParameter("ruleType")).toUpperCase();
                    String conditionKey = VALID_RULE_TYPES.contains(ruleType) ? resolveConditionKey(request, ruleType) : "";
                    String adjType = trimOrEmpty(request.getParameter("adjustmentType")).toUpperCase();
                    BigDecimal adjVal = new BigDecimal(trimOrEmpty(request.getParameter("adjustmentValue")));
                    if (ruleName.isEmpty() || (!"FIXED".equals(adjType) && !"PERCENT".equals(adjType))) {
                        code = "err_invalid";
                    } else if (VALID_RULE_TYPES.contains(ruleType) && conditionKey.isEmpty()) {
                        code = "err_invalid";
                    } else if ("PERCENT".equals(adjType) && (adjVal.doubleValue() < -100 || adjVal.doubleValue() > 200)) {
                        code = "err_invalid";
                    } else {
                        code = dao.updateRule(ruleId, ruleName, ruleNameEn, conditionKey, adjType, adjVal)
                                ? "ok_edit" : "err_fail";
                    }
                } else {
                    code = "err_invalid";
                }
            }
        } catch (RuntimeException e) {
            code = "err_invalid";
        }

        response.sendRedirect(request.getContextPath() + "/admin/pricing?msg=" + code);
    }

    private static String resolveConditionKey(HttpServletRequest request, String ruleType) {
        if ("TIME_SLOT".equals(ruleType)) {
            String timeStart = trimOrEmpty(request.getParameter("timeStart"));
            String timeEnd = trimOrEmpty(request.getParameter("timeEnd"));
            String timeDate = trimOrEmpty(request.getParameter("timeDate"));
            if (!timeStart.isEmpty() && !timeEnd.isEmpty()) {
                String t1 = parse24hTime(timeStart);
                String t2 = parse24hTime(timeEnd);
                if (!timeDate.isEmpty()) {
                    LocalDate d = parseFlexibleDate(timeDate);
                    return "TIME:" + t1 + "-" + t2 + "@" + d;
                }
                return "TIME:" + t1 + "-" + t2;
            }
            return trimOrEmpty(request.getParameter("conditionKey")).toUpperCase();
        }
        if ("DAY_TYPE".equals(ruleType)) {
            String dayMode = trimOrEmpty(request.getParameter("dayMode")).toUpperCase();
            if ("RANGE".equals(dayMode)) {
                String dateStart = trimOrEmpty(request.getParameter("dateStart"));
                String dateEnd = trimOrEmpty(request.getParameter("dateEnd"));
                if (dateStart.isEmpty() || dateEnd.isEmpty()) return "";
                LocalDate d1 = parseFlexibleDate(dateStart);
                LocalDate d2 = parseFlexibleDate(dateEnd);
                if (d2.isBefore(d1)) return "";
                return "RANGE:" + d1 + ".." + d2;
            }
            if ("WEEKDAY".equals(dayMode) || "WEEKEND".equals(dayMode)) {
                return dayMode;
            }
            return trimOrEmpty(request.getParameter("conditionKey")).toUpperCase();
        }
        if ("AUDIENCE".equals(ruleType)) {
            String raw = trimOrEmpty(request.getParameter("conditionKey")).toUpperCase().replaceAll("[^A-Z0-9_]", "_");
            return raw.replaceAll("_+", "_").replaceAll("^_|_$", "");
        }
        return trimOrEmpty(request.getParameter("conditionKey")).toUpperCase();
    }

    private static String parse24hTime(String raw) {
        String s = trimOrEmpty(raw);
        if (s.matches("^[0-9]:[0-5][0-9]$")) {
            s = "0" + s;
        }
        LocalTime t = LocalTime.parse(s, DateTimeFormatter.ofPattern("HH:mm"));
        return String.format("%02d:%02d", t.getHour(), t.getMinute());
    }

    private static LocalDate parseFlexibleDate(String raw) {
        String s = trimOrEmpty(raw);
        if (s.matches("^\\d{4}-\\d{2}-\\d{2}$")) {
            return LocalDate.parse(s);
        }
        return LocalDate.parse(s, DateTimeFormatter.ofPattern("d/M/uuuu"));
    }
}
