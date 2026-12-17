package com.svc.controller;

import com.svc.dao.AdminSettingDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import com.svc.dao.FaqDAO;
import com.svc.dao.InfoPageDAO;
import com.svc.service.SiteSettingsService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

@WebServlet(name = "AdminSettingController", urlPatterns = {"/admin/settings"})
public class AdminSettingController extends HttpServlet {

    private static final Set<String> VALID_PRESETS = Set.of("DEFAULT", "CHRISTMAS", "VALENTINE", "TET", "HALLOWEEN", "CUSTOM");
    private static final Set<String> VALID_EFFECTS = Set.of("NONE", "SNOW", "HEARTS", "PETALS", "STARS", "AUTUMN");
    private static final Set<String> VALID_INFO_KEYS = Set.of(
            "about", "careers", "ads", "partners", "terms",
            "transaction-terms", "payment-policy", "privacy-policy", "theater-rules");
    private static final Pattern HTTP_URL_PATTERN = Pattern.compile("^https?://.+", Pattern.CASE_INSENSITIVE);
    private static final Pattern YOUTUBE_HOST_PATTERN = Pattern.compile(
            "^https?://(www\\.|m\\.)?(youtube\\.com|youtu\\.be)(/.*)?$", Pattern.CASE_INSENSITIVE);

    private final AdminSettingDAO dao = new AdminSettingDAO();
    private final FaqDAO faqDAO = new FaqDAO();
    private final InfoPageDAO infoPageDAO = new InfoPageDAO();

    private static final Map<String, String> MESSAGES_VI = Map.ofEntries(
            Map.entry("ok_save", "Đã lưu cài đặt hệ thống và giao diện."),
            Map.entry("ok_faq_add", "Đã thêm câu hỏi FAQ mới."),
            Map.entry("ok_faq_edit", "Đã cập nhật câu hỏi FAQ."),
            Map.entry("ok_faq_toggle", "Đã bật/tắt hiển thị câu hỏi FAQ."),
            Map.entry("ok_faq_del", "Đã xóa câu hỏi FAQ."),
            Map.entry("ok_page_save", "Đã lưu nội dung trang thông tin."),
            Map.entry("ok_page_reset", "Đã khôi phục trang thông tin về nội dung mặc định."),
            Map.entry("err_invalid", "Dữ liệu không hợp lệ. Vui lòng kiểm tra lại định dạng trường bạn vừa sửa."),
            Map.entry("err_url", "URL ảnh nền/favicon phải bắt đầu bằng http(s):// và không dùng link YouTube."),
            Map.entry("err_fail", "Lưu thất bại, vui lòng thử lại.")
    );

