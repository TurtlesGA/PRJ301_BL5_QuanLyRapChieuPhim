package com.svc.controller;

import com.svc.dao.MovieDAO;
import com.svc.model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "MovieDetailController", urlPatterns = {"/movie-detail"})
public class MovieDetailController extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        int movieId;
        try {
            movieId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        Movie movie = movieDAO.getMovieById(movieId);
        if (movie == null) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        request.setAttribute("movie", movie);
        request.setAttribute("castList", movieDAO.getCastByMovieId(movieId));
        request.setAttribute("galleryList", movieDAO.getGalleryByMovieId(movieId));
        request.getRequestDispatcher("/WEB-INF/views/movie-detail.jsp").forward(request, response);
    }
}
