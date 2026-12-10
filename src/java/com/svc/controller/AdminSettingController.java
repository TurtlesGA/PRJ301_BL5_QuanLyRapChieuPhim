package com.svc.controller;

import com.svc.dao.AdminSettingDAO;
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

@WebServlet(name = "AdminSettingController", urlPatterns = {"/admin/settings"})
public class AdminSettingController extends HttpServlet {

    private final AdminSettingDAO dao = new AdminSettingDAO();

    private static final Map<String, String> MESSAGES = Map.of(
            "ok_save", "Đã lưu cài đặt.",
            "err_invalid", "Dữ liệu không hợp lệ. Kiểm tra lại tên, số điện thoại, email, địa chỉ.",
            "err_fail", "Lưu thất bại, xem cửa sổ Output để biết lỗi."
    );

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AdminSettingController</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminSettingController at " + request.getContextPath() + "</h1>");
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
        Map<String, String> settings = dao.getAllSettings();
        request.setAttribute("siteTitle", nullToEmpty(settings.get("site_title")));
        request.setAttribute("contactHotline", nullToEmpty(settings.get("contact_hotline")));
        request.setAttribute("contactEmail", nullToEmpty(settings.get("contact_email")));
        request.setAttribute("contactAddress", nullToEmpty(settings.get("contact_address")));

        String code = request.getParameter("msg");
        request.setAttribute("message", code == null ? "" : MESSAGES.getOrDefault(code, ""));
        request.getRequestDispatcher("/WEB-INF/views/admin/settings.jsp").forward(request, response);
    }
    

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }
        String siteTitle = trimOrEmpty(request.getParameter("siteTitle"));
        String hotline = trimOrEmpty(request.getParameter("contactHotline"));
        String email = trimOrEmpty(request.getParameter("contactEmail"));
        String address = trimOrEmpty(request.getParameter("contactAddress"));

        String code;
        if (!isValid(siteTitle, 200)
                || !hotline.matches("^[0-9+ .-]{6,20}$")
                || !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$") || email.length() > 100
                || !isValid(address, 255)) {
            code = "err_invalid";
        } else if (dao.upsert("site_title", siteTitle)
                && dao.upsert("contact_hotline", hotline)
                && dao.upsert("contact_email", email)
                && dao.upsert("contact_address", address)) {
            code = "ok_save";
        } else {
            code = "err_fail";
        }
        response.sendRedirect(request.getContextPath() + "/admin/settings?msg=" + code);
    }

    private boolean isValid(String value, int maxLength) {
        return !value.isEmpty() && value.length() <= maxLength;
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        return user != null && "ADMIN".equals(user.getRole());
    }

    private static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    }

    private static String nullToEmpty(String value) {
        return value == null ? "" : value;
    }
    

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
