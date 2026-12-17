package com.svc.controller;

import com.svc.dao.ActorDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

@WebServlet(name = "AdminActorController", urlPatterns = {"/admin/actors"})
public class AdminActorController extends HttpServlet {

    private static final Pattern HTTP_URL_PATTERN = Pattern.compile("^https?://.+", Pattern.CASE_INSENSITIVE);
    private static final Pattern YOUTUBE_HOST_PATTERN = Pattern.compile(
            "^https?://(www\\.|m\\.)?(youtube\\.com|youtu\\.be)(/.*)?$",
            Pattern.CASE_INSENSITIVE
    );
    private final ActorDAO actorDAO = new ActorDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");

        String action = trimOrEmpty(request.getParameter("action"));
        String actorName = trimOrEmpty(request.getParameter("actorName"));
        String avatarUrl = trimOrEmpty(request.getParameter("avatarUrl"));

        try (PrintWriter out = response.getWriter()) {
            if ("add".equals(action)) {
                if (actorName.isEmpty()) {
                    writeErr(out, "Vui lòng nhập tên diễn viên.", "Please enter actor name.");
                    return;
                }
                if (!avatarUrl.isEmpty() && !HTTP_URL_PATTERN.matcher(avatarUrl).matches()) {
                    writeErr(out, "Avatar URL phải bắt đầu bằng http:// hoặc https://.", "Avatar URL must start with http:// or https://.");
                    return;
                }
                if (!avatarUrl.isEmpty() && YOUTUBE_HOST_PATTERN.matcher(avatarUrl).matches()) {
                    writeErr(out, "Avatar URL không được là link YouTube — vui lòng nhập đường dẫn hình ảnh hợp lệ.",
                            "Avatar URL cannot be a YouTube link — please enter a valid image URL.");
                    return;
                }
                int id = actorDAO.insertActor(actorName, avatarUrl);
                if (id == -2) {
                    writeErr(out, "Diễn viên này đã tồn tại.", "This actor already exists.");
                    return;
                }
                if (id <= 0) {
                    writeErr(out, "Không thể thêm diễn viên.", "Failed to add actor.");
                    return;
                }
                writeOk(out, id, actorDAO.getAllActors());
            } else if ("edit".equals(action)) {
                int actorId = parsePositiveInt(request.getParameter("actorId"));
                if (actorId <= 0 || actorName.isEmpty()) {
                    writeErr(out, "Dữ liệu diễn viên không hợp lệ.", "Invalid actor data.");
                    return;
                }
                if (!avatarUrl.isEmpty() && !HTTP_URL_PATTERN.matcher(avatarUrl).matches()) {
                    writeErr(out, "Avatar URL phải bắt đầu bằng http:// hoặc https://.", "Avatar URL must start with http:// or https://.");
                    return;
                }
                if (!avatarUrl.isEmpty() && YOUTUBE_HOST_PATTERN.matcher(avatarUrl).matches()) {
                    writeErr(out, "Avatar URL không được là link YouTube — vui lòng nhập đường dẫn hình ảnh hợp lệ.",
                            "Avatar URL cannot be a YouTube link — please enter a valid image URL.");
                    return;
                }
                int res = actorDAO.updateActor(actorId, actorName, avatarUrl);
                if (res == -2) {
                    writeErr(out, "Tên diễn viên đã tồn tại.", "Actor name already exists.");
                    return;
                }
                if (res <= 0) {
                    writeErr(out, "Không thể cập nhật diễn viên.", "Failed to update actor.");
                    return;
                }
                writeOk(out, actorId, actorDAO.getAllActors());
            } else if ("delete".equals(action)) {
                int actorId = parsePositiveInt(request.getParameter("actorId"));
                if (actorId <= 0 || !actorDAO.deleteActor(actorId)) {
                    writeErr(out, "Không thể xóa diễn viên.", "Failed to delete actor.");
                    return;
                }
                writeOk(out, actorId, actorDAO.getAllActors());
            } else {
                writeErr(out, "Thao tác không hợp lệ.", "Invalid action.");
            }
        }
    }

    private void writeOk(PrintWriter out, int selectedId, List<Map<String, Object>> actors) {
        StringBuilder sb = new StringBuilder();
        sb.append("{\"ok\":true,\"selectedId\":").append(selectedId).append(",\"actors\":[");
        for (int i = 0; i < actors.size(); i++) {
            Map<String, Object> a = actors.get(i);
            if (i > 0) sb.append(',');
            sb.append("{\"actorId\":").append(a.get("actorId"))
              .append(",\"actorName\":\"").append(escapeJson(String.valueOf(a.get("actorName")))).append('"')
              .append(",\"avatarUrl\":\"").append(escapeJson(a.get("avatarUrl") != null ? String.valueOf(a.get("avatarUrl")) : "")).append("\"}");
        }
        sb.append("]}");
        out.write(sb.toString());
    }

    private void writeErr(PrintWriter out, String vi, String en) {
        out.write("{\"ok\":false,\"errorVi\":\"" + escapeJson(vi) + "\",\"errorEn\":\"" + escapeJson(en) + "\"}");
    }

    private static String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\r", "\\r")
                .replace("\n", "\\n");
    }

    private static int parsePositiveInt(String raw) {
        if (raw == null || raw.isBlank()) return -1;
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return -1;
        }
    }
}
