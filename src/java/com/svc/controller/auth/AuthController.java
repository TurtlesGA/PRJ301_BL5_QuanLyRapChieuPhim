package com.svc.controller.auth;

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

@WebServlet(name = "AuthController", urlPatterns = {
    "/auth/login",
    "/auth/register",
    "/auth/forgot-password",
    "/auth/logout"
})
public class AuthController extends HttpServlet {

    private static final String DEFAULT_OTP = "123456";
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("/auth/logout".equals(request.getServletPath())) {
            handleLogout(request, response);
            return;
        }
        response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        switch (path) {
            case "/auth/login" -> handleLogin(request, response);
            case "/auth/register" -> handleRegister(request, response);
            case "/auth/forgot-password" -> handleForgotPassword(request, response);
            case "/auth/logout" -> handleLogout(request, response);
            default -> JsonUtil.writeJson(response, 404, "{\"success\":false,\"message\":\"Not found\"}");
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String identifier = trimOrEmpty(request.getParameter("identifier"));
        String password = request.getParameter("password");

        if (identifier.isEmpty() || password == null || password.isEmpty()) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Vui lòng nhập tên tài khoản/email và mật khẩu!\"}");
            return;
        }

        User user = userDAO.authenticate(identifier, password);
        if (user == null) {
            JsonUtil.writeJson(response, 401,
                    "{\"success\":false,\"message\":\"Tài khoản hoặc mật khẩu không chính xác!\"}");
            return;
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("currentUser", user);

        String json = String.format(
                "{\"success\":true,\"message\":\"Đăng nhập thành công!\",\"user\":{\"username\":\"%s\",\"fullName\":\"%s\",\"email\":\"%s\",\"role\":\"%s\"}}",
                JsonUtil.escape(user.getUsername()),
                JsonUtil.escape(user.getFullName()),
                JsonUtil.escape(user.getEmail()),
                JsonUtil.escape(user.getRole())
        );
        JsonUtil.writeJson(response, 200, json);
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String fullName = trimOrEmpty(request.getParameter("fullName"));
        String username = trimOrEmpty(request.getParameter("username"));
        String email = trimOrEmpty(request.getParameter("email"));
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (fullName.isEmpty() || username.isEmpty() || email.isEmpty() || password == null) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Vui lòng điền đầy đủ thông tin bắt buộc!\"}");
            return;
        }
        if (password.length() < 8) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Mật khẩu phải có ít nhất 8 ký tự!\"}");
            return;
        }
        if (!password.equals(confirmPassword)) {
            JsonUtil.writeJson(response, 400,
                    "{\"success\":false,\"message\":\"Mật khẩu nhập lại không khớp!\"}");
            return;
        }
        if (userDAO.existsByUsername(username)) {
            JsonUtil.writeJson(response, 409,
                    "{\"success\":false,\"message\":\"Tên tài khoản đã tồn tại!\"}");
            return;
        }
        if (userDAO.existsByEmail(email)) {
            JsonUtil.writeJson(response, 409,
                    "{\"success\":false,\"message\":\"Email này đã được đăng ký!\"}");
            return;
        }

        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setUsername(username);
        newUser.setEmail(email);
        newUser.setPassword(password);

        boolean created = userDAO.registerCustomer(newUser);
        if (!created) {
            JsonUtil.writeJson(response, 500,
                    "{\"success\":false,\"message\":\"Không thể tạo tài khoản lúc này. Vui lòng thử lại!\"}");
            return;
        }

        JsonUtil.writeJson(response, 201,
                "{\"success\":true,\"message\":\"Đăng ký thành công! Bạn có thể đăng nhập ngay.\"}");
    }

    private void handleForgotPassword(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(true);
        String step = trimOrEmpty(request.getParameter("step"));

        if ("reset".equals(step)) {
            session.removeAttribute("resetEmail");
            session.removeAttribute("resetOtp");
            JsonUtil.writeJson(response, 200, "{\"success\":true,\"step\":1}");
            return;
        }

        if ("1".equals(step)) {
            String email = trimOrEmpty(request.getParameter("email"));
            if (email.isEmpty()) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Vui lòng nhập địa chỉ email!\"}");
                return;
            }
            User user = userDAO.getUserByEmail(email);
            if (user == null) {
                JsonUtil.writeJson(response, 404,
                        "{\"success\":false,\"message\":\"Email này chưa được đăng ký trong hệ thống!\"}");
                return;
            }
            session.setAttribute("resetEmail", user.getEmail());
            session.setAttribute("resetOtp", DEFAULT_OTP);

            String json = String.format(
                    "{\"success\":true,\"step\":2,\"email\":\"%s\",\"otp\":\"%s\"}",
                    JsonUtil.escape(user.getEmail()),
                    DEFAULT_OTP
            );
            JsonUtil.writeJson(response, 200, json);
            return;
        }

        if ("2".equals(step)) {
            String resetEmail = (String) session.getAttribute("resetEmail");
            String sessionOtp = (String) session.getAttribute("resetOtp");
            if (resetEmail == null || sessionOtp == null) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"step\":1,\"message\":\"Phiên khôi phục đã hết hạn, vui lòng nhập lại email!\"}");
                return;
            }

            String otpInput = trimOrEmpty(request.getParameter("otp"));
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (!sessionOtp.equals(otpInput)) {
                JsonUtil.writeJson(response, 400,
                        "{\"success\":false,\"message\":\"Mã xác thực OTP không chính xác!\"}");
                return;
            }
            if (newPassword == null || newPassword.length() < 6) {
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

            boolean updated = userDAO.resetPasswordByEmail(resetEmail, newPassword);
            if (!updated) {
                JsonUtil.writeJson(response, 500,
                        "{\"success\":false,\"message\":\"Đã xảy ra lỗi khi cập nhật mật khẩu!\"}");
                return;
            }

            session.removeAttribute("resetEmail");
            session.removeAttribute("resetOtp");
            JsonUtil.writeJson(response, 200,
                    "{\"success\":true,\"message\":\"Đặt lại mật khẩu thành công! Vui lòng đăng nhập với mật khẩu mới.\"}");
            return;
        }

        JsonUtil.writeJson(response, 400, "{\"success\":false,\"message\":\"Yêu cầu không hợp lệ!\"}");
    }

    private void handleLogout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        String requestedWith = request.getHeader("X-Requested-With");
        if ("XMLHttpRequest".equalsIgnoreCase(requestedWith)) {
            JsonUtil.writeJson(response, 200, "{\"success\":true}");
        } else {
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301");
        }
    }

    private static String trimOrEmpty(String value) {
        return value == null ? "" : value.trim();
    }
}
