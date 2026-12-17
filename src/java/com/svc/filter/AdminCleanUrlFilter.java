package com.svc.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletRequestWrapper;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URI;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.Collections;
import java.util.Enumeration;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/**
 * Keeps /admin/* and /staff/* browser URLs clean (zero exposed query parameters)
 * by routing navigation through POST and storing view/flash parameters in session.
 */
@WebFilter(filterName = "AdminCleanUrlFilter", urlPatterns = {"/admin/*", "/staff/*"})
public class AdminCleanUrlFilter implements Filter {

    private static final String VIEW_PREFIX = "SVC_CLEAN_VIEW:";
    private static final String FLASH_PREFIX = "SVC_CLEAN_FLASH:";
    private static final String PENDING_PREFIX = "SVC_CLEAN_PENDING:";
    private static final Set<String> FLASH_KEYS = Set.of("msg", "del", "cls", "mov", "delB", "delC");
    private static final Set<String> KEEP_VIEW_ON_REFRESH = Set.of(
            "/admin/room-seats",
            "/admin/movie-form",
            "/admin/user-edit",
            "/staff/receipt"
    );

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            chain.doFilter(req, res);
            return;
        }

        String servletPath = request.getServletPath();
        if ("/admin/actors".equals(servletPath)
                || "XMLHttpRequest".equalsIgnoreCase(request.getHeader("X-Requested-With"))) {
            chain.doFilter(req, res);
            return;
        }

        String method = request.getMethod();
        if ("POST".equalsIgnoreCase(method)) {
            if ("1".equals(request.getParameter("_nav"))) {
                request.setCharacterEncoding("UTF-8");
                Map<String, String[]> viewParams = new LinkedHashMap<>();
                Map<String, String[]> flashParams = new LinkedHashMap<>();
                for (Map.Entry<String, String[]> entry : request.getParameterMap().entrySet()) {
                    String key = entry.getKey();
                    if ("_nav".equals(key)) continue;
                    if (FLASH_KEYS.contains(key)) {
                        flashParams.put(key, entry.getValue());
                    } else {
                        viewParams.put(key, entry.getValue());
                    }
                }
                session.setAttribute(VIEW_PREFIX + servletPath, viewParams);
                if (!flashParams.isEmpty()) {
                    session.setAttribute(FLASH_PREFIX + servletPath, flashParams);
                } else {
                    session.removeAttribute(FLASH_PREFIX + servletPath);
                }
                session.setAttribute(PENDING_PREFIX + servletPath, Boolean.TRUE);
                response.sendRedirect(request.getContextPath() + servletPath);
                return;
            }
            chain.doFilter(req, res);
            return;
        }

        if ("GET".equalsIgnoreCase(method)) {
            String query = request.getQueryString();
            if (query != null && !query.isEmpty()) {
                Map<String, String[]> parsed = parseQuery(query);
                Map<String, String[]> viewParams = new LinkedHashMap<>();
                Map<String, String[]> flashParams = new LinkedHashMap<>();
                for (Map.Entry<String, String[]> entry : parsed.entrySet()) {
                    if (FLASH_KEYS.contains(entry.getKey())) {
                        flashParams.put(entry.getKey(), entry.getValue());
                    } else {
                        viewParams.put(entry.getKey(), entry.getValue());
                    }
                }
                if (!viewParams.isEmpty()) {
                    session.setAttribute(VIEW_PREFIX + servletPath, viewParams);
                }
                if (!flashParams.isEmpty()) {
                    session.setAttribute(FLASH_PREFIX + servletPath, flashParams);
                }
                session.setAttribute(PENDING_PREFIX + servletPath, Boolean.TRUE);
                response.sendRedirect(request.getContextPath() + servletPath);
                return;
            }

            Boolean pending = (Boolean) session.getAttribute(PENDING_PREFIX + servletPath);
            session.removeAttribute(PENDING_PREFIX + servletPath);

            if (pending == null) {
                if (!KEEP_VIEW_ON_REFRESH.contains(servletPath)) {
                    session.removeAttribute(VIEW_PREFIX + servletPath);
                    session.removeAttribute(FLASH_PREFIX + servletPath);
                } else {
                    String referer = request.getHeader("Referer");
                    if (referer != null && !referer.isBlank()) {
                        try {
                            String refPath = URI.create(referer).getPath();
                            String fullSelfPath = request.getContextPath() + servletPath;
                            if (refPath != null && !refPath.equals(fullSelfPath)) {
                                session.removeAttribute(VIEW_PREFIX + servletPath);
                                session.removeAttribute(FLASH_PREFIX + servletPath);
                            }
                        } catch (IllegalArgumentException ignored) {
                        }
                    }
                }
            }

            @SuppressWarnings("unchecked")
            Map<String, String[]> viewParams = (Map<String, String[]>) session.getAttribute(VIEW_PREFIX + servletPath);
            @SuppressWarnings("unchecked")
            Map<String, String[]> flashParams = (Map<String, String[]>) session.getAttribute(FLASH_PREFIX + servletPath);
            session.removeAttribute(FLASH_PREFIX + servletPath);

            if ((viewParams == null || viewParams.isEmpty()) && (flashParams == null || flashParams.isEmpty())) {
                chain.doFilter(req, res);
                return;
            }

            Map<String, String[]> merged = new LinkedHashMap<>();
            if (viewParams != null) merged.putAll(viewParams);
            if (flashParams != null) merged.putAll(flashParams);
            chain.doFilter(new CleanParamRequestWrapper(request, merged), res);
            return;
        }

        chain.doFilter(req, res);
    }

    private static Map<String, String[]> parseQuery(String query) {
        Map<String, String[]> map = new LinkedHashMap<>();
        for (String pair : query.split("&")) {
            if (pair.isEmpty()) continue;
            int idx = pair.indexOf('=');
            String key = idx >= 0 ? urlDecode(pair.substring(0, idx)) : urlDecode(pair);
            String val = idx >= 0 ? urlDecode(pair.substring(idx + 1)) : "";
            if (key.isEmpty()) continue;
            String[] existing = map.get(key);
            if (existing == null) {
                map.put(key, new String[]{val});
            } else {
                String[] next = new String[existing.length + 1];
                System.arraycopy(existing, 0, next, 0, existing.length);
                next[existing.length] = val;
                map.put(key, next);
            }
        }
        return map;
    }

    private static String urlDecode(String raw) {
        try {
            return URLDecoder.decode(raw, StandardCharsets.UTF_8);
        } catch (IllegalArgumentException e) {
            return raw;
        }
    }

    private static final class CleanParamRequestWrapper extends HttpServletRequestWrapper {

        private final Map<String, String[]> params;

        CleanParamRequestWrapper(HttpServletRequest request, Map<String, String[]> params) {
            super(request);
            this.params = Collections.unmodifiableMap(params);
        }

        @Override
        public String getParameter(String name) {
            String[] values = params.get(name);
            return (values != null && values.length > 0) ? values[0] : super.getParameter(name);
        }

        @Override
        public Map<String, String[]> getParameterMap() {
            return params;
        }

        @Override
        public Enumeration<String> getParameterNames() {
            return Collections.enumeration(params.keySet());
        }

        @Override
        public String[] getParameterValues(String name) {
            String[] values = params.get(name);
            return values != null ? values : super.getParameterValues(name);
        }
    }
}
