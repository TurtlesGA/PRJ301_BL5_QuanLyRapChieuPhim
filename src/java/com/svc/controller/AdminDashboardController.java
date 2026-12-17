package com.svc.controller;

import com.svc.dao.DashboardDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminDashboardController", urlPatterns = {"/admin/dashboard"})
public class AdminDashboardController extends HttpServlet {

    private static final int PAGE_SIZE = 15;
    private final DashboardDAO dao = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int page = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null && !pageParam.isBlank()) {
            try {
                page = Math.max(1, Integer.parseInt(pageParam.trim()));
            } catch (NumberFormatException ignored) {
                page = 1;
            }
        }

        int totalOrders = dao.countAllRecentOrders();
        int totalPages = Math.max(1, (int) Math.ceil((double) totalOrders / PAGE_SIZE));
        page = Math.min(page, totalPages);
        int offset = (page - 1) * PAGE_SIZE;

        int startPage = Math.max(1, page - 2);
        int endPage = Math.min(totalPages, startPage + 4);
        if (endPage - startPage < 4) {
            startPage = Math.max(1, endPage - 4);
        }

        List<Map<String, Object>> recentOrders = dao.getRecentOrdersPaged(offset, PAGE_SIZE);

        request.setAttribute("activeAdminPage", "dashboard");
        request.setAttribute("totalRevenue", dao.getTotalRevenue());
        request.setAttribute("ticketsSold", dao.getTicketsSold());
        request.setAttribute("movieCount", dao.getMovieCount());
        request.setAttribute("userCount", dao.getUserCount());
        request.setAttribute("recentOrders", recentOrders);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}
