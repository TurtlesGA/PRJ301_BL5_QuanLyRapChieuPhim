package com.svc.service;

import com.svc.dao.AdminSettingDAO;
import java.util.HashMap;
import java.util.Map;

public class SiteSettingsService {

    private static final long TTL_MS = 30_000L;
    private static final SiteSettingsService INSTANCE = new SiteSettingsService();

    private final AdminSettingDAO dao = new AdminSettingDAO();
    private volatile Map<String, String> cache;
    private volatile long cachedAt;

    private SiteSettingsService() {
    }

    public static SiteSettingsService getInstance() {
        return INSTANCE;
    }

    public void invalidate() {
        cache = null;
        cachedAt = 0L;
    }

    public Map<String, String> getSettings() {
        long now = System.currentTimeMillis();
        Map<String, String> current = cache;
        if (current != null && (now - cachedAt) < TTL_MS) {
            return current;
        }
        synchronized (this) {
            now = System.currentTimeMillis();
            if (cache != null && (now - cachedAt) < TTL_MS) {
                return cache;
            }
            Map<String, String> raw = dao.getAllSettings();
            Map<String, String> merged = new HashMap<>();
            merged.put("site_title", orDefault(raw.get("site_title"), "Starlight View Cinema (SVC)"));
            merged.put("brand_name", orDefault(raw.get("brand_name"), "SVCinema"));
            merged.put("favicon_url", raw.get("favicon_url") != null ? raw.get("favicon_url").trim() : "");
            merged.put("contact_hotline", orDefault(raw.get("contact_hotline"), "1900 6017"));
            merged.put("contact_email", orDefault(raw.get("contact_email"), "hoidap@svc.vn"));
            merged.put("contact_address", orDefault(raw.get("contact_address"), "Số 88 Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh"));
            merged.put("theme_preset", orDefault(raw.get("theme_preset"), "DEFAULT"));
            merged.put("theme_effect", orDefault(raw.get("theme_effect"), "NONE"));
            merged.put("theme_bg_url", raw.get("theme_bg_url") != null ? raw.get("theme_bg_url").trim() : "");
            merged.put("theme_bg_opacity", orDefault(raw.get("theme_bg_opacity"), "0.72"));
            cache = merged;
            cachedAt = now;
            return merged;
        }
    }

    private static String orDefault(String val, String fallback) {
        return (val == null || val.isBlank()) ? fallback : val.trim();
    }
}
