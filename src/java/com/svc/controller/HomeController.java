package com.svc.controller;

import com.svc.dao.MovieDAO;
import com.svc.dao.RoomDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "HomeController", urlPatterns = {"/StarlightViewCinemaPRJ301", "/home"})
public class HomeController extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();
    private final RoomDAO roomDAO = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("heroMovies", movieDAO.getHeroMovies());
        request.setAttribute("nowShowingMovies", movieDAO.getMoviesByStatus("NOW_SHOWING"));
        request.setAttribute("comingSoonMovies", movieDAO.getMoviesByStatus("COMING_SOON"));
        request.setAttribute("rooms", roomDAO.getAllRooms());
        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}
