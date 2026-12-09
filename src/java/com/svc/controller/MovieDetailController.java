package com.svc.controller;

import com.svc.dao.MovieDAO;
import com.svc.dao.WatchlistDAO;
import com.svc.model.Movie;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "MovieDetailController", urlPatterns = {"/movie-detail"})
public class MovieDetailController extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();
    private final WatchlistDAO watchlistDAO = new WatchlistDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        String idParam = request.getParameter("id");
        int movieId;
        try {
            movieId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        String role = (user != null && user.getRole() != null) ? user.getRole().trim() : "";
        boolean canSeeAllReviews = "STAFF".equalsIgnoreCase(role) || "ADMIN".equalsIgnoreCase(role);

        Movie movie = movieDAO.getMovieById(movieId, canSeeAllReviews);
        if (movie == null) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        request.setAttribute("movie", movie);
        request.setAttribute("castList", movieDAO.getCastByMovieId(movieId));
        request.setAttribute("galleryList", movieDAO.getGalleryByMovieId(movieId));
        if (user != null) {
            request.setAttribute("inWatchlist", watchlistDAO.getWatchlistMovieIds(user.getUserId()).contains(movieId));
        }
        request.getRequestDispatcher("/WEB-INF/views/movie-detail.jsp").forward(request, response);
    }
}
