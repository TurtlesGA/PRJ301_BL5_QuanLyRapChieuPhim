package com.svc.controller;

import com.svc.dao.ComboDAO;
import com.svc.dao.PosDAO;
import com.svc.model.Showtime;
import com.svc.model.User;
import com.svc.service.PricingService;
import static com.svc.util.RequestParamUtil.DMY_FMT;
import static com.svc.util.RequestParamUtil.parseDateOrToday;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.Map;

@WebServlet(name = "StaffPosController", urlPatterns = {"/staff/pos"})
public class StaffPosController extends HttpServlet {

    private final PosDAO posDAO = new PosDAO();
    private final ComboDAO comboDAO = new ComboDAO();
    private final PricingService pricingService = new PricingService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        Date date = parseDateOrToday(request.getParameter("date"));
        request.setAttribute("activeAdminPage", "pos");
        request.setAttribute("showDate", date.toString());
        request.setAttribute("showDateDmy", date.toLocalDate().format(DMY_FMT));
        request.setAttribute("todayDmy", LocalDate.now().format(DMY_FMT));
        request.setAttribute("showtimes", posDAO.getOpenShowtimes(date));
        request.setAttribute("activeCombos", comboDAO.getActiveCombos());
        if (user != null) {
            request.setAttribute("shiftData", posDAO.getTodayShiftSales(user.getUserId()));
        }

        String showParam = request.getParameter("showtimeId");
        if (showParam != null && !showParam.isBlank()) {
            try {
                int showtimeId = Integer.parseInt(showParam.trim());
                loadShowtimeDetails(request, showtimeId);
            } catch (NumberFormatException ignored) {
            }
        }
        request.getRequestDispatcher("/WEB-INF/views/staff/pos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301?openLogin=1");
            return;
        }

        Date date = parseDateOrToday(request.getParameter("date"));
        request.setAttribute("todayDmy", LocalDate.now().format(DMY_FMT));

        String action = request.getParameter("action");
        if ("cancel".equalsIgnoreCase(action)) {
            String cancelCode = request.getParameter("cancelBookingCode");
            boolean cancelled = posDAO.cancelCounterBooking(user.getUserId(), cancelCode);
            request.setAttribute("activeAdminPage", "pos");
            request.setAttribute("showDate", date.toString());
            request.setAttribute("showDateDmy", date.toLocalDate().format(DMY_FMT));
            request.setAttribute("showtimes", posDAO.getOpenShowtimes(date));
            request.setAttribute("activeCombos", comboDAO.getActiveCombos());
            request.setAttribute("shiftData", posDAO.getTodayShiftSales(user.getUserId()));
            if (cancelled) {
                request.setAttribute("messageVi", "Đã hủy vé tại quầy #" + cancelCode + " thành công.");
                request.setAttribute("messageEn", "Counter ticket #" + cancelCode + " cancelled successfully.");
                request.setAttribute("msgIsError", false);
            } else {
                request.setAttribute("messageVi", "Không thể hủy vé: đơn không tồn tại hoặc khách đã soát vé vào rạp.");
                request.setAttribute("messageEn", "Cannot cancel ticket: order not found or already checked in.");
                request.setAttribute("msgIsError", true);
            }
            request.getRequestDispatcher("/WEB-INF/views/staff/pos.jsp").forward(request, response);
            return;
        }

        int showtimeId;
        try {
            showtimeId = Integer.parseInt(request.getParameter("showtimeId"));
        } catch (NumberFormatException e) {
            request.setAttribute("activeAdminPage", "pos");
            request.setAttribute("showDate", date.toString());
            request.setAttribute("showDateDmy", date.toLocalDate().format(DMY_FMT));
            request.setAttribute("showtimes", posDAO.getOpenShowtimes(date));
            request.setAttribute("activeCombos", comboDAO.getActiveCombos());
            request.setAttribute("shiftData", posDAO.getTodayShiftSales(user.getUserId()));
            request.setAttribute("messageVi", "Suất chiếu không hợp lệ.");
            request.setAttribute("messageEn", "Invalid showtime.");
            request.setAttribute("msgIsError", true);
            request.getRequestDispatcher("/WEB-INF/views/staff/pos.jsp").forward(request, response);
            return;
        }

        String[] seatParams = request.getParameterValues("seatIds");
        String audienceType = request.getParameter("audienceType");
        String paymentMethod = request.getParameter("paymentMethod");
        Map<Integer, Integer> comboQtyMap = ComboDAO.parseComboData(request.getParameter("comboData"), 8);

        String messageVi;
        String messageEn;
        boolean isError = false;
        String bookingCode = null;

        if (seatParams == null || seatParams.length == 0) {
            messageVi = "Vui lòng chọn ít nhất một ghế.";
            messageEn = "Please select at least one seat.";
            isError = true;
        } else {
            try {
                int[] seatIds = new int[seatParams.length];
                for (int i = 0; i < seatParams.length; i++) {
                    seatIds[i] = Integer.parseInt(seatParams[i]);
                }
                bookingCode = posDAO.createCounterBooking(
                        user.getUserId(), showtimeId, seatIds, audienceType, comboQtyMap, paymentMethod);
                messageVi = "Bán vé thành công. Mã đơn: #" + bookingCode;
                messageEn = "Ticket sale completed. Order code: #" + bookingCode;
            } catch (PosDAO.PosException ex) {
                isError = true;
                messageVi = ex.getMessageVi();
                messageEn = ex.getMessageEn();
            } catch (Exception e) {
                isError = true;
                messageVi = "Không thể bán vé: " + e.getMessage();
                messageEn = "Unable to complete sale: " + e.getMessage();
            }
        }

        request.setAttribute("activeAdminPage", "pos");
        request.setAttribute("messageVi", messageVi);
        request.setAttribute("messageEn", messageEn);
        request.setAttribute("msgIsError", isError);
        request.setAttribute("bookingCode", bookingCode);
        loadShowtimeDetails(request, showtimeId);
        request.setAttribute("showDate", date.toString());
        request.setAttribute("showDateDmy", date.toLocalDate().format(DMY_FMT));
        request.setAttribute("showtimes", posDAO.getOpenShowtimes(date));
        request.setAttribute("activeCombos", comboDAO.getActiveCombos());
        request.setAttribute("shiftData", posDAO.getTodayShiftSales(user.getUserId()));
        request.getRequestDispatcher("/WEB-INF/views/staff/pos.jsp").forward(request, response);
    }

    private void loadShowtimeDetails(HttpServletRequest request, int showtimeId) {
        request.setAttribute("selectedShowtime", showtimeId);
        request.setAttribute("selectedShowtimeInfo", posDAO.getShowtimeInfo(showtimeId));
        request.setAttribute("seatsByRow", posDAO.getSeatsByRowForShowtime(showtimeId));
        Showtime st = posDAO.getShowtimeEntity(showtimeId);
        if (st != null) {
            request.setAttribute("pricingBreakdown", pricingService.evaluate(st, PricingService.AUDIENCE_STANDARD));
        }
    }
}
