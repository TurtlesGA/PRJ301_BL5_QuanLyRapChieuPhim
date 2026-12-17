package com.svc.controller;

import com.svc.dao.CinemaDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.regex.Pattern;

@WebServlet(name = "AdminCinemaController", urlPatterns = {"/admin/cinemas"})
public class AdminCinemaController extends HttpServlet {

    private static final Pattern HTTP_URL_PATTERN = Pattern.compile("^https?://.+", Pattern.CASE_INSENSITIVE);
    private static final Pattern YOUTUBE_HOST_PATTERN = Pattern.compile(
            "^https?://(www\\.|m\\.)?(youtube\\.com|youtu\\.be)(/.*)?$", Pattern.CASE_INSENSITIVE);

    private final CinemaDAO dao = new CinemaDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_add", "Đã thêm cụm rạp mới.",
            "ok_edit", "Đã cập nhật thông tin cụm rạp.",
            "ok_toggle", "Đã bật/tắt hiển thị cụm rạp.",
            "ok_delete", "Đã xóa cụm rạp.",
            "err_invalid", "Dữ liệu không hợp lệ. Vui lòng kiểm tra thành phố, tên rạp, địa chỉ và hotline.",
            "err_url", "URL ảnh rạp phải bắt đầu bằng http(s):// và không dùng link YouTube.",
            "err_fail", "Thao tác thất bại, vui lòng thử lại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_add", "Cinema complex added.",
            "ok_edit", "Cinema complex updated.",
            "ok_toggle", "Cinema visibility updated.",
            "ok_delete", "Cinema complex deleted.",
            "err_invalid", "Invalid input. Please check city, name, address, and hotline.",
            "err_url", "Cinema image URLs must start with http(s):// and cannot be YouTube links.",
            "err_fail", "Operation failed, please try again."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String cityFilter = trimOrEmpty(request.getParameter("city"));
        if (cityFilter.isEmpty()) cityFilter = "ALL";
        String sort = trimOrEmpty(request.getParameter("sort"));
        if (sort.isEmpty()) sort = "id";
        String dir = "desc".equalsIgnoreCase(trimOrEmpty(request.getParameter("dir"))) ? "desc" : "asc";
        String code = trimOrEmpty(request.getParameter("msg"));

        request.setAttribute("activeAdminPage", "cinemas");
        request.setAttribute("cinemas", dao.getAllCinemas(cityFilter, sort, dir));
        request.setAttribute("cities", dao.getDistinctCities());
        request.setAttribute("cityFilter", cityFilter);
        request.setAttribute("sort", sort);
        request.setAttribute("dir", dir);
        request.setAttribute("messageVi", code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/cinemas.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = trimOrEmpty(request.getParameter("action"));
        String cityFilter = trimOrEmpty(request.getParameter("filterCity"));
        if (cityFilter.isEmpty()) cityFilter = "ALL";
        String sortParam = trimOrEmpty(request.getParameter("sort"));
        String dirParam = trimOrEmpty(request.getParameter("dir"));

        String code;
        try {
            switch (action) {
                case "add" -> code = saveCinema(request, false);
                case "edit" -> code = saveCinema(request, true);
                case "toggle" -> code = dao.toggleCinema(Integer.parseInt(trimOrEmpty(request.getParameter("cinemaId"))))
                        ? "ok_toggle" : "err_fail";
                case "delete" -> code = dao.deleteCinema(Integer.parseInt(trimOrEmpty(request.getParameter("cinemaId"))))
                        ? "ok_delete" : "err_fail";
                default -> code = "err_invalid";
            }
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }

        String suffix = "&city=" + URLEncoder.encode(cityFilter, StandardCharsets.UTF_8)
                + (sortParam.isEmpty() ? "" : "&sort=" + URLEncoder.encode(sortParam, StandardCharsets.UTF_8))
                + (dirParam.isEmpty() ? "" : "&dir=" + URLEncoder.encode(dirParam, StandardCharsets.UTF_8));
        response.sendRedirect(request.getContextPath() + "/admin/cinemas?msg=" + code + suffix);
    }

    private String saveCinema(HttpServletRequest request, boolean isEdit) {
        String cityVi = trimOrEmpty(request.getParameter("cityVi"));
        String cityEn = trimOrEmpty(request.getParameter("cityEn"));
        String nameVi = trimOrEmpty(request.getParameter("nameVi"));
        String nameEn = trimOrEmpty(request.getParameter("nameEn"));
        String addressVi = trimOrEmpty(request.getParameter("addressVi"));
        String addressEn = trimOrEmpty(request.getParameter("addressEn"));
        String fax = trimOrEmpty(request.getParameter("fax"));
        String hotline = trimOrEmpty(request.getParameter("hotline"));
        String mapQuery = trimOrEmpty(request.getParameter("mapQuery"));
        String imageUrls = normalizeImageLines(request.getParameter("imageUrls"));

        if (cityVi.isEmpty() || cityVi.length() > 100
                || nameVi.isEmpty() || nameVi.length() > 150
                || addressVi.isEmpty() || addressVi.length() > 300
                || hotline.isEmpty() || hotline.length() > 50) {
            return "err_invalid";
        }
        if (cityEn.isEmpty()) cityEn = cityVi;
        if (nameEn.isEmpty()) nameEn = nameVi;
        if (addressEn.isEmpty()) addressEn = addressVi;
        if (mapQuery.isEmpty()) mapQuery = nameEn + " " + cityEn;

        double lat = parseCoord(request.getParameter("latitude"), 21.0285, -90.0, 90.0);
        double lng = parseCoord(request.getParameter("longitude"), 105.8542, -180.0, 180.0);

        if (!imageUrls.isEmpty()) {
            for (String line : imageUrls.split("\n")) {
                if (!HTTP_URL_PATTERN.matcher(line).matches()
                        || YOUTUBE_HOST_PATTERN.matcher(line).matches()
                        || line.length() > 500) {
                    return "err_url";
                }
            }
        }

        if (isEdit) {
            int cinemaId = Integer.parseInt(trimOrEmpty(request.getParameter("cinemaId")));
            return dao.updateCinema(cinemaId, cityVi, cityEn, nameVi, nameEn,
                    addressVi, addressEn, fax, hotline, lat, lng, mapQuery, imageUrls)
                    ? "ok_edit" : "err_fail";
        }
        return dao.insertCinema(cityVi, cityEn, nameVi, nameEn,
                addressVi, addressEn, fax, hotline, lat, lng, mapQuery, imageUrls)
                ? "ok_add" : "err_fail";
    }

    private static double parseCoord(String raw, double fallback, double min, double max) {
        String s = trimOrEmpty(raw);
        if (s.isEmpty()) return fallback;
        try {
            double v = Double.parseDouble(s);
            if (Double.isNaN(v) || v < min || v > max) return fallback;
            return v;
        } catch (NumberFormatException e) {
            return fallback;
        }
    }

    private static String normalizeImageLines(String raw) {
        if (raw == null) return "";
        StringBuilder sb = new StringBuilder();
        for (String line : raw.split("\\r?\\n")) {
            String trimmed = line.trim();
            if (!trimmed.isEmpty()) {
                if (sb.length() > 0) sb.append('\n');
                sb.append(trimmed);
            }
        }
        return sb.toString();
    }
}
