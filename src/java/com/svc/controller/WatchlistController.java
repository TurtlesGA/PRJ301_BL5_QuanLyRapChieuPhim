package com.svc.controller;

import com.svc.dao.WatchlistDAO;
import com.svc.model.User;
import com.svc.util.JsonUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Set;

@WebServlet(name = "WatchlistController", urlPatterns = {"/api/watchlist/toggle"})
public class WatchlistController extends HttpServlet {

    private final WatchlistDAO watchlistDAO = new WatchlistDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            JsonUtil.writeJson(response, HttpServletResponse.SC_UNAUTHORIZED,
                    "{\"success\":false,\"code\":\"AUTH_REQUIRED\",\"message\":\"Vui lòng đăng nhập để lưu phim quan tâm.\"}");
            return;
        }

        int movieId;
        try {
            movieId = Integer.parseInt(request.getParameter("movieId"));
        } catch (Exception e) {
            JsonUtil.writeJson(response, HttpServletResponse.SC_BAD_REQUEST,
                    "{\"success\":false,\"message\":\"Phim không hợp lệ.\"}");
            return;
        }

        boolean saved = watchlistDAO.toggleWatchlist(user.getUserId(), movieId);
        Set<Integer> allIds = watchlistDAO.getWatchlistMovieIds(user.getUserId());
        JsonUtil.writeJson(response, HttpServletResponse.SC_OK,
                "{\"success\":true,\"saved\":" + saved + ",\"count\":" + allIds.size() + "}");
    }
}
