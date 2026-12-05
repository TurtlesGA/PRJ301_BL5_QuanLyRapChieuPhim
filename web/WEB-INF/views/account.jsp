<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <div class="svc-info-layout">
            <!-- LEFT SIDEBAR -->
            <aside class="svc-info-sidebar" aria-label="Member Account Navigation">
                <div class="svc-info-sidebar-header">
                    <div data-i18n="account.memberPortal">THÀNH VIÊN SVC</div>
                    <div class="svc-account-role-tag"><c:out value="${accountUser.role}"/></div>
                </div>
                <nav class="svc-info-nav">
                    <a href="${pageContext.request.contextPath}/account?tab=profile"
                       class="svc-info-nav-link ${activeAccountTab == 'profile' ? 'active' : ''}"
                       data-i18n="nav.accountInfo">Thông Tin Tài Khoản</a>
                    <a href="${pageContext.request.contextPath}/account?tab=transactions"
                       class="svc-info-nav-link ${activeAccountTab == 'transactions' ? 'active' : ''}"
                       data-i18n="nav.transactionHistory">Lịch Sử Giao Dịch</a>
                </nav>
            </aside>

            <!-- RIGHT CONTENT -->
            <section class="svc-info-article">
                <c:choose>
                    <c:when test="${activeAccountTab == 'transactions'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">SVC TRANSACTIONS</span>
                            <h1 class="svc-info-title" data-i18n="nav.transactionHistory">Lịch Sử Giao Dịch</h1>
                        </header>

                        <div class="svc-tx-filters">
                            <button type="button" class="svc-tx-filter-btn active" data-tx-filter="ALL" data-i18n="account.filterAll">Tất cả</button>
                            <button type="button" class="svc-tx-filter-btn" data-tx-filter="TICKET" data-i18n="account.filterTicket">Vé Xem Phim</button>
                            <button type="button" class="svc-tx-filter-btn" data-tx-filter="FNB" data-i18n="account.filterFnb">F&amp;B / Combo</button>
                        </div>

                        <c:choose>
                            <c:when test="${empty transactions}">
                                <div class="svc-tx-empty">
                                    <i class="ti ti-receipt-off" style="font-size: 2.2rem; color: var(--svc-muted);"></i>
                                    <h3 data-i18n="account.txEmptyTitle">Chưa có giao dịch nào</h3>
                                    <p data-i18n="account.txEmptyDesc">Lịch sử mua vé xem phim và bắp nước F&amp;B của bạn sẽ hiển thị tại đây.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="svc-tx-table-wrap">
                                    <table class="svc-tx-table">
                                        <thead>
                                            <tr>
                                                <th data-i18n="account.colCode">Mã GD</th>
                                                <th data-i18n="account.colCategory">Loại</th>
                                                <th data-i18n="account.colItem">Nội dung</th>
                                                <th data-i18n="account.colDate">Thời gian</th>
                                                <th data-i18n="account.colTotal">Tổng tiền</th>
                                                <th data-i18n="account.colStatus">Trạng thái</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="tx" items="${transactions}">
                                                <tr data-tx-cat="${tx.category}">
                                                    <td><strong><c:out value="${tx.bookingCode}"/></strong></td>
                                                    <td><span class="svc-tx-cat-badge"><c:out value="${tx.category}"/></span></td>
                                                    <td>
                                                        <c:out value="${tx.itemTitle}"/>
                                                        <c:if test="${not empty tx.roomName}">
                                                            <span style="color: var(--svc-muted); font-size: 0.8rem;"> — <c:out value="${tx.roomName}"/></span>
                                                        </c:if>
                                                    </td>
                                                    <td><c:out value="${tx.bookingTime}"/></td>
                                                    <td style="color: var(--svc-gold); font-weight: 700;"><c:out value="${tx.totalAmount}"/>đ</td>
                                                    <td><c:out value="${tx.paymentStatus}"/></td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </c:when>

                    <c:otherwise>
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">ACCOUNT PROFILE</span>
                            <h1 class="svc-info-title" data-i18n="nav.accountInfo">Thông Tin Tài Khoản</h1>
                        </header>

                        <div class="svc-auth-alert" id="svcProfileAlert"></div>

                        <form id="svcProfileForm" class="svc-account-form" novalidate>
                            <!-- Read-only: Username -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.username">Tên đăng nhập</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-static"><c:out value="${accountUser.username}"/></span>
                                </div>
                                <div class="svc-acc-action"></div>
                            </div>

                            <!-- Read-only: Role -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.role">Vai trò</div>
                                <div class="svc-acc-value">
                                    <span class="svc-role-pill"><c:out value="${accountUser.role}"/></span>
                                </div>
                                <div class="svc-acc-action"></div>
                            </div>

                            <!-- Editable Inline: Full Name -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.fullName">Họ và tên</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-display" id="svcDisplayFullName"><c:out value="${accountUser.fullName}"/></span>
                                    <input type="text" class="svc-acc-input" id="svcInputFullName" name="fullName"
                                           value="<c:out value='${accountUser.fullName}'/>" style="display: none;">
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcEditFullNameBtn" title="Chỉnh sửa Họ và tên">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Email Row (masked display, opens Change Email Modal) -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.email">Email</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-display" id="svcDisplayEmail"><c:out value="${accountUser.maskedEmail}"/></span>
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcOpenEmailModalBtn" title="Đổi Email">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Phone Row (masked display, opens Change Phone Modal) -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.phone">Số điện thoại</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-display" id="svcDisplayPhone">
                                        <c:choose>
                                            <c:when test="${not empty accountUser.phone}">
                                                <c:out value="${accountUser.maskedPhone}"/>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: var(--svc-muted);" data-i18n="account.notUpdated">Chưa cập nhật</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcOpenPhoneModalBtn" title="Đổi Số điện thoại">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Password Row (opens Change Password Modal, auto-logout on success) -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.password">Mật khẩu</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-static">••••••••</span>
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcOpenPwdModalBtn" title="Đổi mật khẩu">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="svc-acc-footer-bar" id="svcProfileSaveBar" style="display: none;">
                                <button type="submit" class="svc-acc-submit-btn" data-i18n="account.saveChanges">Lưu Thay Đổi</button>
                                <button type="button" class="svc-acc-cancel-btn" id="svcCancelEditBtn" data-i18n="account.cancel">Hủy</button>
                            </div>
                        </form>
                    </c:otherwise>
                </c:choose>
            </section>
        </div>
    </div>
