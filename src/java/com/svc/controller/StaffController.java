package com.svc.controller;

import com.svc.dao.StaffCheckinDAO;
import static com.svc.util.RequestParamUtil.DMY_FMT;
import static com.svc.util.RequestParamUtil.parseDateOrToday;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.Map;

@WebServlet(name = "StaffController", urlPatterns = {"/staff/checkin"})
public class StaffController extends HttpServlet {

    private final StaffCheckinDAO checkinDAO = new StaffCheckinDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Date filterDate = parseDateOrToday(request.getParameter("filterDate"));
        String filterType = normalizeFilterType(request.getParameter("filterType"));
        attachCheckinList(request, filterDate, filterType);
        request.setAttribute("activeAdminPage", "checkin");
        request.getRequestDispatcher("/WEB-INF/views/staff/checkin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Date filterDate = parseDateOrToday(request.getParameter("filterDate"));
        String filterType = normalizeFilterType(request.getParameter("filterType"));
        String code = normalizeCode(request.getParameter("bookingCode"));
        String action = trimOrEmpty(request.getParameter("action"));

        String messageVi = null;
        String messageEn = null;
        boolean success = false;
        Map<String, Object> info = null;

        if (!"filter".equals(action)) {
            if (code.isEmpty()) {
                messageVi = "Vui lòng nhập hoặc quét mã vé / mã bắp nước.";
                messageEn = "Please enter or scan a ticket / combo order code.";
            } else {
                if ("checkin".equals(action)) {
                    if (checkinDAO.markCheckedIn(code)) {
                        success = true;
                        messageVi = "Đã xác nhận khách vào rạp thành công.";
                        messageEn = "Ticket checked in successfully.";
                    } else {
                        messageVi = "Không thể xác nhận: vé chưa thanh toán hoặc đã được soát trước đó.";
                        messageEn = "Cannot check in: ticket is unpaid or already checked in.";
                    }
                } else if ("pickup".equals(action)) {
                    if (checkinDAO.markComboOrderPickedUp(code)) {
                        success = true;
                        messageVi = "Đã xác nhận giao bắp nước thành công.";
                        messageEn = "Combo order marked as picked up.";
                    } else {
                        messageVi = "Không thể xác nhận: đơn bắp nước chưa thanh toán hoặc đã giao trước đó.";
                        messageEn = "Cannot confirm: combo order is unpaid or already picked up.";
                    }
                }

                info = checkinDAO.findByBookingCode(code);
                if (info == null) {
                    info = checkinDAO.findComboOrderByCode(code);
                }
                if (info == null) {
                    success = false;
                    messageVi = "Không tìm thấy vé hoặc đơn bắp nước với mã này.";
                    messageEn = "No ticket or combo order found with this code.";
                }
            }
        }

        attachCheckinList(request, filterDate, filterType);
        request.setAttribute("activeAdminPage", "checkin");
        request.setAttribute("bookingCode", code);
        request.setAttribute("messageVi", messageVi);
        request.setAttribute("messageEn", messageEn);
        request.setAttribute("msgIsError", messageVi != null && !success);
        request.setAttribute("success", success);
        request.setAttribute("info", info);
        request.getRequestDispatcher("/WEB-INF/views/staff/checkin.jsp").forward(request, response);
    }

    private void attachCheckinList(HttpServletRequest request, Date filterDate, String filterType) {
        request.setAttribute("checkinDate", filterDate.toString());
        request.setAttribute("checkinDateDmy", filterDate.toLocalDate().format(DMY_FMT));
        request.setAttribute("filterType", filterType);
        request.setAttribute("checkinList", checkinDAO.listCheckinItemsByDate(filterDate, filterType));
    }

    private static String normalizeFilterType(String raw) {
        String upper = trimOrEmpty(raw).toUpperCase();
        if ("BOOKING".equals(upper) || "COMBO_ORDER".equals(upper)) {
            return upper;
        }
        return "ALL";
    }

    private static String normalizeCode(String value) {
        if (value == null) return "";
        String cleaned = value.trim().toUpperCase();
        cleaned = cleaned.replaceFirst("^(?:#|SVC-TICKET-|SVC-COMBO-)+", "");
        return cleaned.trim();
    }
}