    private static final Map<String, String> MESSAGES_EN = Map.ofEntries(
            Map.entry("ok_save", "System settings and theme saved."),
            Map.entry("ok_faq_add", "FAQ item added."),
            Map.entry("ok_faq_edit", "FAQ item updated."),
            Map.entry("ok_faq_toggle", "FAQ visibility toggled."),
            Map.entry("ok_faq_del", "FAQ item deleted."),
            Map.entry("ok_page_save", "Info page content saved."),
            Map.entry("ok_page_reset", "Info page restored to default content."),
            Map.entry("err_invalid", "Invalid input. Please check the field format you edited."),
            Map.entry("err_url", "Image URL must start with http(s):// and cannot be a YouTube link."),
            Map.entry("err_fail", "Save failed, please try again.")
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String tab = normalizeTab(request.getParameter("tab"));
        Map<String, String> settings = SiteSettingsService.getInstance().getSettings();
        List<Map<String, Object>> faqList = faqDAO.getAllFaqs();
        List<Map<String, Object>> infoPages = infoPageDAO.getAllPages();

        request.setAttribute("activeAdminPage", "settings");
        request.setAttribute("tab", tab);
        request.setAttribute("faqList", faqList);
        request.setAttribute("faqCount", faqList.size());
        request.setAttribute("infoPages", infoPages);
        request.setAttribute("infoPageCount", infoPages.size());
        request.setAttribute("siteTitle", nullToEmpty(settings.get("site_title")));
        request.setAttribute("brandName", nullToEmpty(settings.get("brand_name")));
        request.setAttribute("faviconUrl", nullToEmpty(settings.get("favicon_url")));
        request.setAttribute("contactHotline", nullToEmpty(settings.get("contact_hotline")));
        request.setAttribute("contactEmail", nullToEmpty(settings.get("contact_email")));
        request.setAttribute("contactAddress", nullToEmpty(settings.get("contact_address")));
        request.setAttribute("themePreset", nullToEmpty(settings.get("theme_preset")));
        request.setAttribute("themeEffect", nullToEmpty(settings.get("theme_effect")));
        request.setAttribute("themeBgUrl", nullToEmpty(settings.get("theme_bg_url")));
        request.setAttribute("themeBgOpacity", nullToEmpty(settings.get("theme_bg_opacity")));

        String code = trimOrEmpty(request.getParameter("msg"));
        request.setAttribute("messageVi", code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/settings.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = trimOrEmpty(request.getParameter("action"));
        String tab = normalizeTab(request.getParameter("tab"));

        if ("addFaq".equals(action) || "editFaq".equals(action) || "toggleFaq".equals(action) || "deleteFaq".equals(action)) {
            String faqCode = handleFaqAction(request, action);
            response.sendRedirect(request.getContextPath() + "/admin/settings?tab=faq&msg=" + faqCode);
            return;
        }
        if ("saveInfoPage".equals(action) || "resetInfoPage".equals(action)) {
            String pageCode = handleInfoPageAction(request, action);
            response.sendRedirect(request.getContextPath() + "/admin/settings?tab=pages&msg=" + pageCode);
            return;
        }

        String siteTitle = trimOrEmpty(request.getParameter("siteTitle"));
        String brandName = trimOrEmpty(request.getParameter("brandName"));
        String faviconUrl = trimOrEmpty(request.getParameter("faviconUrl"));
        String hotline = trimOrEmpty(request.getParameter("contactHotline"));
        String email = trimOrEmpty(request.getParameter("contactEmail"));
        String address = trimOrEmpty(request.getParameter("contactAddress"));

        String themePreset = trimOrEmpty(request.getParameter("themePreset")).toUpperCase();
        String themeEffect = trimOrEmpty(request.getParameter("themeEffect")).toUpperCase();
        String themeBgUrl = trimOrEmpty(request.getParameter("themeBgUrl"));
        String themeBgOpacityRaw = trimOrEmpty(request.getParameter("themeBgOpacity"));

        if ((!siteTitle.isEmpty() && siteTitle.length() > 200)
                || (!brandName.isEmpty() && brandName.length() > 60)
                || (!hotline.isEmpty() && !hotline.matches("^[0-9+ .-]{6,20}$"))
                || (!email.isEmpty() && (!email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$") || email.length() > 100))
                || (!address.isEmpty() && address.length() > 255)) {
            response.sendRedirect(request.getContextPath() + "/admin/settings?msg=err_invalid");
            return;
        }

        if (!faviconUrl.isEmpty() && (!HTTP_URL_PATTERN.matcher(faviconUrl).matches()
                || YOUTUBE_HOST_PATTERN.matcher(faviconUrl).matches()
                || faviconUrl.length() > 500)) {
            response.sendRedirect(request.getContextPath() + "/admin/settings?msg=err_url");
            return;
        }

        if (!themePreset.isEmpty() && !VALID_PRESETS.contains(themePreset)) {
            response.sendRedirect(request.getContextPath() + "/admin/settings?msg=err_invalid");
            return;
        }
        if (!themeEffect.isEmpty() && !VALID_EFFECTS.contains(themeEffect)) {
            response.sendRedirect(request.getContextPath() + "/admin/settings?msg=err_invalid");
            return;
        }
        if (!themeBgUrl.isEmpty() && (!HTTP_URL_PATTERN.matcher(themeBgUrl).matches()
                || YOUTUBE_HOST_PATTERN.matcher(themeBgUrl).matches()
                || themeBgUrl.length() > 500)) {
            response.sendRedirect(request.getContextPath() + "/admin/settings?msg=err_url");
            return;
        }

        boolean ok = true;
        if (!siteTitle.isEmpty()) ok &= dao.upsert("site_title", siteTitle);
        if (!brandName.isEmpty()) ok &= dao.upsert("brand_name", brandName);
        if (request.getParameter("faviconUrl") != null) {
            ok &= dao.upsert("favicon_url", faviconUrl);
        }
        if (!hotline.isEmpty()) ok &= dao.upsert("contact_hotline", hotline);
        if (!email.isEmpty()) ok &= dao.upsert("contact_email", email);
        if (!address.isEmpty()) ok &= dao.upsert("contact_address", address);

        if (!themePreset.isEmpty()) ok &= dao.upsert("theme_preset", themePreset);
        if (!themeEffect.isEmpty()) ok &= dao.upsert("theme_effect", themeEffect);
        if (request.getParameter("themeBgUrl") != null) {
            ok &= dao.upsert("theme_bg_url", themeBgUrl);
        }
        if (!themeBgOpacityRaw.isEmpty()) {
            try {
                double op = Math.max(0.35, Math.min(0.90, Double.parseDouble(themeBgOpacityRaw)));
                ok &= dao.upsert("theme_bg_opacity", String.format(java.util.Locale.US, "%.2f", op));
            } catch (NumberFormatException ignored) {
            }
        }

        if (ok) {
            SiteSettingsService.getInstance().invalidate();
            response.sendRedirect(request.getContextPath() + "/admin/settings?tab=" + tab + "&msg=ok_save");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/settings?tab=" + tab + "&msg=err_fail");
        }
    }

    private String handleFaqAction(HttpServletRequest request, String action) {
        try {
            if ("toggleFaq".equals(action)) {
                int id = Integer.parseInt(trimOrEmpty(request.getParameter("faqId")));
                return faqDAO.toggleFaq(id) ? "ok_faq_toggle" : "err_fail";
            }
            if ("deleteFaq".equals(action)) {
                int id = Integer.parseInt(trimOrEmpty(request.getParameter("faqId")));
                return faqDAO.deleteFaq(id) ? "ok_faq_del" : "err_fail";
            }
            String catVi = trimOrEmpty(request.getParameter("categoryVi"));
            String catEn = trimOrEmpty(request.getParameter("categoryEn"));
            String qVi = trimOrEmpty(request.getParameter("questionVi"));
            String qEn = trimOrEmpty(request.getParameter("questionEn"));
            String aVi = trimOrEmpty(request.getParameter("answerVi"));
            String aEn = trimOrEmpty(request.getParameter("answerEn"));
            int sortOrder = 1;
            try {
                sortOrder = Math.max(1, Integer.parseInt(trimOrEmpty(request.getParameter("sortOrder"))));
            } catch (NumberFormatException ignored) {
            }
            if (catVi.isEmpty() || qVi.isEmpty() || aVi.isEmpty()) {
                return "err_invalid";
            }
            if ("addFaq".equals(action)) {
                return faqDAO.insertFaq(catVi, catEn, qVi, qEn, aVi, aEn, sortOrder) ? "ok_faq_add" : "err_fail";
            }
            int id = Integer.parseInt(trimOrEmpty(request.getParameter("faqId")));
            return faqDAO.updateFaq(id, catVi, catEn, qVi, qEn, aVi, aEn, sortOrder) ? "ok_faq_edit" : "err_fail";
        } catch (RuntimeException e) {
            return "err_invalid";
        }
    }

    private String handleInfoPageAction(HttpServletRequest request, String action) {
        String pageKey = trimOrEmpty(request.getParameter("pageKey"));
        if (!VALID_INFO_KEYS.contains(pageKey)) {
            return "err_invalid";
        }
        if ("resetInfoPage".equals(action)) {
            return infoPageDAO.resetToDefault(pageKey) ? "ok_page_reset" : "err_fail";
        }
        String titleVi = trimOrEmpty(request.getParameter("titleVi"));
        String titleEn = trimOrEmpty(request.getParameter("titleEn"));
        String contentVi = trimOrEmpty(request.getParameter("contentVi"));
        String contentEn = trimOrEmpty(request.getParameter("contentEn"));
        String heroImageUrl = trimOrEmpty(request.getParameter("heroImageUrl"));
        if (titleVi.isEmpty() || titleVi.length() > 255
                || titleEn.isEmpty() || titleEn.length() > 255
                || contentVi.isEmpty() || contentEn.isEmpty()) {
            return "err_invalid";
        }
        if (!heroImageUrl.isEmpty() && (!HTTP_URL_PATTERN.matcher(heroImageUrl).matches()
                || YOUTUBE_HOST_PATTERN.matcher(heroImageUrl).matches()
                || heroImageUrl.length() > 500)) {
            return "err_url";
        }
        return infoPageDAO.saveCustomPage(pageKey, titleVi, titleEn, contentVi, contentEn, heroImageUrl)
                ? "ok_page_save" : "err_fail";
    }

    private static String normalizeTab(String raw) {
        String t = trimOrEmpty(raw).toLowerCase();
        return ("theme".equals(t) || "faq".equals(t) || "pages".equals(t)) ? t : "general";
    }

    private static String nullToEmpty(String value) {
        return value == null ? "" : value;
    }
}
