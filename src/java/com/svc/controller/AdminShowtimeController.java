

package com.svc.controller;

import com.svc.dao.AdminShowtimeDAO;
import com.svc.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.sql.Date;
import java.util.Map;
import java.sql.Time;

@WebServlet(name="AdminShowtimeController", urlPatterns={"/admin/showtimes"})
public class AdminShowtimeController extends HttpServlet {
    
    private final AdminShowtimeDAO dao = new AdminShowtimeDAO();

    private static final Map<String, String> MESSAGES = Map.of(
            "ok_add", "Đã thêm suất chiếu.",
            "ok_delete", "Đã xóa suất chiếu.",
            "err_overlap", "Không thể thêm: phòng đã có suất khác trùng giờ trong ngày này.",
            "err_has_bookings", "Không thể xóa: suất đã có đơn đặt vé. Hãy dùng Hủy đơn trước.",
            "err_invalid", "Dữ liệu không hợp lệ (kiểm tra ngày, giờ, giá).",
            "err_fail", "Thao tác thất bại, xem cửa sổ Output để biết lỗi."
    );
   

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AdminShowtimeController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminShowtimeController at " + request.getContextPath () + "</h1>");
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
        request.setAttribute("showtimes", dao.getAllShowtimes());
        request.setAttribute("movies", dao.getMovieOptions());
        request.setAttribute("rooms", dao.getRoomOptions());
        request.setAttribute("message", code == null ? "" : MESSAGES.getOrDefault(code, ""));
        request.getRequestDispatcher("/WEB-INF/views/admin/showtimes.jsp").forward(request, response);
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
            code = "add".equals(action) ? addShowtime(request)
                    : "delete".equals(action) ? deleteShowtime(request)
                    : "err_invalid";
        } catch (RuntimeException e) {
            code = "err_invalid";
        }
        response.sendRedirect(request.getContextPath() + "/admin/showtimes?msg=" + code);
    }

    private String addShowtime(HttpServletRequest request) {
        int movieId = Integer.parseInt(trimOrEmpty(request.getParameter("movieId")));
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        Date showDate = Date.valueOf(trimOrEmpty(request.getParameter("showDate")));
        Time start = Time.valueOf(trimOrEmpty(request.getParameter("startTime")) + ":00");
        BigDecimal price = new BigDecimal(trimOrEmpty(request.getParameter("basePrice")));

        if (price.signum() <= 0) {
            return "err_invalid";
        }

        int duration = dao.getDuration(movieId);
        if (duration <= 0) {
            return "err_invalid";
        }
        
        long endMillis = start.getTime() + duration * 60_000L;
        Time end = new Time(endMillis);

        if (dao.hasOverlap(roomId, showDate, start, end)) {
            return "err_overlap";
        }
        return dao.insertShowtime(movieId, roomId, showDate, start, end, price) ? "ok_add" : "err_fail";
    }

    private String deleteShowtime(HttpServletRequest request) {
        int showtimeId = Integer.parseInt(trimOrEmpty(request.getParameter("showtimeId")));
        if (dao.countBookings(showtimeId) > 0) {
            return "err_has_bookings";
        }
        return dao.deleteShowtime(showtimeId) ? "ok_delete" : "err_fail";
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
