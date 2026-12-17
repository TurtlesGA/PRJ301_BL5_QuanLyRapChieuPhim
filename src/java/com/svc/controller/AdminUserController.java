package com.svc.controller;

import com.svc.dao.AdminUserDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import com.svc.dao.UserDAO;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;

@WebServlet(name = "AdminUserController", urlPatterns = {"/admin/users", "/admin/user-edit"})
public class AdminUserController extends HttpServlet {

    private static final int PAGE_SIZE = 10;
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[0-9]{9,15}$");

    private final AdminUserDAO dao = new AdminUserDAO();
    private final UserDAO userDAO = new UserDAO();

    private static final Map<String, String> MESSAGES_VI = Map.ofEntries(
            Map.entry("ok_create", "Đã thêm người dùng mới thành công."),
            Map.entry("ok_edit", "Đã cập nhật thông tin người dùng."),
            Map.entry("ok_status", "Đã cập nhật trạng thái tài khoản."),
            Map.entry("ok_delete", "Đã xóa tài khoản thành công."),
            Map.entry("err_self", "Không thể thực hiện thao tác này với chính tài khoản của bạn."),
            Map.entry("err_has_orders", "Không thể xóa: tài khoản đã có giao dịch vé hoặc combo. Hãy khóa tài khoản thay vì xóa."),
            Map.entry("err_dup_user", "Tên đăng nhập đã tồn tại."),
            Map.entry("err_dup_email", "Email này đã được sử dụng bởi tài khoản khác."),
            Map.entry("err_dup_phone", "Số điện thoại này đã được sử dụng bởi tài khoản khác."),
            Map.entry("err_invalid", "Dữ liệu không hợp lệ. Vui lòng kiểm tra lại."),
            Map.entry("err_fail", "Thao tác thất bại. Vui lòng thử lại.")
    );

    private static final Map<String, String> MESSAGES_EN = Map.ofEntries(
            Map.entry("ok_create", "User created successfully."),
            Map.entry("ok_edit", "User details updated successfully."),
            Map.entry("ok_status", "Account status updated."),
            Map.entry("ok_delete", "Account deleted successfully."),
            Map.entry("err_self", "You cannot perform this action on your own account."),
            Map.entry("err_has_orders", "Cannot delete: user has ticket or combo orders. Lock the account instead."),
            Map.entry("err_dup_user", "Username already exists."),
            Map.entry("err_dup_email", "Email is already used by another account."),
            Map.entry("err_dup_phone", "Phone number is already used by another account."),
            Map.entry("err_invalid", "Invalid input data. Please check and try again."),
            Map.entry("err_fail", "Operation failed. Please try again.")
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User admin = currentAdmin(request);
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301?openLogin=1");
            return;
        }

        String path = request.getServletPath();
        request.setAttribute("activeAdminPage", "users");

        if ("/admin/user-edit".equals(path)) {
            String idParam = request.getParameter("id");
            User targetUser = null;
            if (idParam != null && !idParam.isBlank()) {
                try {
                    targetUser = dao.findById(Integer.parseInt(idParam.trim()));
                } catch (NumberFormatException ignored) {
                    targetUser = null;
                }
                if (targetUser == null) {
                    response.sendRedirect(request.getContextPath() + "/admin/users?msg=err_invalid");
                    return;
                }
            }
            String msgCode = trimOrEmpty(request.getParameter("msg"));
            request.setAttribute("editUser", targetUser);
            request.setAttribute("currentUserId", admin.getUserId());
            setMessageAttributes(request, msgCode);
            request.getRequestDispatcher("/WEB-INF/views/admin/user-edit.jsp").forward(request, response);
            return;
        }

        String sort = trimOrEmpty(request.getParameter("sort"));
        if (sort.isEmpty()) sort = "id";
        String dir = "desc".equalsIgnoreCase(trimOrEmpty(request.getParameter("dir"))) ? "desc" : "asc";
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

        int totalUsers = dao.countAllUsers();
        int totalPages = Math.max(1, (int) Math.ceil((double) totalUsers / PAGE_SIZE));
        page = Math.min(page, totalPages);
        int offset = (page - 1) * PAGE_SIZE;

        int startPage = Math.max(1, page - 2);
        int endPage = Math.min(totalPages, startPage + 4);
        if (endPage - startPage < 4) {
            startPage = Math.max(1, endPage - 4);
        }

