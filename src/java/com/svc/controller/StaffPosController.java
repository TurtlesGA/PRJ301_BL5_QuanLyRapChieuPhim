package com.svc.controller;

import com.svc.dao.PosDAO;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;

@WebServlet(name = "StaffPosController", urlPatterns = {"/staff/pos"})
public class StaffPosController extends HttpServlet {

    private final PosDAO posDAO = new PosDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = currentStaff(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }

        String dateParam = request.getParameter("date");
        Date date = (dateParam == null || dateParam.isBlank())
                ? new Date(System.currentTimeMillis())
                : Date.valueOf(dateParam);
        request.setAttribute("showDate", date.toString());
        request.setAttribute("showtimes", posDAO.getOpenShowtimes(date));

        String showParam = request.getParameter("showtimeId");
        if (showParam != null && !showParam.isBlank()) {
            int showtimeId = Integer.parseInt(showParam);
            request.setAttribute("selectedShowtime", showtimeId);
            request.setAttribute("seats", posDAO.getSeatsForShowtime(showtimeId));
        }
        request.getRequestDispatcher("/WEB-INF/views/staff/pos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = currentStaff(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }

        int showtimeId = Integer.parseInt(request.getParameter("showtimeId"));
        String[] seatParams = request.getParameterValues("seatIds");

        String message;
        String bookingCode = null;
        if (seatParams == null || seatParams.length == 0) {
            message = "Vui lòng chọn ít nhất một ghế.";
        } else {
            int[] seatIds = new int[seatParams.length];
            for (int i = 0; i < seatParams.length; i++) {
                seatIds[i] = Integer.parseInt(seatParams[i]);
            }
            try {
                bookingCode = posDAO.createCounterBooking(user.getUserId(), showtimeId, seatIds);
                message = "Bán vé thành công. Mã đơn: " + bookingCode;
            } catch (Exception e) {
                message = "Không thể bán vé: " + e.getMessage();
            }
        }

        Date today = new Date(System.currentTimeMillis());
        request.setAttribute("message", message);
        request.setAttribute("bookingCode", bookingCode);
        request.setAttribute("selectedShowtime", showtimeId);
        request.setAttribute("showDate", today.toString());
        request.setAttribute("showtimes", posDAO.getOpenShowtimes(today));
        request.setAttribute("seats", posDAO.getSeatsForShowtime(showtimeId));
        request.getRequestDispatcher("/WEB-INF/views/staff/pos.jsp").forward(request, response);
    }

    private User currentStaff(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            return null;
        }
        String role = user.getRole();
        return ("STAFF".equals(role) || "ADMIN".equals(role)) ? user : null;
    }
}