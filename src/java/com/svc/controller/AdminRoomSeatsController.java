package com.svc.controller;

import com.svc.dao.AdminRoomDAO;
import static com.svc.util.RequestParamUtil.parsePositiveInt;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminRoomSeatsController", urlPatterns = {"/admin/room-seats"})
public class AdminRoomSeatsController extends HttpServlet {

    private final AdminRoomDAO dao = new AdminRoomDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_update", "Đã cập nhật sơ đồ ghế thành công.",
            "err_no_seats", "Vui lòng chọn ít nhất một ghế để chỉnh sửa.",
            "err_invalid", "Dữ liệu cập nhật ghế không hợp lệ.",
            "err_fail", "Không thể cập nhật sơ đồ ghế, vui lòng thử lại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_update", "Seat layout updated successfully.",
            "err_no_seats", "Please select at least one seat to edit.",
            "err_invalid", "Invalid seat update request.",
            "err_fail", "Failed to update seat layout, please try again."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int roomId = parsePositiveInt(request.getParameter("roomId"));
        if (roomId <= 0) {
            response.sendRedirect(request.getContextPath() + "/admin/rooms");
            return;
        }
        Map<String, Object> room = dao.getRoomById(roomId);
        if (room == null) {
            response.sendRedirect(request.getContextPath() + "/admin/rooms?msg=err_invalid");
            return;
        }

        String code = trimOrEmpty(request.getParameter("msg"));
        request.setAttribute("activeAdminPage", "rooms");
        request.setAttribute("room", room);
        request.setAttribute("seatsByRow", dao.getSeatsByRow(roomId));
        request.setAttribute("messageVi", code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/room-seats.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int roomId = parsePositiveInt(request.getParameter("roomId"));
        if (roomId <= 0) {
            response.sendRedirect(request.getContextPath() + "/admin/rooms?msg=err_invalid");
            return;
        }

        String seatAction = trimOrEmpty(request.getParameter("seatAction")).toUpperCase();
        List<Integer> seatIds = parseSeatIds(request);
        String msgCode;
        if (seatIds.isEmpty()) {
            msgCode = "err_no_seats";
        } else if (!List.of("STANDARD", "VIP", "COUPLE", "LOCKED", "HIDDEN").contains(seatAction)) {
            msgCode = "err_invalid";
        } else {
            int updated = dao.batchUpdateSeats(roomId, seatIds, seatAction);
            msgCode = updated > 0 ? "ok_update" : "err_fail";
        }
        response.sendRedirect(request.getContextPath() + "/admin/room-seats?roomId=" + roomId + "&msg=" + msgCode);
    }

    private static List<Integer> parseSeatIds(HttpServletRequest request) {
        List<Integer> ids = new ArrayList<>();
        String[] arr = request.getParameterValues("seatIds");
        if (arr != null) {
            for (String s : arr) {
                int id = parsePositiveInt(s);
                if (id > 0 && !ids.contains(id)) {
                    ids.add(id);
                }
            }
        }
        if (ids.isEmpty()) {
            String csv = trimOrEmpty(request.getParameter("seatIdsCsv"));
            if (!csv.isEmpty()) {
                for (String part : csv.split(",")) {
                    int id = parsePositiveInt(part);
                    if (id > 0 && !ids.contains(id)) {
                        ids.add(id);
                    }
                }
            }
        }
        return ids;
    }
}
