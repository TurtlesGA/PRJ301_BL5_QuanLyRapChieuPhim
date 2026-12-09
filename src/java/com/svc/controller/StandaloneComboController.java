package com.svc.controller;

import com.svc.dao.ComboDAO;
import com.svc.dao.ComboOrderDAO;
import com.svc.model.BookingComboItem;
import com.svc.model.ComboOrder;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import java.util.Set;

@WebServlet(name = "StandaloneComboController", urlPatterns = {
    "/combos",
    "/combos/checkout",
    "/combos/qr",
    "/combos/confirm",
    "/combos/cancel",
    "/combos/result",
    "/combos/pdf"
})
public class StandaloneComboController extends HttpServlet {

    private static final int MAX_QTY_PER_COMBO = 8;
    private static final Set<String> ALLOWED_METHODS = Set.of("VietQR", "VNPAY", "Viettel Money", "MoMo");

    private final ComboDAO comboDAO = new ComboDAO();
    private final ComboOrderDAO comboOrderDAO = new ComboOrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        if ("/combos".equals(path)) {
            request.setAttribute("combos", comboDAO.getActiveCombos());
            request.getRequestDispatcher("/WEB-INF/views/booking/standalone-combos.jsp").forward(request, response);
            return;
        }

        User user = requireLogin(request, response);
        if (user == null) {
            return;
        }

        switch (path) {
            case "/combos/qr" -> forwardOrderView(request, response, user, "PENDING", "/WEB-INF/views/booking/combo-qr.jsp");
            case "/combos/result" -> forwardOrderView(request, response, user, null, "/WEB-INF/views/booking/combo-result.jsp");
            case "/combos/pdf" -> forwardOrderView(request, response, user, "PAID", "/WEB-INF/views/booking/combo-pdf.jsp");
            default -> response.sendRedirect(request.getContextPath() + "/combos");
        }
    }

    private void forwardOrderView(HttpServletRequest request, HttpServletResponse response,
            User user, String requiredStatus, String viewPath) throws ServletException, IOException {
        String code = request.getParameter("code");
        ComboOrder order = comboOrderDAO.getOrderByCode(code, user.getUserId());
        if (order == null || (requiredStatus != null && !requiredStatus.equals(order.getPaymentStatus()))) {
            response.sendRedirect(request.getContextPath() + "/account?tab=transactions");
            return;
        }
        request.setAttribute("comboOrder", order);
        request.getRequestDispatcher(viewPath).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = requireLogin(request, response);
        if (user == null) {
            return;
        }

        String path = request.getServletPath();
        switch (path) {
            case "/combos/checkout" -> handleCheckout(request, response);
            case "/combos/qr" -> handleCreateQr(request, response, user);
            case "/combos/confirm" -> handleUpdateStatus(request, response, user, "PAID");
            case "/combos/cancel" -> handleUpdateStatus(request, response, user, "CANCELLED");
            default -> response.sendRedirect(request.getContextPath() + "/combos");
        }
    }

    private void handleCheckout(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Map<Integer, Integer> qtyMap = ComboDAO.parseComboData(request.getParameter("comboData"), MAX_QTY_PER_COMBO);
        List<BookingComboItem> items = comboDAO.buildComboItems(qtyMap, MAX_QTY_PER_COMBO);
        if (items.isEmpty()) {
            request.setAttribute("comboError", "Vui lòng chọn ít nhất 1 combo hoặc món bắp nước.");
            request.setAttribute("combos", comboDAO.getActiveCombos());
            request.getRequestDispatcher("/WEB-INF/views/booking/standalone-combos.jsp").forward(request, response);
            return;
        }
        BigDecimal total = BigDecimal.ZERO;
        StringBuilder normalized = new StringBuilder();
        for (int i = 0; i < items.size(); i++) {
            BookingComboItem it = items.get(i);
            total = total.add(it.getSubtotal());
            if (i > 0) normalized.append(',');
            normalized.append(it.getCombo().getComboId()).append(':').append(it.getQuantity());
        }
        request.setAttribute("selectedCombos", items);
        request.setAttribute("comboData", normalized.toString());
        request.setAttribute("totalAmount", total);
        request.getRequestDispatcher("/WEB-INF/views/booking/standalone-combo-checkout.jsp").forward(request, response);
    }

    private void handleCreateQr(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        Map<Integer, Integer> qtyMap = ComboDAO.parseComboData(request.getParameter("comboData"), MAX_QTY_PER_COMBO);
        String paymentMethod = request.getParameter("paymentMethod");
        String agreeTerms = request.getParameter("agreeTerms");

        if (qtyMap.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/combos");
            return;
        }
        if (paymentMethod == null || !ALLOWED_METHODS.contains(paymentMethod)) {
            request.setAttribute("checkoutError", "Vui lòng chọn phương thức thanh toán hợp lệ.");
            handleCheckout(request, response);
            return;
        }
        if (!"on".equalsIgnoreCase(agreeTerms) && !"true".equalsIgnoreCase(agreeTerms)) {
            request.setAttribute("checkoutError", "Vui lòng đồng ý Chính sách thanh toán và Điều khoản giao dịch.");
            handleCheckout(request, response);
            return;
        }

        try {
            ComboOrder order = comboOrderDAO.createPendingOrder(user.getUserId(), qtyMap, paymentMethod);
            if (order == null) {
                response.sendRedirect(request.getContextPath() + "/combos");
                return;
            }
            request.setAttribute("comboOrder", order);
            request.getRequestDispatcher("/WEB-INF/views/booking/combo-qr.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("checkoutError", "Không thể khởi tạo đơn bắp nước lúc này.");
            handleCheckout(request, response);
        }
    }

    private void handleUpdateStatus(HttpServletRequest request, HttpServletResponse response, User user, String status)
            throws IOException {
        String orderCode = request.getParameter("orderCode");
        comboOrderDAO.updateOrderStatus(orderCode, user.getUserId(), status);
        String redirect = request.getParameter("redirect");
        if ("tickets".equals(redirect)) {
            response.sendRedirect(request.getContextPath() + "/account?tab=tickets");
            return;
        }
        if ("transactions".equals(redirect)) {
            response.sendRedirect(request.getContextPath() + "/account?tab=transactions");
            return;
        }
        response.sendRedirect(request.getContextPath() + "/combos/result?code=" + (orderCode != null ? orderCode : ""));
    }

    private User requireLogin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301?openLogin=1");
            return null;
        }
        return user;
    }
}
