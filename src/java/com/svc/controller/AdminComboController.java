package com.svc.controller;

import com.svc.dao.AdminComboDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Map;
import java.util.regex.Pattern;

@WebServlet(name = "AdminComboController", urlPatterns = {"/admin/combos"})
public class AdminComboController extends HttpServlet {

    private static final Pattern HTTP_URL_PATTERN = Pattern.compile("^https?://.+", Pattern.CASE_INSENSITIVE);
    private static final Pattern YOUTUBE_HOST_PATTERN = Pattern.compile(
            "^https?://(www\\.|m\\.)?(youtube\\.com|youtu\\.be)(/.*)?$", Pattern.CASE_INSENSITIVE);

    private final AdminComboDAO dao = new AdminComboDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_add", "Đã thêm combo bắp nước mới.",
            "ok_edit", "Đã cập nhật thông tin combo.",
            "ok_toggle", "Đã thay đổi trạng thái combo.",
            "ok_delete", "Đã xóa combo.",
            "err_dup", "Mã combo này đã tồn tại.",
            "err_in_use", "Không thể xóa: combo đã xuất hiện trong đơn hàng, hãy dùng nút Tạm ẩn.",
            "err_url", "Image URL phải là link ảnh http(s):// hợp lệ (không dùng link YouTube).",
            "err_invalid", "Dữ liệu không hợp lệ (kiểm tra mã, tên, giá >= 0).",
            "err_fail", "Thao tác thất bại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_add", "Combo added successfully.",
            "ok_edit", "Combo updated successfully.",
            "ok_toggle", "Combo status updated.",
            "ok_delete", "Combo deleted.",
            "err_dup", "Combo code already exists.",
            "err_in_use", "Cannot delete: combo is referenced in orders, please hide/disable it instead.",
            "err_url", "Image URL must be a valid http(s):// image link (no YouTube URLs).",
            "err_invalid", "Invalid input (check code, name, price >= 0).",
            "err_fail", "Operation failed."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = trimOrEmpty(request.getParameter("msg"));
        request.setAttribute("activeAdminPage", "combos");
        request.setAttribute("combos", dao.getAllCombos());
        request.setAttribute("messageVi", code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/combos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = trimOrEmpty(request.getParameter("action"));
        String code;

        try {
            if ("add".equals(action) || "edit".equals(action)) {
                String comboCode = trimOrEmpty(request.getParameter("comboCode")).toUpperCase();
                String comboName = trimOrEmpty(request.getParameter("comboName"));
                String comboNameEn = trimOrEmpty(request.getParameter("comboNameEn"));
                String desc = trimOrEmpty(request.getParameter("description"));
                String descEn = trimOrEmpty(request.getParameter("descriptionEn"));
                BigDecimal price = new BigDecimal(trimOrEmpty(request.getParameter("price")));
                String imageUrl = trimOrEmpty(request.getParameter("imageUrl"));
                String badgeText = trimOrEmpty(request.getParameter("badgeText"));

                if (comboCode.isEmpty() || comboName.isEmpty() || price.signum() < 0) {
                    code = "err_invalid";
                } else if (!imageUrl.isEmpty() && (!HTTP_URL_PATTERN.matcher(imageUrl).matches()
                        || YOUTUBE_HOST_PATTERN.matcher(imageUrl).matches())) {
                    code = "err_url";
                } else if ("add".equals(action)) {
                    int res = dao.insertCombo(comboCode, comboName, comboNameEn, desc, descEn, price, imageUrl, badgeText);
                    code = res == -2 ? "err_dup" : (res > 0 ? "ok_add" : "err_fail");
                } else {
                    int comboId = Integer.parseInt(trimOrEmpty(request.getParameter("comboId")));
                    int res = dao.updateCombo(comboId, comboCode, comboName, comboNameEn, desc, descEn, price, imageUrl, badgeText);
                    code = res == -2 ? "err_dup" : (res > 0 ? "ok_edit" : "err_fail");
                }
            } else if ("toggle".equals(action)) {
                int comboId = Integer.parseInt(trimOrEmpty(request.getParameter("comboId")));
                code = dao.toggleComboStatus(comboId) ? "ok_toggle" : "err_fail";
            } else if ("delete".equals(action)) {
                int comboId = Integer.parseInt(trimOrEmpty(request.getParameter("comboId")));
                if (dao.countUsage(comboId) > 0) {
                    code = "err_in_use";
                } else {
                    code = dao.deleteCombo(comboId) ? "ok_delete" : "err_fail";
                }
            } else {
                code = "err_invalid";
            }
        } catch (RuntimeException e) {
            code = "err_invalid";
        }

        response.sendRedirect(request.getContextPath() + "/admin/combos?msg=" + code);
    }
}
