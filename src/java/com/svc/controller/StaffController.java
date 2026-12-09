/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package com.svc.controller;

import com.svc.dao.StaffCheckinDAO;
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


@WebServlet(name="StaffController", urlPatterns={"/staff/checkin"})
public class StaffController extends HttpServlet {
    
    private final StaffCheckinDAO checkinDAO = new StaffCheckinDAO();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet StaffController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet StaffController at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 

  
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        if (!isStaffOrAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/staff/checkin.jsp").forward(request, response);
    } 


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
         if (!isStaffOrAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }

        String code = trimOrEmpty(request.getParameter("bookingCode"));
        String action = trimOrEmpty(request.getParameter("action"));
        String message = null;
        boolean success = false;
        Map<String, Object> info = null;

        if (code.isEmpty()) {
            message = "Vui lòng nhập mã đặt vé.";
        } else {
            if ("checkin".equals(action)) {
                if (checkinDAO.markCheckedIn(code)) {
                    success = true;
                    message = "Đã xác nhận vào rạp.";
                } else {
                    message = "Không thể xác nhận: vé chưa thanh toán hoặc đã được soát trước đó.";
                }
            }
            info = checkinDAO.findByBookingCode(code);
            if (info == null) {
                message = "Không tìm thấy vé với mã này.";
            }
        }

        request.setAttribute("bookingCode", code);
        request.setAttribute("message", message);
        request.setAttribute("success", success);
        request.setAttribute("info", info);
        request.getRequestDispatcher("/WEB-INF/views/staff/checkin.jsp").forward(request, response);
    }

    private boolean isStaffOrAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            return false;
        }
        
        String role = user.getRole();
        return "STAFF".equals(role) || "ADMIN".equals(role);
    }

    private static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    
    }

 
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
