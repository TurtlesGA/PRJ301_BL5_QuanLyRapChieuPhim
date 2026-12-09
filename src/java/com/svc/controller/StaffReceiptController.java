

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


@WebServlet(name="StaffReceiptController", urlPatterns={"/staff/receipt"})
public class StaffReceiptController extends HttpServlet {
   
    private final StaffCheckinDAO dao = new StaffCheckinDAO();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet StaffReceiptController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet StaffReceiptController at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 

 
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        String role = user != null ? user.getRole() : null;
        if (!"STAFF".equals(role) && !"ADMIN".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
    } 
        String code = request.getParameter("code");
        Map<String, Object> receipt = (code == null || code.isBlank())
                ? null : dao.findReceiptByCode(code.trim());
        request.setAttribute("receipt", receipt);
        request.getRequestDispatcher("/WEB-INF/views/staff/receipt.jsp").forward(request, response);
    }
    
 
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }


    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
