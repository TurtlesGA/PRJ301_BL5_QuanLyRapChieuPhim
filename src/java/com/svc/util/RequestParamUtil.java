package com.svc.util;

import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;

public final class RequestParamUtil {

    public static final DateTimeFormatter DMY_FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter FLEX_DMY_FMT = DateTimeFormatter.ofPattern("d/M/uuuu");

    private RequestParamUtil() {
    }

    public static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    }

    public static int parsePositiveInt(String raw) {
        if (raw == null || raw.isBlank()) {
            return 0;
        }
        try {
            int parsed = Integer.parseInt(raw.trim());
            return parsed > 0 ? parsed : 0;
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    public static Date parseDateOrToday(String rawParam) {
        if (rawParam != null && !rawParam.isBlank()) {
            String raw = rawParam.trim();
            try {
                if (raw.matches("^\\d{4}-\\d{2}-\\d{2}$")) {
                    return Date.valueOf(raw);
                }
                return Date.valueOf(LocalDate.parse(raw, FLEX_DMY_FMT));
            } catch (IllegalArgumentException | DateTimeParseException ignored) {
            }
        }
        return new Date(System.currentTimeMillis());
    }
}
