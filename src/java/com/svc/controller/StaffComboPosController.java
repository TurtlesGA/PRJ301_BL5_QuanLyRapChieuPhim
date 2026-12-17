package com.svc.controller;

import com.svc.dao.ComboDAO;
import com.svc.dao.ComboOrderDAO;
import com.svc.model.ComboOrder;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Map;

@WebServlet(name = "StaffComboPosController", urlPatterns = {"/staff/combos"})
public class StaffComboPosController extends HttpServlet {

    private static final DateTimeFormatter DMY_FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final int MAX_QTY_PER_COMBO = 8;

    private final ComboDAO comboDAO = new ComboDAO();
    private final ComboOrderDAO comboOrderDAO = new ComboOrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301?openLogin=1");
            return;
        }

        loadPageData(request, user.getUserId());
        request.getRequestDispatcher("/WEB-INF/views/staff/combos.jsp").forward(request, response);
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

        String action = request.getParameter("action");
        String messageVi;
        String messageEn;
        boolean isError = false;
        String orderCode = null;

        if ("cancel".equalsIgnoreCase(action)) {
            String cancelCode = request.getParameter("cancelOrderCode");
            if (comboOrderDAO.cancelCounterComboOrder(user.getUserId(), cancelCode)) {
                messageVi = "Đã hủy đơn bắp nước #" + cancelCode + " thành công.";
                messageEn = "Combo order #" + cancelCode + " cancelled successfully.";
            } else {
                isError = true;
                messageVi = "Không thể hủy đơn bắp nước này.";
                messageEn = "Unable to cancel this combo order.";
            }
        } else {
            Map<Integer, Integer> comboQtyMap = ComboDAO.parseComboData(
                    request.getParameter("comboData"), MAX_QTY_PER_COMBO);
            String paymentMethod = request.getParameter("paymentMethod");

            if (comboQtyMap.isEmpty()) {
                isError = true;
                messageVi = "Vui lòng chọn ít nhất một combo bắp nước.";
                messageEn = "Please select at least one popcorn & drink combo.";
            } else {
                try {
                    ComboOrder created = comboOrderDAO.createCounterComboOrder(
                            user.getUserId(), comboQtyMap, paymentMethod);
                    if (created != null) {
                        orderCode = created.getOrderCode();
                        messageVi = "Bán bắp nước thành công. Mã đơn: #" + orderCode;
                        messageEn = "Combo sale completed. Order code: #" + orderCode;
                    } else {
                        isError = true;
                        messageVi = "Không thể tạo đơn bắp nước, vui lòng thử lại.";
                        messageEn = "Could not create combo order, please try again.";
                    }
                } catch (Exception e) {
                    isError = true;
                    messageVi = "Không thể bán bắp nước: " + e.getMessage();
                    messageEn = "Unable to complete combo sale: " + e.getMessage();
                }
            }
        }

        request.setAttribute("messageVi", messageVi);
        request.setAttribute("messageEn", messageEn);
        request.setAttribute("msgIsError", isError);
        request.setAttribute("orderCode", orderCode);
        loadPageData(request, user.getUserId());
        request.getRequestDispatcher("/WEB-INF/views/staff/combos.jsp").forward(request, response);
    }

    private void loadPageData(HttpServletRequest request, int staffUserId) {
        request.setAttribute("activeAdminPage", "staff_combos");
        request.setAttribute("todayDmy", LocalDate.now().format(DMY_FMT));
        request.setAttribute("activeCombos", comboDAO.getActiveCombos());
        request.setAttribute("shiftData", comboOrderDAO.getTodayCounterComboSales(staffUserId));
    }
}
