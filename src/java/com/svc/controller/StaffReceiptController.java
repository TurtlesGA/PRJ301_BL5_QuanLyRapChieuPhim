package com.svc.controller;

import com.svc.dao.StaffCheckinDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet(name = "StaffReceiptController", urlPatterns = {"/staff/receipt"})
public class StaffReceiptController extends HttpServlet {

    private final StaffCheckinDAO dao = new StaffCheckinDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        Map<String, Object> receipt = (code == null || code.isBlank())
                ? null
                : dao.findReceiptByCode(code.trim());
        request.setAttribute("activeAdminPage", "pos");
        request.setAttribute("receipt", receipt);
        request.getRequestDispatcher("/WEB-INF/views/staff/receipt.jsp").forward(request, response);
    }
}
