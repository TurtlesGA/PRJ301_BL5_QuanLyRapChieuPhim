package com.svc.controller;

import com.svc.dao.CinemaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet(name = "TheaterController", urlPatterns = {"/theaters"})
public class TheaterController extends HttpServlet {

    private static final String DEFAULT_IMAGE =
            "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=1400&q=80";

    private final CinemaDAO cinemaDAO = new CinemaDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Map<String, Object>> activeCinemas = cinemaDAO.getActiveCinemas();
        request.setAttribute("theatersJson", buildJson(activeCinemas));
        request.getRequestDispatcher("/WEB-INF/views/theaters.jsp").forward(request, response);
    }

    private static String buildJson(List<Map<String, Object>> rows) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < rows.size(); i++) {
            Map<String, Object> r = rows.get(i);
            if (i > 0) sb.append(',');
            sb.append('{');
            sb.append("\"id\":").append(r.get("cinemaId")).append(',');
            sb.append("\"cityVi\":").append(jsonStr((String) r.get("cityVi"))).append(',');
            sb.append("\"cityEn\":").append(jsonStr((String) r.get("cityEn"))).append(',');
            sb.append("\"nameVi\":").append(jsonStr((String) r.get("nameVi"))).append(',');
            sb.append("\"nameEn\":").append(jsonStr((String) r.get("nameEn"))).append(',');
            sb.append("\"addressVi\":").append(jsonStr((String) r.get("addressVi"))).append(',');
            sb.append("\"addressEn\":").append(jsonStr((String) r.get("addressEn"))).append(',');
            sb.append("\"fax\":").append(jsonStr((String) r.get("fax"))).append(',');
            sb.append("\"hotline\":").append(jsonStr((String) r.get("hotline"))).append(',');
            sb.append("\"lat\":").append(r.get("latitude")).append(',');
            sb.append("\"lng\":").append(r.get("longitude")).append(',');
            sb.append("\"mapQuery\":").append(jsonStr((String) r.get("mapQuery"))).append(',');
            sb.append("\"images\":[");
            List<String> imgs = splitImages((String) r.get("imageUrls"));
            for (int j = 0; j < imgs.size(); j++) {
                if (j > 0) sb.append(',');
                sb.append(jsonStr(imgs.get(j)));
            }
            sb.append("]}");
        }
        sb.append(']');
        return sb.toString().replace("</", "<\\/");
    }

    private static List<String> splitImages(String raw) {
        List<String> imgs = new ArrayList<>();
        if (raw != null) {
            for (String line : raw.split("\\r?\\n")) {
                String trimmed = line.trim();
                if (!trimmed.isEmpty()) {
                    imgs.add(trimmed);
                }
            }
        }
        if (imgs.isEmpty()) {
            imgs.add(DEFAULT_IMAGE);
        }
        return imgs;
    }

    private static String jsonStr(String s) {
        if (s == null) return "\"\"";
        StringBuilder out = new StringBuilder("\"");
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '"' -> out.append("\\\"");
                case '\\' -> out.append("\\\\");
                case '\b' -> out.append("\\b");
                case '\f' -> out.append("\\f");
                case '\n' -> out.append("\\n");
                case '\r' -> out.append("\\r");
                case '\t' -> out.append("\\t");
                default -> {
                    if (c < 0x20) {
                        out.append(String.format("\\u%04x", (int) c));
                    } else {
                        out.append(c);
                    }
                }
            }
        }
        out.append('"');
        return out.toString();
    }
}
