package com.svc.controller;

import com.svc.dao.MovieDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "MoviesController", urlPatterns = {"/movies"})
public class MoviesController extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String status = request.getParameter("status");
        String query = request.getParameter("q");

        if (status == null || status.trim().isEmpty()) {
            status = "ALL";
        }

        request.setAttribute("movies", movieDAO.searchMovies(query, status));
        request.setAttribute("selectedStatus", status.toUpperCase());
        request.setAttribute("searchQuery", query != null ? query.trim() : "");
        request.getRequestDispatcher("/WEB-INF/views/movies.jsp").forward(request, response);
    }
}