</main>

<!-- CHANGE EMAIL MODAL (No logout) -->
<div class="svc-modal-backdrop" id="svcEmailModal" aria-hidden="true">
    <div class="svc-pwd-dialog" role="dialog" aria-modal="true">
        <button type="button" class="svc-modal-close svc-auth-close" id="svcEmailCloseBtn" aria-label="Close">
            <i class="ti ti-x"></i>
        </button>
        <h2 class="svc-auth-title" data-i18n="account.changeEmailTitle">Đổi Email</h2>
        <p class="svc-auth-sub" data-i18n="account.changeEmailSub">Nhập email hiện tại và email mới để cập nhật</p>

        <div class="svc-auth-alert" id="svcChangeEmailAlert"></div>

        <form id="svcChangeEmailForm" novalidate>
            <div class="svc-field">
                <label data-i18n="account.currentEmail">Email hiện tại</label>
                <input type="email" name="currentEmail" required
                       placeholder="Nhập email hiện tại" data-i18n-placeholder="account.currentEmailPh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.newEmail">Email mới</label>
                <input type="email" name="newEmail" required
                       placeholder="Nhập email mới" data-i18n-placeholder="account.newEmailPh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.confirmEmail">Xác nhận Email mới</label>
                <input type="email" name="confirmEmail" required
                       placeholder="Nhập lại email mới" data-i18n-placeholder="account.confirmEmailPh">
            </div>
            <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="account.confirmBtn">Xác nhận</button>
        </form>
    </div>
</div>

<!-- CHANGE PHONE MODAL (No logout) -->
<div class="svc-modal-backdrop" id="svcPhoneModal" aria-hidden="true">
    <div class="svc-pwd-dialog" role="dialog" aria-modal="true">
        <button type="button" class="svc-modal-close svc-auth-close" id="svcPhoneCloseBtn" aria-label="Close">
            <i class="ti ti-x"></i>
        </button>
        <h2 class="svc-auth-title" data-i18n="account.changePhoneTitle">Đổi Số Điện Thoại</h2>
        <p class="svc-auth-sub" data-i18n="account.changePhoneSub">Nhập số điện thoại hiện tại và số mới để cập nhật</p>

        <div class="svc-auth-alert" id="svcChangePhoneAlert"></div>

        <form id="svcChangePhoneForm" novalidate>
            <div class="svc-field">
                <label data-i18n="account.currentPhone">Số điện thoại hiện tại</label>
                <input type="text" name="currentPhone" required
                       placeholder="Nhập số điện thoại hiện tại" data-i18n-placeholder="account.currentPhonePh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.newPhone">Số điện thoại mới</label>
                <input type="text" name="newPhone" required
                       placeholder="Nhập số điện thoại mới (9-15 số)" data-i18n-placeholder="account.newPhonePh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.confirmPhone">Xác nhận số điện thoại mới</label>
                <input type="text" name="confirmPhone" required
                       placeholder="Nhập lại số điện thoại mới" data-i18n-placeholder="account.confirmPhonePh">
            </div>
            <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="account.confirmBtn">Xác nhận</button>
        </form>
    </div>
</div>

