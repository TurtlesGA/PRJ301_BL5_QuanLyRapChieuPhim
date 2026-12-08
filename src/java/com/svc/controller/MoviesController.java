package com.svc.controller;

import com.svc.dao.MovieDAO;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "MoviesController", urlPatterns = {"/movies"})
public class MoviesController extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        String status = request.getParameter("status");
        String query = request.getParameter("q");
        String genre = request.getParameter("genre");
        String lang = resolveLanguage(request);

        if (status == null || status.trim().isEmpty()) {
            status = "ALL";
        }
        String normalizedGenre = (genre == null || genre.trim().isEmpty() || "ALL".equalsIgnoreCase(genre.trim()))
                ? ""
                : genre.trim().toLowerCase();

        String normalizedQuery = normalizeQuery(query);
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        String role = (user != null && user.getRole() != null) ? user.getRole().trim() : "";
        boolean canSeeAllReviews = "STAFF".equalsIgnoreCase(role) || "ADMIN".equalsIgnoreCase(role);

        request.setAttribute("movies", movieDAO.searchMovies(normalizedQuery, status, normalizedGenre, lang, canSeeAllReviews));
        request.setAttribute("selectedStatus", status.toUpperCase());
        request.setAttribute("searchQuery", normalizedQuery);
        request.setAttribute("selectedGenre", normalizedGenre);
        request.getRequestDispatcher("/WEB-INF/views/movies.jsp").forward(request, response);
    }

    private String resolveLanguage(HttpServletRequest request) {
        String paramLang = request.getParameter("lang");
        if ("en".equalsIgnoreCase(paramLang) || "vi".equalsIgnoreCase(paramLang)) {
            return paramLang.toLowerCase();
        }
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("svc_lang".equals(c.getName())
                        && ("en".equalsIgnoreCase(c.getValue()) || "vi".equalsIgnoreCase(c.getValue()))) {
                    return c.getValue().toLowerCase();
                }
            }
        }
        return "vi";
    }

    private static String normalizeQuery(String query) {
        if (query == null) {
            return "";
        }
        String collapsed = query.trim().replaceAll("\\s+", " ");
        return collapsed.length() > 100 ? collapsed.substring(0, 100) : collapsed;
    }
}
