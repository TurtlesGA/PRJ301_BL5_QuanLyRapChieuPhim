

package com.svc.controller;

import com.svc.dao.AdminRoomDAO;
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
import java.util.Set;


@WebServlet(name="AdminRoomController", urlPatterns={"/admin/rooms"})
public class AdminRoomController extends HttpServlet {
    
    private final AdminRoomDAO dao = new AdminRoomDAO();
     
    private static final Set<String> VALID_TYPES = Set.of("2D", "3D", "IMAX", "4DX");

    private static final Map<String, String> MESSAGES = Map.of(
            "ok_add", "Đã thêm phòng và sinh ghế.",
            "ok_edit", "Đã cập nhật phòng.",
            "ok_toggle", "Đã đổi trạng thái phòng.",
            "ok_delete", "Đã xóa phòng.",
            "err_name", "Tên phòng không hợp lệ (1 đến 100 ký tự).",
            "err_has_showtimes", "Không thể xóa: phòng đã có suất chiếu. Hãy tắt phòng thay vì xóa.",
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
            out.println("<title>Servlet AdminRoomController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminRoomController at " + request.getContextPath () + "</h1>");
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
        request.setAttribute("rooms", dao.getAllRooms());
        request.setAttribute("message", code == null ? "" : MESSAGES.getOrDefault(code, ""));
        request.getRequestDispatcher("/WEB-INF/views/admin/rooms.jsp").forward(request, response);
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
            switch (action) {
                case "add" -> code = addRoom(request);
                case "edit" -> code = editRoom(request);
                case "toggle" -> code = toggleRoom(request);
                case "delete" -> code = deleteRoom(request);
                default -> code = "err_invalid";
            }
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }
        response.sendRedirect(request.getContextPath() + "/admin/rooms?msg=" + code);
    }

    private String addRoom(HttpServletRequest request) {
        String name = trimOrEmpty(request.getParameter("roomName"));
        String type = trimOrEmpty(request.getParameter("roomType"));
        int rows = Integer.parseInt(trimOrEmpty(request.getParameter("totalRows")));
        int cols = Integer.parseInt(trimOrEmpty(request.getParameter("totalCols")));
        if (name.isEmpty() || name.length() > 100) {
            return "err_name";
        }
        if (!VALID_TYPES.contains(type)) {
            return "err_invalid";
        }
        if (rows < 1 || rows > 26 || cols < 1 || cols > 30) {
            return "err_invalid";
        }
        return dao.createRoom(name, type, rows, cols) ? "ok_add" : "err_fail";
    }

    private String editRoom(HttpServletRequest request) {
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        String name = trimOrEmpty(request.getParameter("roomName"));
        String type = trimOrEmpty(request.getParameter("roomType"));
        if (name.isEmpty() || name.length() > 100) {
            return "err_name";
        }
        if (!VALID_TYPES.contains(type)) {
            return "err_invalid";
        }
        return dao.updateRoom(roomId, name, type) ? "ok_edit" : "err_fail";
    }

    private String toggleRoom(HttpServletRequest request) {
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        return dao.toggleStatus(roomId) ? "ok_toggle" : "err_fail";
    }

    private String deleteRoom(HttpServletRequest request) {
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        if (dao.countShowtimes(roomId) > 0) {
            return "err_has_showtimes";
        }
        return dao.deleteRoom(roomId) ? "ok_delete" : "err_fail";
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
