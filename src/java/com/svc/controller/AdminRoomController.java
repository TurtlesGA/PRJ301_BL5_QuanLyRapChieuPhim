package com.svc.controller;

import com.svc.dao.AdminRoomDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;
import java.util.Set;

@WebServlet(name = "AdminRoomController", urlPatterns = {"/admin/rooms"})
public class AdminRoomController extends HttpServlet {

    private final AdminRoomDAO dao = new AdminRoomDAO();
    private static final Set<String> VALID_TYPES = Set.of("2D", "3D", "IMAX", "4DX");

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_add", "Đã thêm phòng chiếu và sinh sơ đồ ghế.",
            "ok_edit", "Đã cập nhật thông tin phòng chiếu.",
            "ok_toggle", "Đã thay đổi trạng thái phòng chiếu.",
            "ok_delete", "Đã xóa phòng chiếu.",
            "err_name", "Tên phòng không hợp lệ (1 đến 100 ký tự).",
            "err_has_showtimes", "Không thể xóa: phòng đã có suất chiếu. Hãy tạm ngưng phòng thay vì xóa.",
            "err_invalid", "Dữ liệu không hợp lệ.",
            "err_fail", "Thao tác thất bại, vui lòng thử lại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_add", "Screening room added and seats generated.",
            "ok_edit", "Screening room updated.",
            "ok_toggle", "Room status updated.",
            "ok_delete", "Screening room deleted.",
            "err_name", "Invalid room name (1 to 100 characters).",
            "err_has_showtimes", "Cannot delete: room has scheduled showtimes. Pause it instead.",
            "err_invalid", "Invalid input data.",
            "err_fail", "Operation failed, please try again."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = trimOrEmpty(request.getParameter("msg"));
        String typeFilter = trimOrEmpty(request.getParameter("type")).toUpperCase();
        if (!VALID_TYPES.contains(typeFilter)) typeFilter = "ALL";
        String sort = trimOrEmpty(request.getParameter("sort"));
        if (sort.isEmpty()) sort = "id";
        String dir = "desc".equalsIgnoreCase(trimOrEmpty(request.getParameter("dir"))) ? "desc" : "asc";

        request.setAttribute("activeAdminPage", "rooms");
        request.setAttribute("rooms", dao.getAllRooms(typeFilter, sort, dir));
        request.setAttribute("typeFilter", typeFilter);
        request.setAttribute("sort", sort);
        request.setAttribute("dir", dir);
        request.setAttribute("messageVi", code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/rooms.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = trimOrEmpty(request.getParameter("action"));
        String typeFilter = trimOrEmpty(request.getParameter("filterType")).toUpperCase();
        if (!VALID_TYPES.contains(typeFilter)) typeFilter = "ALL";
        String sortParam = trimOrEmpty(request.getParameter("sort"));
        String dirParam = trimOrEmpty(request.getParameter("dir"));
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
        String suffix = "&type=" + typeFilter
                + (sortParam.isEmpty() ? "" : "&sort=" + sortParam)
                + (dirParam.isEmpty() ? "" : "&dir=" + dirParam);
        response.sendRedirect(request.getContextPath() + "/admin/rooms?msg=" + code + suffix);
    }

    private String addRoom(HttpServletRequest request) {
        String name = trimOrEmpty(request.getParameter("roomName"));
        String type = trimOrEmpty(request.getParameter("roomType"));
        int rows = Integer.parseInt(trimOrEmpty(request.getParameter("totalRows")));
        int cols = Integer.parseInt(trimOrEmpty(request.getParameter("totalCols")));
        if (name.isEmpty() || name.length() > 100) return "err_name";
        if (!VALID_TYPES.contains(type)) return "err_invalid";
        if (rows < 1 || rows > 26 || cols < 1 || cols > 30) return "err_invalid";
        return dao.createRoom(name, type, rows, cols) ? "ok_add" : "err_fail";
    }

    private String editRoom(HttpServletRequest request) {
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        String name = trimOrEmpty(request.getParameter("roomName"));
        String type = trimOrEmpty(request.getParameter("roomType"));
        if (name.isEmpty() || name.length() > 100) return "err_name";
        if (!VALID_TYPES.contains(type)) return "err_invalid";
        return dao.updateRoom(roomId, name, type) ? "ok_edit" : "err_fail";
    }

    private String toggleRoom(HttpServletRequest request) {
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        return dao.toggleStatus(roomId) ? "ok_toggle" : "err_fail";
    }

    private String deleteRoom(HttpServletRequest request) {
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        if (dao.countShowtimes(roomId) > 0) return "err_has_showtimes";
        return dao.deleteRoom(roomId) ? "ok_delete" : "err_fail";
    }
}
