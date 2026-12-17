package com.svc.controller;

import com.svc.dao.AdminBookingDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminBookingController", urlPatterns = {"/admin/bookings"})
public class AdminBookingController extends HttpServlet {

    private static final int PAGE_SIZE = 15;
    private final AdminBookingDAO dao = new AdminBookingDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_cancel", "Đã hủy đơn thành công. Ghế (nếu là vé) đã được giải phóng.",
            "err_done", "Không thể hủy: vé đã soát vào rạp hoặc combo đã được nhận.",
            "err_already", "Đơn này đã được hủy trước đó.",
            "err_invalid", "Dữ liệu không hợp lệ.",
            "err_fail", "Hủy đơn thất bại, vui lòng thử lại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_cancel", "Order cancelled successfully. Seats (if ticket) have been released.",
            "err_done", "Cannot cancel: ticket already checked in or combo already picked up.",
            "err_already", "This order was already cancelled.",
            "err_invalid", "Invalid order data.",
            "err_fail", "Cancellation failed, please try again."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String typeFilter = normalizeType(request.getParameter("type"));
        String statusFilter = normalizeStatus(request.getParameter("status"));
        String sort = trimOrEmpty(request.getParameter("sort"));
        if (sort.isEmpty()) sort = "time";
        String dir = "asc".equalsIgnoreCase(trimOrEmpty(request.getParameter("dir"))) ? "asc" : "desc";
        boolean showAll = "1".equals(request.getParameter("showAll"));

        int page = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null && !pageParam.isBlank()) {
            try {
                page = Math.max(1, Integer.parseInt(pageParam.trim()));
            } catch (NumberFormatException ignored) {
                page = 1;
            }
        }

        int totalOrders = dao.countOrders(typeFilter, statusFilter);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalOrders / PAGE_SIZE));
        page = Math.min(page, totalPages);
        int offset = (page - 1) * PAGE_SIZE;

        int startPage = Math.max(1, page - 2);
        int endPage = Math.min(totalPages, startPage + 4);
        if (endPage - startPage < 4) {
            startPage = Math.max(1, endPage - 4);
        }

        List<Map<String, Object>> orders = showAll
                ? dao.getAllOrdersSorted(typeFilter, statusFilter, sort, dir)
                : dao.getOrdersPaged(typeFilter, statusFilter, offset, PAGE_SIZE, sort, dir);
        String msgCode = trimOrEmpty(request.getParameter("msg"));
        String msgVi = msgCode.isEmpty() ? "" : MESSAGES_VI.getOrDefault(msgCode, "");
        String msgEn = msgCode.isEmpty() ? "" : MESSAGES_EN.getOrDefault(msgCode, "");
        if ("ok_cleanup".equals(msgCode)) {
            int delB = parseNonNegInt(request.getParameter("delB"));
            int delC = parseNonNegInt(request.getParameter("delC"));
            if (delB + delC == 0) {
                msgVi = "Không có đơn đặt vé hoặc combo nào của Admin để dọn dẹp.";
                msgEn = "No Admin ticket or combo orders found to clean up.";
            } else {
                msgVi = "Đã dọn dẹp lịch sử Admin: xóa " + delB + " đơn vé và " + delC + " đơn combo của Admin.";
                msgEn = "Admin history cleaned: removed " + delB + " ticket orders and " + delC + " combo orders placed by Admin.";
            }
        }

        request.setAttribute("activeAdminPage", "bookings");
        request.setAttribute("orders", orders);
        request.setAttribute("cleanableCount", dao.countCleanableHistory());
        request.setAttribute("typeFilter", typeFilter);
        request.setAttribute("statusFilter", statusFilter);
        request.setAttribute("sort", sort);
        request.setAttribute("dir", dir);
        request.setAttribute("showAll", showAll);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("messageVi", msgVi);
        request.setAttribute("messageEn", msgEn);
        request.setAttribute("msgIsError", msgCode.startsWith("err_"));

        request.getRequestDispatcher("/WEB-INF/views/admin/bookings.jsp").forward(request, response);
    }

    private static int parseNonNegInt(String raw) {
        if (raw == null || raw.isBlank()) return 0;
        try {
            return Math.max(0, Integer.parseInt(raw.trim()));
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = trimOrEmpty(request.getParameter("action"));
        String orderType = trimOrEmpty(request.getParameter("orderType"));
        String typeFilter = normalizeType(request.getParameter("type"));
        String statusFilter = normalizeStatus(request.getParameter("status"));
        String pageParam = trimOrEmpty(request.getParameter("page"));
        String sortParam = trimOrEmpty(request.getParameter("sort"));
        String dirParam = trimOrEmpty(request.getParameter("dir"));
        String showAllParam = trimOrEmpty(request.getParameter("showAll"));

        if ("cleanup".equals(action)) {
            int[] res = dao.cleanupHistory();
            String redirectUrl = request.getContextPath() + "/admin/bookings?type=" + typeFilter
                    + "&status=" + statusFilter
                    + (sortParam.isEmpty() ? "" : "&sort=" + sortParam)
                    + (dirParam.isEmpty() ? "" : "&dir=" + dirParam)
                    + ("1".equals(showAllParam) ? "&showAll=1" : "")
                    + "&msg=ok_cleanup&delB=" + res[0] + "&delC=" + res[1];
            response.sendRedirect(redirectUrl);
            return;
        }

        String code;
        try {
            int orderId = Integer.parseInt(trimOrEmpty(request.getParameter("orderId")));
            if (!"cancel".equals(action)) {
                code = "err_invalid";
            } else if ("FNB".equals(orderType)) {
                code = cancelComboOrder(orderId);
            } else {
                code = cancelTicketBooking(orderId);
            }
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }

        String redirectUrl = request.getContextPath() + "/admin/bookings?type=" + typeFilter
                + "&status=" + statusFilter
                + (pageParam.isEmpty() ? "" : "&page=" + pageParam)
                + (sortParam.isEmpty() ? "" : "&sort=" + sortParam)
                + (dirParam.isEmpty() ? "" : "&dir=" + dirParam)
                + ("1".equals(showAllParam) ? "&showAll=1" : "")
                + "&msg=" + code;
        response.sendRedirect(redirectUrl);
    }

    private String cancelTicketBooking(int bookingId) {
        Map<String, Object> info = dao.findBookingStatus(bookingId);
        if (info == null) return "err_invalid";
        if ("CANCELLED".equals(info.get("paymentStatus"))) return "err_already";
        if (Boolean.TRUE.equals(info.get("isDone"))) return "err_done";
        return dao.cancelBooking(bookingId) ? "ok_cancel" : "err_fail";
    }

    private String cancelComboOrder(int comboOrderId) {
        Map<String, Object> info = dao.findComboOrderStatus(comboOrderId);
        if (info == null) return "err_invalid";
        if ("CANCELLED".equals(info.get("paymentStatus"))) return "err_already";
        if (Boolean.TRUE.equals(info.get("isDone"))) return "err_done";
        return dao.cancelComboOrder(comboOrderId) ? "ok_cancel" : "err_fail";
    }

    private static String normalizeType(String raw) {
        String v = trimOrEmpty(raw).toUpperCase();
        return ("TICKET".equals(v) || "FNB".equals(v)) ? v : "ALL";
    }

    private static String normalizeStatus(String raw) {
        String v = trimOrEmpty(raw).toUpperCase();
        return ("PENDING".equals(v) || "PAID".equals(v) || "CANCELLED".equals(v)) ? v : "ALL";
    }
}
