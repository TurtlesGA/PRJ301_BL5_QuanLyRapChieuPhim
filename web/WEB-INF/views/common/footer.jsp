<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<footer class="svc-footer">
    <div class="svc-container">
        <div class="svc-footer-grid">
            <div class="svc-footer-col">
                <h3 class="svc-footer-heading" data-i18n="footer.col1Title">SVC Việt Nam</h3>
                <ul class="svc-footer-links">
                    <li><a href="${pageContext.request.contextPath}/info?page=about" data-i18n="footer.about">Giới Thiệu</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=careers" data-i18n="footer.careers">Tuyển Dụng</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=ads" data-i18n="footer.ads">Liên Hệ Quảng Cáo SVC</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=partners" data-i18n="footer.partners">Dành cho đối tác</a></li>
                </ul>
            </div>

            <div class="svc-footer-col">
                <h3 class="svc-footer-heading" data-i18n="footer.col2Title">Điều khoản sử dụng</h3>
                <ul class="svc-footer-links">
                    <li><a href="${pageContext.request.contextPath}/info?page=terms" data-i18n="footer.terms">Điều Khoản Chung</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=transaction-terms" data-i18n="footer.txTerms">Điều Khoản Giao Dịch</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=payment-policy" data-i18n="footer.paymentPolicy">Chính Sách Thanh Toán</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=privacy-policy" data-i18n="footer.privacyPolicy">Chính Sách Bảo Mật</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=theater-rules" data-i18n="footer.theaterRules">Những Quy Định Tại Rạp Phim</a></li>
                    <li><a href="${pageContext.request.contextPath}/info?page=faq" data-i18n="footer.faq">Câu Hỏi Thường Gặp</a></li>
                </ul>
            </div>

            <div class="svc-footer-col">
                <h3 class="svc-footer-heading" data-i18n="footer.col3Title">Kết nối với chúng tôi</h3>
                <div class="svc-social-row">
                    <a href="https://facebook.com" target="_blank" rel="noopener" class="svc-social-tile svc-social-fb" aria-label="Facebook">
                        <i class="ti ti-brand-facebook"></i>
                    </a>
                    <a href="https://instagram.com" target="_blank" rel="noopener" class="svc-social-tile svc-social-ig" aria-label="Instagram">
                        <i class="ti ti-brand-instagram"></i>
                    </a>
                    <a href="https://youtube.com" target="_blank" rel="noopener" class="svc-social-tile svc-social-yt" aria-label="YouTube">
                        <i class="ti ti-brand-youtube"></i>
                    </a>
                </div>
            </div>

            <div class="svc-footer-col">
                <h3 class="svc-footer-heading" data-i18n="footer.col4Title">Chăm sóc khách hàng</h3>
                <div class="svc-footer-support">
                    <p><span data-i18n="footer.hotlineLabel">Hotline:</span> <c:out value="${empty contactHotline ? '1900 6017' : contactHotline}"/></p>
                    <p data-i18n="footer.hours">Giờ làm việc: 8:00 - 22:00 (Tất cả các ngày bao gồm cả Lễ Tết)</p>
                    <p><span data-i18n="footer.emailLabel">Email hỗ trợ:</span> <c:out value="${empty contactEmail ? 'hoidap@svc.vn' : contactEmail}"/></p>
                </div>
            </div>
        </div>

        <div class="svc-footer-legal">
            <p class="svc-company-name" data-i18n="footer.companyName">CÔNG TY TNHH STARLIGHT VIEW CINEMA VIỆT NAM</p>
            <p data-i18n="footer.companyReg">Giấy Chứng nhận đăng ký doanh nghiệp: 0318492751 đăng ký lần đầu ngày 15/06/2021, cấp bởi Sở Kế hoạch và Đầu tư Thành phố Hồ Chí Minh.</p>
            <p><span data-i18n="footer.addrLabel">Địa chỉ trụ sở:</span> <c:out value="${empty contactAddress ? 'Số 88 Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh' : contactAddress}"/></p>
            <p><span data-i18n="footer.hotlineLabel">Hotline:</span> <c:out value="${empty contactHotline ? '1900 6017' : contactHotline}"/> · © 2026 <c:out value="${empty siteTitle ? 'Starlight View Cinema (SVC)' : siteTitle}"/>. All rights reserved.</p>
        </div>
    </div>
</footer>

<jsp:include page="/WEB-INF/views/common/auth-modal.jsp"/>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script charset="UTF-8" src="${pageContext.request.contextPath}/assets/js/i18n.js?v=42"></script>
<script src="${pageContext.request.contextPath}/assets/js/auth-modal.js?v=24"></script>
<script src="${pageContext.request.contextPath}/assets/js/countdown.js?v=15"></script>
<script src="${pageContext.request.contextPath}/assets/js/age-warning.js?v=5"></script>
<script src="${pageContext.request.contextPath}/assets/js/double-submit-guard.js?v=1"></script>
<script src="${pageContext.request.contextPath}/assets/js/seasonal-effects.js?v=2"></script>
</body>
</html>
