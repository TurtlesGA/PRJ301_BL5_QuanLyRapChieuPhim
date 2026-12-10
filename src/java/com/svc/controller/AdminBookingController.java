
package com.svc.controller;

import com.svc.dao.AdminBookingDAO;
import com.svc.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Map;


@WebServlet(name="AdminBookingController", urlPatterns={"/admin/bookings"})
public class AdminBookingController extends HttpServlet {
    
     private final AdminBookingDAO dao = new AdminBookingDAO();
     
     private static final Map<String, String> MESSAGES = Map.of(
            "ok_cancel", "Đã hủy đơn. Ghế đã được giải phóng.",
            "err_checked_in", "Không thể hủy: vé đã được soát vào rạp.",
            "err_already", "Đơn này đã được hủy trước đó.",
            "err_invalid", "Dữ liệu không hợp lệ.",
            "err_fail", "Hủy đơn thất bại, xem cửa sổ Output để biết lỗi."
    );

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AdminBookingController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminBookingController at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }
        String code = request.getParameter("msg");
        request.setAttribute("bookings", dao.getAllBookings());
        request.setAttribute("message", code == null ? "" : MESSAGES.getOrDefault(code, ""));
        request.getRequestDispatcher("/WEB-INF/views/admin/bookings.jsp").forward(request, response);
    } 


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }
        String action = trimOrEmpty(request.getParameter("action"));
        String code;
        try {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            code = "cancel".equals(action) ? cancel(bookingId) : "err_invalid";
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }
        response.sendRedirect(request.getContextPath() + "/admin/bookings?msg=" + code);
    }

    private String cancel(int bookingId) {
        Map<String, Object> info = dao.findStatus(bookingId);
        if (info == null) {
            return "err_invalid";
        }
        if ("CANCELLED".equals(info.get("paymentStatus"))) {
            return "err_already";
        }
        if (Boolean.TRUE.equals(info.get("checkedIn"))) {
            return "err_checked_in";
        }
        return dao.cancelBooking(bookingId) ? "ok_cancel" : "err_fail";
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        return user != null && "ADMIN".equals(user.getRole());
    }

    private static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    }
   

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