<!-- PASSWORD CHANGE & FORGOT PASSWORD SUB-VIEW MODAL (Auto-logout on success, NO Back to Sign In) -->
<div class="svc-modal-backdrop" id="svcPasswordModal" aria-hidden="true">
    <div class="svc-pwd-dialog" role="dialog" aria-modal="true">
        <button type="button" class="svc-modal-close svc-auth-close" id="svcPwdCloseBtn" aria-label="Close">
            <i class="ti ti-x"></i>
        </button>

        <!-- PANE 1: CHANGE PASSWORD -->
        <div class="svc-pwd-pane" data-pwd-pane="change">
            <h2 class="svc-auth-title" data-i18n="account.changePassTitle">Đổi Mật Khẩu</h2>
            <p class="svc-auth-sub" data-i18n="account.changePassSub">Nhập mật khẩu hiện tại và mật khẩu mới để cập nhật</p>

            <div class="svc-auth-alert" id="svcChangePwdAlert"></div>

            <form id="svcChangePwdForm" novalidate>
                <div class="svc-field">
                    <label data-i18n="account.currentPass">Mật khẩu hiện tại</label>
                    <input type="password" name="currentPassword" required
                           placeholder="Nhập mật khẩu hiện tại" data-i18n-placeholder="account.currentPassPh">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.newPassLabel">Mật khẩu mới</label>
                    <input type="password" name="newPassword" required
                           placeholder="Tối thiểu 6 ký tự" data-i18n-placeholder="auth.newPassPlaceholder">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.confirmNewPassLabel">Xác nhận mật khẩu mới</label>
                    <input type="password" name="confirmPassword" required
                           placeholder="Nhập lại mật khẩu mới" data-i18n-placeholder="auth.confirmNewPassPlaceholder">
                </div>

                <div class="svc-pwd-dual-actions">
                    <button type="submit" class="svc-acc-submit-btn" data-i18n="account.confirmBtn">Xác nhận</button>
                    <button type="button" class="svc-acc-cancel-btn" id="svcGoForgotFromPwdBtn" data-i18n="auth.forgotLink">Quên mật khẩu?</button>
                </div>
            </form>
        </div>

        <!-- PANE 2: FORGOT PASSWORD STEP 1 -->
        <div class="svc-pwd-pane" data-pwd-pane="forgot-1" style="display: none;">
            <h2 class="svc-auth-title" data-i18n="auth.forgotTitle">QUÊN MẬT KHẨU</h2>
            <p class="svc-auth-sub" data-i18n="auth.forgotSub">Khôi phục mật khẩu tài khoản Starlight View Cinema</p>

            <div class="svc-auth-alert" id="svcAccForgotAlert1"></div>

            <form id="svcAccForgotStep1Form" novalidate>
                <input type="hidden" name="step" value="1">
                <div class="svc-field">
                    <label data-i18n="account.email">Email</label>
                    <input type="email" name="email" required
                           placeholder="Nhập email đã đăng ký" data-i18n-placeholder="account.registeredEmailPh">
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="auth.sendOtpBtn">Nhận Mã OTP</button>
            </form>

            <div class="svc-pwd-back-links">
                <button type="button" class="svc-auth-link" data-pwd-switch="change" data-i18n="account.backToChangePass">Quay lại Đổi mật khẩu</button>
            </div>
        </div>

        <!-- PANE 3: FORGOT PASSWORD STEP 2 (OTP 123456 + NEW PASSWORD) -->
        <div class="svc-pwd-pane" data-pwd-pane="forgot-2" style="display: none;">
            <h2 class="svc-auth-title" data-i18n="auth.forgotTitle">QUÊN MẬT KHẨU</h2>

            <div class="svc-otp-notice">
                <i class="ti ti-shield-lock"></i>
                <span data-i18n="auth.otpNoticePrefix">Mã xác thực OTP của bạn là:</span>
                <strong id="svcAccOtpCode">123456</strong>
                <span data-i18n="auth.otpNoticeSuffix">(Mã có hiệu lực để đổi mật khẩu)</span>
            </div>

            <div class="svc-email-chip">
                <span>Email: <strong id="svcAccResetEmail" style="color: var(--svc-gold);"></strong></span>
                <button type="button" class="svc-auth-link" id="svcAccChangeEmailBtn" data-i18n="auth.changeEmail">Đổi email</button>
            </div>

            <div class="svc-auth-alert" id="svcAccForgotAlert2"></div>

            <form id="svcAccForgotStep2Form" novalidate>
                <input type="hidden" name="step" value="2">
                <div class="svc-field">
                    <label data-i18n="auth.otpLabel">Mã xác thực OTP</label>
                    <input type="text" name="otp" maxlength="6" required
                           placeholder="Nhập mã OTP 6 số" data-i18n-placeholder="auth.otpPlaceholder">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.newPassLabel">Mật khẩu mới</label>
                    <input type="password" name="newPassword" required
                           placeholder="Tối thiểu 6 ký tự" data-i18n-placeholder="auth.newPassPlaceholder">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.confirmNewPassLabel">Xác nhận mật khẩu mới</label>
                    <input type="password" name="confirmPassword" required
                           placeholder="Nhập lại mật khẩu mới" data-i18n-placeholder="auth.confirmNewPassPlaceholder">
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="auth.resetPassBtn">Đặt Lại Mật Khẩu</button>
            </form>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/assets/js/account.js?v=7"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
