package com.svc.filter;

import com.svc.service.SiteSettingsService;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Map;

@WebFilter(filterName = "SiteThemeFilter", urlPatterns = {"/*"})
public class SiteThemeFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        if (req instanceof HttpServletRequest) {
            HttpServletRequest request = (HttpServletRequest) req;
            String uri = request.getRequestURI();
            String ctx = request.getContextPath();
            String path = (ctx != null && !ctx.isEmpty() && uri.startsWith(ctx))
                    ? uri.substring(ctx.length())
                    : uri;
            if (!isStaticPath(path)) {
                Map<String, String> settings = SiteSettingsService.getInstance().getSettings();
                request.setAttribute("siteTitle", settings.get("site_title"));
                request.setAttribute("siteBrandName", settings.get("brand_name"));
                request.setAttribute("siteFaviconUrl", settings.get("favicon_url"));
                request.setAttribute("contactHotline", settings.get("contact_hotline"));
                request.setAttribute("contactEmail", settings.get("contact_email"));
                request.setAttribute("contactAddress", settings.get("contact_address"));
                request.setAttribute("siteThemePreset", settings.get("theme_preset"));
                request.setAttribute("siteThemeEffect", settings.get("theme_effect"));
                request.setAttribute("siteThemeBgUrl", settings.get("theme_bg_url"));
                request.setAttribute("siteThemeBgOpacity", settings.get("theme_bg_opacity"));
            }
        }
        chain.doFilter(req, res);
    }

    private static boolean isStaticPath(String path) {
        if (path == null) return false;
        if (path.startsWith("/assets/")) return true;
        String lower = path.toLowerCase();
        return lower.endsWith(".css") || lower.endsWith(".js") || lower.endsWith(".png")
                || lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".webp")
                || lower.endsWith(".svg") || lower.endsWith(".ico") || lower.endsWith(".woff2")
                || lower.endsWith(".json");
    }
}
