

package com.svc.controller;

import com.svc.dao.AdminUserDAO;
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


@WebServlet(name="AdminUserController", urlPatterns={"/admin/users"})
public class AdminUserController extends HttpServlet {
    private final AdminUserDAO dao = new AdminUserDAO();
    
    private static final Map<String, String> MESSAGES = Map.of(
            "ok_role", "Đã cập nhật vai trò.",
            "ok_status", "Đã cập nhật trạng thái tài khoản.",
            "ok_delete", "Đã xóa tài khoản.",
            "err_self", "Không thể thực hiện thao tác này với chính tài khoản của bạn.",
            "err_has_bookings", "Không thể xóa: tài khoản đã có đơn đặt vé. Hãy khóa tài khoản thay vì xóa.",
            "err_invalid", "Dữ liệu không hợp lệ.",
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
            out.println("<title>Servlet AdminUserController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminUserController at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 

 
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        User admin = requireAdmin(request, response);
        if (admin == null) {
            return;
        }
        String code = request.getParameter("msg");
        request.setAttribute("users", dao.getAllUsers());
        request.setAttribute("currentUserId", admin.getUserId());
        request.setAttribute("message", code == null ? "" : MESSAGES.getOrDefault(code, ""));
        request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
    } 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        User admin = requireAdmin(request, response);
        if (admin == null) {
            return;
        }
        String action = trimOrEmpty(request.getParameter("action"));
        String code;
        try {
            int userId = Integer.parseInt(request.getParameter("userId"));
            code = handle(action, userId, admin, trimOrEmpty(request.getParameter("role")));
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }
        response.sendRedirect(request.getContextPath() + "/admin/users?msg=" + code);
    }

    private String handle(String action, int userId, User admin, String role) {
        boolean isSelf = userId == admin.getUserId();

        if ("role".equals(action)) {
            if (!isValidRole(role)) {
                return "err_invalid";
            }
            
            if (isSelf && !"ADMIN".equals(role)) {
                return "err_self";
            }
            return dao.updateRole(userId, role) ? "ok_role" : "err_fail";
        }

        if ("toggle".equals(action)) {
            if (isSelf) {
                return "err_self";
            }
            User target = dao.findById(userId);
            if (target == null) {
                return "err_invalid";
            }
            return dao.setStatus(userId, !target.isStatus()) ? "ok_status" : "err_fail";
        }

        if ("delete".equals(action)) {
            if (isSelf) {
                return "err_self";
            }
            if (dao.countBookings(userId) > 0) {
                return "err_has_bookings";
            }
            return dao.deleteUser(userId) ? "ok_delete" : "err_fail";
        }

        return "err_invalid";
    }

    private boolean isValidRole(String role) {
        return "ADMIN".equals(role) || "STAFF".equals(role) || "CUSTOMER".equals(role);
    }

    private User requireAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return null;
        }
        return user;
    }

    private static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    }
 

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
