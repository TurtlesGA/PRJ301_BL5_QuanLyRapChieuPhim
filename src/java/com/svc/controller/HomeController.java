package com.svc.controller;

import com.svc.dao.MovieDAO;
import com.svc.dao.RoomDAO;
import com.svc.dao.WatchlistDAO;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "HomeController", urlPatterns = {"/StarlightViewCinemaPRJ301", "/home"})
public class HomeController extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();
    private final RoomDAO roomDAO = new RoomDAO();
    private final WatchlistDAO watchlistDAO = new WatchlistDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        String role = (user != null && user.getRole() != null) ? user.getRole().trim() : "";
        boolean canSeeAllReviews = "STAFF".equalsIgnoreCase(role) || "ADMIN".equalsIgnoreCase(role);

        request.setAttribute("heroMovies", movieDAO.getHeroMovies(canSeeAllReviews));
        request.setAttribute("nowShowingMovies", movieDAO.getMoviesByStatus("NOW_SHOWING", canSeeAllReviews));
        request.setAttribute("comingSoonMovies", movieDAO.getMoviesByStatus("COMING_SOON", canSeeAllReviews));
        request.setAttribute("rooms", roomDAO.getAllRooms());
        if (user != null) {
            request.setAttribute("watchlistIds", watchlistDAO.getWatchlistMovieIds(user.getUserId()));
        }
        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}
