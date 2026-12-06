<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <div class="svc-info-layout ${activeInfoPage == 'candidate-privacy' ? 'svc-info-layout-standalone' : ''}">
            <!-- SHARP-EDGE LEFT SIDEBAR -->
            <c:if test="${activeInfoPage != 'candidate-privacy'}">
            <aside class="svc-info-sidebar" aria-label="SVC Information Navigation">
                <div class="svc-info-sidebar-header" data-i18n="info.sidebarTitle">THÔNG TIN SVC</div>
                <nav class="svc-info-nav">
                    <a href="${pageContext.request.contextPath}/info?page=about" data-info-page="about"
                       class="svc-info-nav-link ${activeInfoPage == 'about' ? 'active' : ''}" data-i18n="footer.about">Giới Thiệu</a>
                    <a href="${pageContext.request.contextPath}/info?page=online-utils" data-info-page="online-utils"
                       class="svc-info-nav-link ${activeInfoPage == 'online-utils' ? 'active' : ''}" data-i18n="footer.onlineUtils">Tiện Ích Online</a>
                    <a href="${pageContext.request.contextPath}/info?page=gift-card" data-info-page="gift-card"
                       class="svc-info-nav-link ${activeInfoPage == 'gift-card' ? 'active' : ''}" data-i18n="footer.giftCard">Thẻ Quà Tặng</a>
                    <a href="${pageContext.request.contextPath}/info?page=careers" data-info-page="careers"
                       class="svc-info-nav-link ${activeInfoPage == 'careers' ? 'active' : ''}" data-i18n="footer.careers">Tuyển Dụng</a>
                    <a href="${pageContext.request.contextPath}/info?page=ads" data-info-page="ads"
                       class="svc-info-nav-link ${activeInfoPage == 'ads' ? 'active' : ''}" data-i18n="footer.ads">Liên Hệ Quảng Cáo SVC</a>
                    <a href="${pageContext.request.contextPath}/info?page=partners" data-info-page="partners"
                       class="svc-info-nav-link ${activeInfoPage == 'partners' ? 'active' : ''}" data-i18n="footer.partners">Dành cho đối tác</a>
                    <a href="${pageContext.request.contextPath}/info?page=terms" data-info-page="terms"
                       class="svc-info-nav-link ${activeInfoPage == 'terms' ? 'active' : ''}" data-i18n="footer.terms">Điều Khoản Chung</a>
                    <a href="${pageContext.request.contextPath}/info?page=transaction-terms" data-info-page="transaction-terms"
                       class="svc-info-nav-link ${activeInfoPage == 'transaction-terms' ? 'active' : ''}" data-i18n="footer.txTerms">Điều Khoản Giao Dịch</a>
                    <a href="${pageContext.request.contextPath}/info?page=payment-policy" data-info-page="payment-policy"
                       class="svc-info-nav-link ${activeInfoPage == 'payment-policy' ? 'active' : ''}" data-i18n="footer.paymentPolicy">Chính Sách Thanh Toán</a>
                    <a href="${pageContext.request.contextPath}/info?page=privacy-policy" data-info-page="privacy-policy"
                       class="svc-info-nav-link ${activeInfoPage == 'privacy-policy' ? 'active' : ''}" data-i18n="footer.privacyPolicy">Chính Sách Bảo Mật</a>
                    <a href="${pageContext.request.contextPath}/info?page=theater-rules" data-info-page="theater-rules"
                       class="svc-info-nav-link ${activeInfoPage == 'theater-rules' ? 'active' : ''}" data-i18n="footer.theaterRules">Những Quy Định Tại Rạp Phim</a>
                    <a href="${pageContext.request.contextPath}/info?page=faq" data-info-page="faq"
                       class="svc-info-nav-link ${activeInfoPage == 'faq' ? 'active' : ''}" data-i18n="footer.faq">Câu Hỏi Thường Gặp</a>
                </nav>
            </aside>
            </c:if>

            <!-- SHARP-EDGE RIGHT CONTENT PANE (Zero-reload SPA switching) -->
            <article class="svc-info-article" id="svcInfoArticle">
                <section class="svc-info-panel ${activeInfoPage == 'about' ? 'active' : ''}" data-info-panel="about">
                    <jsp:include page="/WEB-INF/views/info/about.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'online-utils' ? 'active' : ''}" data-info-panel="online-utils">
                    <header class="svc-info-header">
                        <span class="svc-info-kicker">DIGITAL SERVICES</span>
                        <h1 class="svc-info-title" data-i18n="footer.onlineUtils">Tiện Ích Online</h1>
                    </header>
                    <div class="svc-info-prose">
                        <div class="svc-lang-vi">
                            <p>Hệ thống đặt vé trực tuyến SVC cho phép khách hàng tra cứu lịch chiếu theo thời gian thực, chọn chính xác vị trí ghế (Standard, VIP, Couple) và nhận mã vé điện tử tức thì.</p>
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>Đặt Vé Nhanh 60 Giây</h3>
                                    <p>Chọn phim, rạp và ghế ngồi yêu thích ngay trên trình duyệt mà không cần xếp hàng tại quầy.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Tích Điểm Thành Viên</h3>
                                    <p>Mỗi giao dịch trực tuyến được ghi nhận tự động vào tài khoản Thành viên SVC để đổi quà và ưu đãi.</p>
                                </div>
                            </div>
                        </div>
                        <div class="svc-lang-en">
                            <p>SVC's online booking system lets guests browse real-time showtimes, pick exact seats (Standard, VIP, Couple), and receive instant digital e-tickets.</p>
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>60-Second Fast Booking</h3>
                                    <p>Select your favorite movie, cinema, and seats directly in your browser without queuing at the box office.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Earn Member Points</h3>
                                    <p>Every online transaction is automatically credited to your SVC Membership account for rewards and perks.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'gift-card' ? 'active' : ''}" data-info-panel="gift-card">
                    <header class="svc-info-header">
                        <span class="svc-info-kicker">SVC GIFTING</span>
                        <h1 class="svc-info-title" data-i18n="footer.giftCard">Thẻ Quà Tặng SVC</h1>
                    </header>
                    <div class="svc-info-prose">
                        <div class="svc-lang-vi">
                            <p>Thẻ Quà Tặng Starlight View Cinema (SVC Gift Card &amp; SVC eGift) là món quà tinh tế dành tặng người thân, bạn bè hoặc đối tác doanh nghiệp trong các dịp đặc biệt.</p>
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>Mệnh Giá Linh Hoạt</h3>
                                    <p>Hỗ trợ các mệnh giá từ 100.000đ, 200.000đ, 300.000đ, 500.000đ đến 1.000.000đ, sử dụng thanh toán vé xem phim và bắp nước.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Hiệu Lực Toàn Hệ Thống</h3>
                                    <p>Áp dụng tại tất cả các cụm rạp SVC trên toàn quốc và trên cổng đặt vé trực tuyến trong thời hạn 12 tháng.</p>
                                </div>
                            </div>
                        </div>
                        <div class="svc-lang-en">
                            <p>Starlight View Cinema Gift Cards (SVC Gift Card &amp; SVC eGift) are thoughtful presents for family, friends, or corporate partners on special occasions.</p>
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>Flexible Denominations</h3>
                                    <p>Available in 100,000 VND, 200,000 VND, 300,000 VND, 500,000 VND, and 1,000,000 VND for movie tickets and concessions.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Nationwide Validity</h3>
                                    <p>Redeemable at all SVC Cinemas nationwide and on the online booking portal within 12 months.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'careers' ? 'active' : ''}" data-info-panel="careers">
                    <jsp:include page="/WEB-INF/views/info/careers.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'ads' ? 'active' : ''}" data-info-panel="ads">
                    <header class="svc-info-header">
                        <span class="svc-info-kicker">MEDIA &amp; ADVERTISING</span>
                        <h1 class="svc-info-title" data-i18n="footer.ads">Liên Hệ Quảng Cáo SVC</h1>
                    </header>
                    <div class="svc-info-prose">
                        <div class="svc-lang-vi">
                            <p>Tiếp cận hàng triệu lượt khán giả yêu điện ảnh mỗi tháng thông qua hệ thống màn hình LED sảnh chờ, TVC trước giờ chiếu và sự kiện ra mắt phim tại SVC.</p>
                            <p><strong>Liên hệ bộ phận Kinh doanh Quảng cáo:</strong> ads@svc.vn · Hotline: 1900 6017 (Nhánh 2).</p>
                        </div>
                        <div class="svc-lang-en">
                            <p>Reach millions of moviegoers every month through lobby LED displays, pre-show TVCs, and film premiere events at SVC Cinemas.</p>
                            <p><strong>Media Sales Contact:</strong> ads@svc.vn · Hotline: 1900 6017 (Ext. 2).</p>
                        </div>
                    </div>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'partners' ? 'active' : ''}" data-info-panel="partners">
                    <jsp:include page="/WEB-INF/views/info/partners.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'terms' ? 'active' : ''}" data-info-panel="terms">
                    <jsp:include page="/WEB-INF/views/info/terms.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'transaction-terms' ? 'active' : ''}" data-info-panel="transaction-terms">
                    <jsp:include page="/WEB-INF/views/info/transaction-terms.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'payment-policy' ? 'active' : ''}" data-info-panel="payment-policy">
                    <jsp:include page="/WEB-INF/views/info/payment-policy.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'privacy-policy' ? 'active' : ''}" data-info-panel="privacy-policy">
                    <jsp:include page="/WEB-INF/views/info/privacy-policy.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'theater-rules' ? 'active' : ''}" data-info-panel="theater-rules">
                    <jsp:include page="/WEB-INF/views/info/theater-rules.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'faq' ? 'active' : ''}" data-info-panel="faq">
                    <jsp:include page="/WEB-INF/views/info/faq.jsp"/>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'candidate-privacy' ? 'active' : ''}" data-info-panel="candidate-privacy">
                    <jsp:include page="/WEB-INF/views/info/candidate-privacy.jsp"/>
                </section>
            </article>
        </div>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/info.js?v=20"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