        List<User> users = showAll
                ? dao.getAllUsersSorted(sort, dir)
                : dao.getUsersPaged(offset, PAGE_SIZE, sort, dir);
        String msgCode = trimOrEmpty(request.getParameter("msg"));
        request.setAttribute("users", users);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("sort", sort);
        request.setAttribute("dir", dir);
        request.setAttribute("showAll", showAll);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("currentUserId", admin.getUserId());
        setMessageAttributes(request, msgCode);
        request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User admin = currentAdmin(request);
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301?openLogin=1");
            return;
        }

        String path = request.getServletPath();
        if ("/admin/user-edit".equals(path)) {
            handleSaveUser(request, response, admin);
            return;
        }

        String action = trimOrEmpty(request.getParameter("action"));
        String pageParam = trimOrEmpty(request.getParameter("page"));
        String sortParam = trimOrEmpty(request.getParameter("sort"));
        String dirParam = trimOrEmpty(request.getParameter("dir"));
        String showAllParam = trimOrEmpty(request.getParameter("showAll"));
        String code;
        try {
            int userId = Integer.parseInt(trimOrEmpty(request.getParameter("userId")));
            code = handleListAction(action, userId, admin);
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }
        StringBuilder suffix = new StringBuilder();
        if (!pageParam.isEmpty()) suffix.append("&page=").append(pageParam);
        if (!sortParam.isEmpty()) suffix.append("&sort=").append(sortParam);
        if (!dirParam.isEmpty()) suffix.append("&dir=").append(dirParam);
        if ("1".equals(showAllParam) || "true".equalsIgnoreCase(showAllParam)) suffix.append("&showAll=1");
        response.sendRedirect(request.getContextPath() + "/admin/users?msg=" + code + suffix);
    }

    private String handleListAction(String action, int userId, User admin) {
        boolean isSelf = userId == admin.getUserId();
        if ("toggle".equals(action)) {
            if (isSelf) return "err_self";
            User target = dao.findById(userId);
            if (target == null) return "err_invalid";
            return dao.setStatus(userId, !target.isStatus()) ? "ok_status" : "err_fail";
        }
        if ("delete".equals(action)) {
            if (isSelf) return "err_self";
            if (dao.countDependencies(userId) > 0) return "err_has_orders";
            return dao.deleteUser(userId) ? "ok_delete" : "err_fail";
        }
        return "err_invalid";
    }

    private void handleSaveUser(HttpServletRequest request, HttpServletResponse response, User admin) throws IOException {
        String idRaw = trimOrEmpty(request.getParameter("userId"));
        boolean isEdit = !idRaw.isEmpty();
        int userId = 0;
        if (isEdit) {
            try {
                userId = Integer.parseInt(idRaw);
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/admin/users?msg=err_invalid");
                return;
            }
        }

        String username = trimOrEmpty(request.getParameter("username"));
        String fullName = trimOrEmpty(request.getParameter("fullName"));
        String email = trimOrEmpty(request.getParameter("email")).toLowerCase(Locale.ROOT);
        String phone = trimOrEmpty(request.getParameter("phone")).replaceAll("[\\s.\\-]", "");
        String password = request.getParameter("password");
        String role = trimOrEmpty(request.getParameter("role")).toUpperCase(Locale.ROOT);
        boolean active = "1".equals(request.getParameter("status")) || "true".equalsIgnoreCase(request.getParameter("status"));

        String backEditUrl = request.getContextPath() + "/admin/user-edit" + (isEdit ? "?id=" + userId + "&" : "?");

        if (fullName.isEmpty() || email.isEmpty() || !EMAIL_PATTERN.matcher(email).matches() || !isValidRole(role)) {
            response.sendRedirect(backEditUrl + "msg=err_invalid");
            return;
        }
        if (!phone.isEmpty() && !PHONE_PATTERN.matcher(phone).matches()) {
            response.sendRedirect(backEditUrl + "msg=err_invalid");
            return;
        }

        if (!isEdit) {
            if (username.isEmpty() || password == null || password.length() < 6) {
                response.sendRedirect(backEditUrl + "msg=err_invalid");
                return;
            }
            if (userDAO.existsByUsername(username)) {
                response.sendRedirect(backEditUrl + "msg=err_dup_user");
                return;
            }
            if (userDAO.existsByEmail(email)) {
                response.sendRedirect(backEditUrl + "msg=err_dup_email");
                return;
            }
            if (!phone.isEmpty() && userDAO.existsByPhone(phone)) {
                response.sendRedirect(backEditUrl + "msg=err_dup_phone");
                return;
            }

            User u = new User();
            u.setUsername(username);
            u.setFullName(fullName);
            u.setEmail(email);
            u.setPhone(phone);
            u.setPassword(password);
            u.setRole(role);
            u.setStatus(active);

            boolean ok = dao.createUser(u);
            response.sendRedirect(request.getContextPath() + "/admin/users?msg=" + (ok ? "ok_create" : "err_fail"));
            return;
        }

        User existing = dao.findById(userId);
        if (existing == null) {
            response.sendRedirect(request.getContextPath() + "/admin/users?msg=err_invalid");
            return;
        }
        if (userId == admin.getUserId() && (!"ADMIN".equals(role) || !active)) {
            response.sendRedirect(backEditUrl + "msg=err_self");
            return;
        }
        if (userDAO.existsByEmailExcludingUser(email, userId)) {
            response.sendRedirect(backEditUrl + "msg=err_dup_email");
            return;
        }
        if (!phone.isEmpty() && userDAO.existsByPhoneExcludingUser(phone, userId)) {
            response.sendRedirect(backEditUrl + "msg=err_dup_phone");
            return;
        }

        boolean updatePassword = password != null && !password.isEmpty();
        if (updatePassword && password.length() < 6) {
            response.sendRedirect(backEditUrl + "msg=err_invalid");
            return;
        }

        existing.setFullName(fullName);
        existing.setEmail(email);
        existing.setPhone(phone);
        existing.setRole(role);
        existing.setStatus(active);
        if (updatePassword) {
            existing.setPassword(password);
        }

        boolean ok = dao.updateUser(existing, updatePassword);
        response.sendRedirect(request.getContextPath() + "/admin/users?msg=" + (ok ? "ok_edit" : "err_fail"));
    }

    private void setMessageAttributes(HttpServletRequest request, String code) {
        if (code.isEmpty()) {
            request.setAttribute("messageVi", "");
            request.setAttribute("messageEn", "");
            request.setAttribute("msgIsError", false);
            return;
        }
        request.setAttribute("messageVi", MESSAGES_VI.getOrDefault(code, ""));
        request.setAttribute("messageEn", MESSAGES_EN.getOrDefault(code, ""));
        request.setAttribute("msgIsError", code.startsWith("err_"));
    }

    private boolean isValidRole(String role) {
        return "ADMIN".equals(role) || "STAFF".equals(role) || "CUSTOMER".equals(role);
    }

    private User currentAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        return (user != null && "ADMIN".equalsIgnoreCase(user.getRole())) ? user : null;
    }
}
