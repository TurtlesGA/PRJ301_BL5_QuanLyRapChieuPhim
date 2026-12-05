package com.svc.controller;

import com.svc.dao.TransactionDAO;
import com.svc.dao.UserDAO;
import com.svc.model.User;
import com.svc.util.JsonUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.regex.Pattern;

@WebServlet(name = "AccountController", urlPatterns = {
    "/account",
    "/account/update-profile",
    "/account/change-email",
    "/account/change-phone",
    "/account/change-password",
    "/account/forgot-password"
})
public class AccountController extends HttpServlet {

    private static final String DEFAULT_OTP = "123456";
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[0-9]{9,15}$");

    private final UserDAO userDAO = new UserDAO();
    private final TransactionDAO transactionDAO = new TransactionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User sessionUser = session != null ? (User) session.getAttribute("currentUser") : null;
        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }

        User freshUser = userDAO.getUserById(sessionUser.getUserId());
        if (freshUser == null) {
            session.invalidate();
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
            return;
        }
        session.setAttribute("currentUser", freshUser);

        String tab = request.getParameter("tab");
        if (!"transactions".equals(tab)) {
            tab = "profile";
        }

        request.setAttribute("accountUser", freshUser);
        request.setAttribute("activeAccountTab", tab);
        request.setAttribute("transactions", transactionDAO.getTransactionsByUserId(freshUser.getUserId()));
        request.getRequestDispatcher("/WEB-INF/views/account.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User sessionUser = session != null ? (User) session.getAttribute("currentUser") : null;
        if (sessionUser == null) {
            JsonUtil.writeJson(response, 401,
                    "{\"success\":false,\"message\":\"Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại!\"}");
            return;
        }

        String path = request.getServletPath();
        switch (path) {
            case "/account/update-profile" -> handleUpdateFullName(request, response, session, sessionUser);
            case "/account/change-email" -> handleChangeEmail(request, response, session, sessionUser);
            case "/account/change-phone" -> handleChangePhone(request, response, session, sessionUser);
            case "/account/change-password" -> handleChangePassword(request, response, session, sessionUser);
            case "/account/forgot-password" -> handleForgotPassword(request, response, session, sessionUser);
            default -> JsonUtil.writeJson(response, 404, "{\"success\":false,\"message\":\"Not found\"}");
        }
    }

    private void handleUpdateFullName(HttpServletRequest request, HttpServletResponse response,
            HttpSession session, User sessionUser) throws IOException {
        String fullName = trimOrEmpty(request.getParameter("fullName"));
        if (fullName.isEmpty()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Thông tin bắt buộc phải có! Không được để trống Họ và tên.\"}");
            return;
        }
        if (!userDAO.updateFullName(sessionUser.getUserId(), fullName)) {
            JsonUtil.writeJson(response, 500,
                    "{\"success\":false,\"message\":\"Không thể cập nhật Họ và tên lúc này!\"}");
            return;
        }
        User refreshed = userDAO.getUserById(sessionUser.getUserId());
        session.setAttribute("currentUser", refreshed);
        String json = String.format(
                "{\"success\":true,\"message\":\"Cập nhật Họ và tên thành công!\",\"fullName\":\"%s\"}",
                JsonUtil.escape(refreshed.getFullName())
        );
        JsonUtil.writeJson(response, 200, json);
    }

    private void handleChangeEmail(HttpServletRequest request, HttpServletResponse response,
            HttpSession session, User sessionUser) throws IOException {
        String currentEmail = trimOrEmpty(request.getParameter("currentEmail"));
        String newEmail = trimOrEmpty(request.getParameter("newEmail"));
        String confirmEmail = trimOrEmpty(request.getParameter("confirmEmail"));

        if (currentEmail.isEmpty() || newEmail.isEmpty() || confirmEmail.isEmpty()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Thông tin bắt buộc phải có! Vui lòng nhập đầy đủ Email hiện tại, Email mới và Xác nhận Email mới.\"}");
            return;
        }

        User dbUser = userDAO.getUserById(sessionUser.getUserId());
        if (dbUser == null || !dbUser.getEmail().equalsIgnoreCase(currentEmail)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Email hiện tại không chính xác!\"}");
            return;
        }
        if (!EMAIL_PATTERN.matcher(newEmail).matches()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Định dạng Email mới không hợp lệ!\"}");
            return;
        }
        if (newEmail.equalsIgnoreCase(dbUser.getEmail())) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Email mới không được trùng với Email hiện tại!\"}");
            return;
        }
        if (!newEmail.equalsIgnoreCase(confirmEmail)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Xác nhận Email mới không khớp!\"}");
            return;
        }
        if (userDAO.existsByEmailExcludingUser(newEmail, dbUser.getUserId())) {
            JsonUtil.writeJson(response, 409,
                    "{\"success\":false,\"message\":\"Email này đã được tài khoản khác sử dụng!\"}");
            return;
        }

        if (!userDAO.updateEmail(dbUser.getUserId(), newEmail)) {
            JsonUtil.writeJson(response, 500,
                    "{\"success\":false,\"message\":\"Không thể cập nhật Email lúc này!\"}");
            return;
        }

        User refreshed = userDAO.getUserById(dbUser.getUserId());
        session.setAttribute("currentUser", refreshed);
        String json = String.format(
                "{\"success\":true,\"message\":\"Cập nhật Email thành công!\",\"maskedEmail\":\"%s\"}",
                JsonUtil.escape(refreshed.getMaskedEmail())
        );
        JsonUtil.writeJson(response, 200, json);
    }

    private void handleChangePhone(HttpServletRequest request, HttpServletResponse response,
            HttpSession session, User sessionUser) throws IOException {
        String currentPhone = trimOrEmpty(request.getParameter("currentPhone"));
        String newPhone = trimOrEmpty(request.getParameter("newPhone"));
        String confirmPhone = trimOrEmpty(request.getParameter("confirmPhone"));

        if (currentPhone.isEmpty() || newPhone.isEmpty() || confirmPhone.isEmpty()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Thông tin bắt buộc phải có! Vui lòng nhập đầy đủ Số điện thoại hiện tại, Số mới và Xác nhận số mới.\"}");
            return;
        }

        User dbUser = userDAO.getUserById(sessionUser.getUserId());
        String existingPhone = dbUser != null && dbUser.getPhone() != null ? dbUser.getPhone().trim() : "";
        if (!existingPhone.isEmpty() && !existingPhone.equals(currentPhone)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Số điện thoại hiện tại không chính xác!\"}");
            return;
        }
        if (!PHONE_PATTERN.matcher(newPhone).matches()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Số điện thoại mới phải gồm từ 9 đến 15 chữ số!\"}");
            return;
        }
        if (!existingPhone.isEmpty() && newPhone.equals(existingPhone)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Số điện thoại mới không được trùng với Số điện thoại hiện tại!\"}");
            return;
        }
        if (!newPhone.equals(confirmPhone)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Xác nhận số điện thoại mới không khớp!\"}");
            return;
        }

        if (!userDAO.updatePhone(sessionUser.getUserId(), newPhone)) {
            JsonUtil.writeJson(response, 500,
                    "{\"success\":false,\"message\":\"Không thể cập nhật Số điện thoại lúc này!\"}");
            return;
        }

        User refreshed = userDAO.getUserById(sessionUser.getUserId());
        session.setAttribute("currentUser", refreshed);
        String json = String.format(
                "{\"success\":true,\"message\":\"Cập nhật Số điện thoại thành công!\",\"maskedPhone\":\"%s\"}",
                JsonUtil.escape(refreshed.getMaskedPhone())
        );
        JsonUtil.writeJson(response, 200, json);
    }

    private void handleChangePassword(HttpServletRequest request, HttpServletResponse response,
            HttpSession session, User sessionUser) throws IOException {
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (currentPassword == null || currentPassword.isEmpty()
                || newPassword == null || newPassword.isEmpty()
                || confirmPassword == null || confirmPassword.isEmpty()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Thông tin bắt buộc phải có! Vui lòng nhập đầy đủ các trường mật khẩu.\"}");
            return;
        }

        User dbUser = userDAO.getUserById(sessionUser.getUserId());
        if (dbUser == null || !dbUser.getPassword().equals(currentPassword)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Mật khẩu hiện tại không chính xác!\"}");
            return;
        }
        if (newPassword.length() < 6) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Mật khẩu mới phải có ít nhất 6 ký tự!\"}");
            return;
        }
        if (newPassword.equals(dbUser.getPassword())) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Mật khẩu mới không được trùng với Mật khẩu hiện tại!\"}");
            return;
        }
        if (!newPassword.equals(confirmPassword)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Xác nhận mật khẩu mới không khớp!\"}");
            return;
        }

        if (!userDAO.updatePassword(dbUser.getUserId(), newPassword)) {
            JsonUtil.writeJson(response, 500,
                    "{\"success\":false,\"message\":\"Không thể đổi mật khẩu lúc này!\"}");
            return;
        }

        session.invalidate();
        JsonUtil.writeJson(response, 200,
                "{\"success\":true,\"logout\":true,\"message\":\"Đổi mật khẩu thành công! Vui lòng đăng nhập lại với mật khẩu mới.\"}");
    }

    private void handleForgotPassword(HttpServletRequest request, HttpServletResponse response,
            HttpSession session, User sessionUser) throws IOException {
        String step = trimOrEmpty(request.getParameter("step"));

        if ("reset".equals(step)) {
            session.removeAttribute("accResetEmail");
            session.removeAttribute("accResetOtp");
            JsonUtil.writeJson(response, 200, "{\"success\":true,\"step\":1}");
            return;
        }

        if ("1".equals(step)) {
            String email = trimOrEmpty(request.getParameter("email"));
            if (email.isEmpty()) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Thông tin bắt buộc phải có! Vui lòng nhập địa chỉ email.\"}");
                return;
            }
            if (!EMAIL_PATTERN.matcher(email).matches()) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Định dạng Email không hợp lệ!\"}");
                return;
            }
            User targetUser = userDAO.getUserByEmail(email);
            if (targetUser == null) {
                JsonUtil.writeJson(response, 404,
                        "{\"success\":false,\"message\":\"Email này chưa được đăng ký trong hệ thống!\"}");
                return;
            }
            if (targetUser.getUserId() != sessionUser.getUserId()) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Email không khớp với tài khoản đang đăng nhập!\"}");
                return;
            }

            session.setAttribute("accResetEmail", targetUser.getEmail());
            session.setAttribute("accResetOtp", DEFAULT_OTP);
            String json = String.format(
                    "{\"success\":true,\"step\":2,\"email\":\"%s\",\"otp\":\"%s\"}",
                    JsonUtil.escape(targetUser.getEmail()),
                    DEFAULT_OTP
            );
            JsonUtil.writeJson(response, 200, json);
            return;
        }

        if ("2".equals(step)) {
            String resetEmail = (String) session.getAttribute("accResetEmail");
            String sessionOtp = (String) session.getAttribute("accResetOtp");
            if (resetEmail == null || sessionOtp == null) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"step\":1,\"message\":\"Phiên OTP đã hết hạn. Vui lòng nhập lại email!\"}");
                return;
            }

            String otp = trimOrEmpty(request.getParameter("otp"));
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (otp.isEmpty() || newPassword == null || newPassword.isEmpty()
                    || confirmPassword == null || confirmPassword.isEmpty()) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Thông tin bắt buộc phải có! Vui lòng điền đầy đủ OTP và mật khẩu mới.\"}");
                return;
            }
            if (!sessionOtp.equals(otp)) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Mã xác thực OTP không chính xác!\"}");
                return;
            }
            if (newPassword.length() < 6) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Mật khẩu mới phải có ít nhất 6 ký tự!\"}");
                return;
            }
            if (!newPassword.equals(confirmPassword)) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Xác nhận mật khẩu mới không khớp!\"}");
                return;
            }
            User targetUser = userDAO.getUserByEmail(resetEmail);
            if (targetUser != null && newPassword.equals(targetUser.getPassword())) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Mật khẩu mới không được trùng với Mật khẩu hiện tại!\"}");
                return;
            }

            if (!userDAO.resetPasswordByEmail(resetEmail, newPassword)) {
                JsonUtil.writeJson(response, 500,
                        "{\"success\":false,\"message\":\"Đã xảy ra lỗi khi đặt lại mật khẩu!\"}");
                return;
            }

            session.invalidate();
            JsonUtil.writeJson(response, 200,
                    "{\"success\":true,\"logout\":true,\"message\":\"Đặt lại mật khẩu thành công! Vui lòng đăng nhập lại với mật khẩu mới.\"}");
            return;
        }

        JsonUtil.writeJson(response, 400, "{\"success\":false,\"message\":\"Yêu cầu không hợp lệ!\"}");
    }

    private static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    }
}
