package com.svc.controller;

import com.svc.dao.SeatLockDAO;
import com.svc.model.User;
import com.svc.util.JsonUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SeatLockController", urlPatterns = {
    "/api/seats/lock",
    "/api/seats/unlock"
})
public class SeatLockController extends HttpServlet {

    private static final int HOLD_SECONDS = 600;
    private final SeatLockDAO seatLockDAO = new SeatLockDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            JsonUtil.writeJson(response, HttpServletResponse.SC_UNAUTHORIZED,
                    "{\"success\":false,\"code\":\"AUTH_REQUIRED\",\"message\":\"Vui lòng đăng nhập để giữ ghế.\"}");
            return;
        }

        int showtimeId = parseIntSafe(request.getParameter("showtimeId"), -1);
        if (showtimeId <= 0) {
            JsonUtil.writeJson(response, HttpServletResponse.SC_BAD_REQUEST,
                    "{\"success\":false,\"message\":\"Suất chiếu không hợp lệ.\"}");
            return;
        }

        if ("/api/seats/unlock".equals(request.getServletPath())) {
            seatLockDAO.unlockUserSeats(showtimeId, user.getUserId());
            JsonUtil.writeJson(response, HttpServletResponse.SC_OK, "{\"success\":true}");
            return;
        }

        List<Integer> seatIds = parseSeatIds(request.getParameter("seatIds"));
        if (seatIds.isEmpty()) {
            seatLockDAO.unlockUserSeats(showtimeId, user.getUserId());
            JsonUtil.writeJson(response, HttpServletResponse.SC_OK, "{\"success\":true,\"expiresAtMs\":0}");
            return;
        }

        try {
            long expiresAtMs = seatLockDAO.lockSeats(showtimeId, user.getUserId(), seatIds, HOLD_SECONDS);
            if (expiresAtMs <= 0) {
                JsonUtil.writeJson(response, HttpServletResponse.SC_CONFLICT,
                        "{\"success\":false,\"message\":\"Ghế bạn chọn vừa được người khác giữ hoặc đặt.\"}");
                return;
            }
            session.setAttribute("svcHoldExpiresAt_" + showtimeId, expiresAtMs);
            JsonUtil.writeJson(response, HttpServletResponse.SC_OK,
                    "{\"success\":true,\"expiresAtMs\":" + expiresAtMs + "}");
        } catch (Exception e) {
            e.printStackTrace();
            JsonUtil.writeJson(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "{\"success\":false,\"message\":\"Không thể khóa ghế lúc này.\"}");
        }
    }

    private static List<Integer> parseSeatIds(String raw) {
        List<Integer> ids = new ArrayList<>();
        if (raw == null || raw.isBlank()) {
            return ids;
        }
        for (String part : raw.split(",")) {
            int id = parseIntSafe(part, -1);
            if (id > 0 && !ids.contains(id)) {
                ids.add(id);
            }
        }
        return ids;
    }

    private static int parseIntSafe(String raw, int fallback) {
        if (raw == null || raw.isBlank()) {
            return fallback;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }
}
