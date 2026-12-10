<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<div class="svc-modal-backdrop" id="svcAuthModal" aria-hidden="true">
    <div class="svc-auth-dialog" role="dialog" aria-modal="true">
        <div class="svc-auth-visual">
            <div class="svc-logo svc-auth-logo">
                <img src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg"
                     alt="SVCinema" class="svc-logo-img">
                <span class="svc-logo-wordmark">SVCinema</span>
            </div>
            <p style="font-size: 0.85rem; color: #d1d5db;">
                IMAX · 4DX · 3D · 2D Experience
            </p>
        </div>

        <div class="svc-auth-form-pane">
            <button type="button" class="svc-modal-close svc-auth-close" id="svcAuthCloseBtn" aria-label="Close">
                <i class="ti ti-x"></i>
            </button>

            <!-- LOGIN PANE (Image 5 + Demo Box) -->
            <div class="svc-auth-pane" data-pane="login">
                <h2 class="svc-auth-title" data-i18n="auth.loginTitle">Đăng nhập</h2>
                <p class="svc-auth-sub">
                    <span data-i18n="auth.noAccount">Nếu bạn chưa có tài khoản,</span>
                    <button type="button" class="svc-auth-link" data-switch-pane="register" data-i18n="auth.registerNow">đăng ký ngay</button>
                </p>

                <div class="svc-auth-alert" id="svcLoginAlert"></div>

                <form id="svcLoginForm">
                    <div class="svc-field">
                        <input type="text" id="svcLoginIdentifier" name="identifier" required
                               placeholder="Email hoặc Tên tài khoản"
                               data-i18n-placeholder="auth.identifierPlaceholder">
                    </div>
                    <div class="svc-field">
                        <div class="svc-password-wrap">
                            <input type="password" id="svcLoginPassword" name="password" required
                                   placeholder="Mật khẩu"
                                   data-i18n-placeholder="auth.passwordPlaceholder">
                            <button type="button" class="svc-password-toggle" aria-label="Toggle password visibility" aria-pressed="false">
                                <i class="ti ti-eye"></i>
                            </button>
                        </div>
                    </div>
                    <button type="submit" class="svc-auth-submit" data-i18n="auth.loginBtn">Đăng nhập</button>
                </form>

                <div style="text-align: center; margin-top: 12px;">
                    <button type="button" class="svc-auth-link" style="font-size: 0.86rem;"
                            data-switch-pane="forgot-1" data-i18n="auth.forgotLink">Quên mật khẩu?</button>
                </div>

                <div class="svc-demo-box">
                    <div class="svc-demo-title" data-i18n="auth.demoTitle">Tài khoản Demo (1-Click)</div>
                    <div class="svc-demo-grid">
                        <button type="button" class="svc-demo-pill" data-demo-user="customer" data-demo-pass="123456">
                            Customer
                        </button>
                        <button type="button" class="svc-demo-pill" data-demo-user="staff" data-demo-pass="123456">
                            Staff
                        </button>
                        <button type="button" class="svc-demo-pill" data-demo-user="admin" data-demo-pass="123456">
                            Admin
                        </button>
                    </div>
                </div>
            </div>

            <!-- REGISTER PANE (Image 6) -->
            <div class="svc-auth-pane" data-pane="register" style="display: none;">
                <h2 class="svc-auth-title" data-i18n="auth.registerTitle">Tạo tài khoản mới</h2>
                <p class="svc-auth-sub">
                    <span data-i18n="auth.hasAccount">Nếu bạn đã có tài khoản,</span>
                    <button type="button" class="svc-auth-link" data-switch-pane="login" data-i18n="auth.loginNow">đăng nhập</button>
                </p>

                <div class="svc-auth-alert" id="svcRegisterAlert"></div>

                <form id="svcRegisterForm">
                    <div class="svc-field">
                        <input type="text" name="fullName" required placeholder="Tên hiển thị"
                               data-i18n-placeholder="auth.fullNamePlaceholder">
                    </div>
                    <div class="svc-field">
                        <input type="text" name="username" required placeholder="Tên tài khoản (username)"
                               data-i18n-placeholder="auth.usernamePlaceholder">
                    </div>
                    <div class="svc-field">
                        <input type="email" name="email" required placeholder="Email"
                               data-i18n-placeholder="auth.emailPlaceholder">
                    </div>
                    <div class="svc-field">
                        <input type="tel" name="phone" required placeholder="Số điện thoại (VD: 0901234567)"
                               data-i18n-placeholder="auth.phonePlaceholder">
                    </div>
                    <div class="svc-field">
                        <div class="svc-password-wrap">
                            <input type="password" name="password" minlength="6" required placeholder="Mật khẩu (Tối thiểu 6 ký tự)"
                                   data-i18n-placeholder="auth.minPassPlaceholder">
                            <button type="button" class="svc-password-toggle" aria-label="Toggle password visibility" aria-pressed="false">
                                <i class="ti ti-eye"></i>
                            </button>
                        </div>
                    </div>
                    <div class="svc-field">
                        <div class="svc-password-wrap">
                            <input type="password" name="confirmPassword" minlength="6" required placeholder="Nhập lại mật khẩu"
                                   data-i18n-placeholder="auth.confirmPassPlaceholder">
                            <button type="button" class="svc-password-toggle" aria-label="Toggle password visibility" aria-pressed="false">
                                <i class="ti ti-eye"></i>
                            </button>
                        </div>
                    </div>
                    <button type="submit" class="svc-auth-submit" data-i18n="auth.registerBtn">Đăng ký</button>
                </form>

                <p style="font-size: 0.74rem; color: var(--svc-muted); text-align: center; margin-top: 10px;"
                   data-i18n="auth.termsNote">
                    Bằng cách đăng ký, bạn chấp nhận các Điều khoản sử dụng và Chính sách bảo mật của SVC.
                </p>
            </div>

            <!-- FORGOT PASSWORD STEP 1 -->
            <div class="svc-auth-pane" data-pane="forgot-1" style="display: none;">
                <div style="text-align: center; margin-bottom: 14px;">
                    <i class="ti ti-key" style="font-size: 2rem; color: var(--svc-gold);"></i>
                    <h2 class="svc-auth-title" data-i18n="auth.forgotTitle">QUÊN MẬT KHẨU</h2>
                    <p class="svc-auth-sub" style="margin-bottom: 0;" data-i18n="auth.forgotSub">
                        Khôi phục mật khẩu tài khoản Starlight View Cinema
                    </p>
                </div>

                <div class="svc-auth-alert" id="svcForgotAlert"></div>

                <form id="svcForgotStep1Form">
                    <input type="hidden" name="step" value="1">
                    <div class="svc-field">
                        <label data-i18n="auth.emailPlaceholder">Email</label>
                        <input type="email" name="email" required placeholder="Nhập Email Của Bạn"
                               data-i18n-placeholder="auth.forgotEmailPlaceholder">
                    </div>
                    <button type="submit" class="svc-auth-submit" data-i18n="auth.sendOtpBtn">Nhận Mã OTP</button>
                </form>

                <p style="text-align: center; margin-top: 14px; font-size: 0.85rem; color: var(--svc-muted);">
                    <span data-i18n="auth.remembered">Đã nhớ mật khẩu?</span>
                    <button type="button" class="svc-auth-link" data-switch-pane="login" data-i18n="auth.backToLogin">Quay lại Đăng nhập</button>
                </p>
            </div>

            <!-- FORGOT PASSWORD STEP 2 (Image 7) -->
            <div class="svc-auth-pane" data-pane="forgot-2" style="display: none;">
                <div style="text-align: center; margin-bottom: 12px;">
                    <i class="ti ti-key" style="font-size: 1.8rem; color: var(--svc-gold);"></i>
                    <h2 class="svc-auth-title" data-i18n="auth.forgotTitle">QUÊN MẬT KHẨU</h2>
                </div>

                <div class="svc-otp-notice">
                    <i class="ti ti-shield-lock"></i>
                    <span data-i18n="auth.otpNoticePrefix">Mã xác thực OTP của bạn là:</span>
                    <strong id="svcOtpCodeDisplay">123456</strong>
                    <span data-i18n="auth.otpNoticeSuffix">(Mã có hiệu lực để đổi mật khẩu)</span>
                </div>

                <div class="svc-email-chip">
                    <span>Email: <strong id="svcForgotEmailDisplay" style="color: var(--svc-gold);"></strong></span>
                    <button type="button" class="svc-auth-link" id="svcChangeEmailBtn" data-i18n="auth.changeEmail">Đổi email</button>
                </div>

                <div class="svc-auth-alert" id="svcForgotAlert2"></div>

                <form id="svcForgotStep2Form">
                    <input type="hidden" name="step" value="2">
                    <div class="svc-field">
                        <label data-i18n="auth.otpLabel">Mã xác thực OTP</label>
                        <input type="text" name="otp" maxlength="6" required
                               placeholder="Nhập mã OTP 6 số" data-i18n-placeholder="auth.otpPlaceholder">
                    </div>
                    <div class="svc-field">
                        <label data-i18n="auth.newPassLabel">Mật khẩu mới</label>
                        <div class="svc-password-wrap">
                            <input type="password" name="newPassword" minlength="6" required
                                   placeholder="Tối thiểu 6 ký tự" data-i18n-placeholder="auth.newPassPlaceholder">
                            <button type="button" class="svc-password-toggle" aria-label="Toggle password visibility" aria-pressed="false">
                                <i class="ti ti-eye"></i>
                            </button>
                        </div>
                    </div>
                    <div class="svc-field">
                        <label data-i18n="auth.confirmNewPassLabel">Xác nhận mật khẩu mới</label>
                        <div class="svc-password-wrap">
                            <input type="password" name="confirmPassword" minlength="6" required
                                   placeholder="Nhập lại mật khẩu mới" data-i18n-placeholder="auth.confirmNewPassPlaceholder">
                            <button type="button" class="svc-password-toggle" aria-label="Toggle password visibility" aria-pressed="false">
                                <i class="ti ti-eye"></i>
                            </button>
                        </div>
                    </div>
                    <button type="submit" class="svc-auth-submit" data-i18n="auth.resetPassBtn">Đặt Lại Mật Khẩu</button>
                </form>

                <p style="text-align: center; margin-top: 12px; font-size: 0.85rem; color: var(--svc-muted);">
                    <span data-i18n="auth.remembered">Đã nhớ mật khẩu?</span>
                    <button type="button" class="svc-auth-link" data-switch-pane="login" data-i18n="auth.backToLogin">Quay lại Đăng nhập</button>
                </p>
            </div>
        </div>
    </div>
</div>
