<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <div class="svc-info-layout">
            <!-- SHARP-EDGE LEFT SIDEBAR -->
            <aside class="svc-info-sidebar" aria-label="SVC Information Navigation">
                <div class="svc-info-sidebar-header" data-i18n="info.sidebarTitle">THÔNG TIN SVC</div>
                <nav class="svc-info-nav">
                    <a href="${pageContext.request.contextPath}/info?page=about"
                       class="svc-info-nav-link ${activeInfoPage == 'about' ? 'active' : ''}" data-i18n="footer.about">Giới Thiệu</a>
                    <a href="${pageContext.request.contextPath}/info?page=online-utils"
                       class="svc-info-nav-link ${activeInfoPage == 'online-utils' ? 'active' : ''}" data-i18n="footer.onlineUtils">Tiện Ích Online</a>
                    <a href="${pageContext.request.contextPath}/info?page=gift-card"
                       class="svc-info-nav-link ${activeInfoPage == 'gift-card' ? 'active' : ''}" data-i18n="footer.giftCard">Thẻ Quà Tặng</a>
                    <a href="${pageContext.request.contextPath}/info?page=careers"
                       class="svc-info-nav-link ${activeInfoPage == 'careers' ? 'active' : ''}" data-i18n="footer.careers">Tuyển Dụng</a>
                    <a href="${pageContext.request.contextPath}/info?page=ads"
                       class="svc-info-nav-link ${activeInfoPage == 'ads' ? 'active' : ''}" data-i18n="footer.ads">Liên Hệ Quảng Cáo SVC</a>
                    <a href="${pageContext.request.contextPath}/info?page=partners"
                       class="svc-info-nav-link ${activeInfoPage == 'partners' ? 'active' : ''}" data-i18n="footer.partners">Dành cho đối tác</a>
                    <a href="${pageContext.request.contextPath}/info?page=terms"
                       class="svc-info-nav-link ${activeInfoPage == 'terms' ? 'active' : ''}" data-i18n="footer.terms">Điều Khoản Chung</a>
                    <a href="${pageContext.request.contextPath}/info?page=transaction-terms"
                       class="svc-info-nav-link ${activeInfoPage == 'transaction-terms' ? 'active' : ''}" data-i18n="footer.txTerms">Điều Khoản Giao Dịch</a>
                    <a href="${pageContext.request.contextPath}/info?page=payment-policy"
                       class="svc-info-nav-link ${activeInfoPage == 'payment-policy' ? 'active' : ''}" data-i18n="footer.paymentPolicy">Chính Sách Thanh Toán</a>
                    <a href="${pageContext.request.contextPath}/info?page=privacy-policy"
                       class="svc-info-nav-link ${activeInfoPage == 'privacy-policy' ? 'active' : ''}" data-i18n="footer.privacyPolicy">Chính Sách Bảo Mật</a>
                    <a href="${pageContext.request.contextPath}/info?page=theater-rules"
                       class="svc-info-nav-link ${activeInfoPage == 'theater-rules' ? 'active' : ''}" data-i18n="footer.theaterRules">Những Quy Định Tại Rạp Phim</a>
                    <a href="${pageContext.request.contextPath}/info?page=faq"
                       class="svc-info-nav-link ${activeInfoPage == 'faq' ? 'active' : ''}" data-i18n="footer.faq">Câu Hỏi Thường Gặp</a>
                </nav>
            </aside>

            <!-- SHARP-EDGE RIGHT CONTENT PANE -->
            <article class="svc-info-article">
                <c:choose>
                    <c:when test="${activeInfoPage == 'about'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                            <h1 class="svc-info-title" data-i18n="info.aboutTitle">Giới Thiệu Starlight View Cinema (SVC)</h1>
                        </header>
                        <div class="svc-info-media">
                            <img src="https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?auto=format&fit=crop&w=1400&q=80"
                                 alt="Starlight View Cinema Auditorium">
                        </div>
                        <div class="svc-info-prose">
                            <p data-i18n="info.aboutP1">
                                Starlight View Cinema (SVC) là hệ thống cụm rạp chiếu phim thế hệ mới tại Việt Nam, tiên phong kiến tạo không gian điện ảnh chuẩn quốc tế kết hợp công nghệ trình chiếu IMAX, 4DX, 3D và 2D sắc nét cùng hệ thống âm thanh vòm sống động.
                            </p>
                            <p data-i18n="info.aboutP2">
                                Với sứ mệnh mang điện ảnh đỉnh cao đến gần hơn với khán giả tại Hà Nội, TP. Hồ Chí Minh và Hải Phòng, SVC không ngừng đầu tư cơ sở vật chất hiện đại, ghế ngồi công thái học và dịch vụ chăm sóc khách hàng tận tâm.
                            </p>
                            <p data-i18n="info.aboutP3">
                                Bên cạnh các suất chiếu bom tấn thương mại, SVC còn đồng hành cùng các liên hoan phim độc lập, chương trình đào tạo nhà làm phim trẻ và các sự kiện văn hóa cộng đồng trên toàn quốc.
                            </p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'online-utils'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">DIGITAL SERVICES</span>
                            <h1 class="svc-info-title" data-i18n="footer.onlineUtils">Tiện Ích Online</h1>
                        </header>
                        <div class="svc-info-prose">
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
                    </c:when>

                    <c:when test="${activeInfoPage == 'gift-card'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">SVC GIFTING</span>
                            <h1 class="svc-info-title" data-i18n="footer.giftCard">Thẻ Quà Tặng SVC</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>Thẻ Quà Tặng Starlight View Cinema là món quà tinh tế dành tặng người thân, bạn bè hoặc đối tác doanh nghiệp trong các dịp đặc biệt.</p>
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>Mệnh Giá Linh Hoạt</h3>
                                    <p>Hỗ trợ các mệnh giá từ 200.000đ, 500.000đ đến 1.000.000đ, sử dụng thanh toán vé xem phim và bắp nước.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Hiệu Lực Toàn Hệ Thống</h3>
                                    <p>Áp dụng tại tất cả các cụm rạp SVC trên toàn quốc và trên cổng đặt vé trực tuyến.</p>
                                </div>
                            </div>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'careers'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">JOIN OUR TEAM</span>
                            <h1 class="svc-info-title" data-i18n="footer.careers">Tuyển Dụng SVC</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>SVC chào đón những ứng viên đam mê điện ảnh và dịch vụ khách hàng gia nhập đội ngũ vận hành rạp chuyên nghiệp.</p>
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>Nhân Viên Phục Vụ Rạp (Part-time / Full-time)</h3>
                                    <p>Địa điểm: Hà Nội, TP. Hồ Chí Minh, Hải Phòng. Môi trường trẻ trung, ca làm linh hoạt.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Kỹ Thuật Viên Phòng Chiếu</h3>
                                    <p>Vận hành hệ thống máy chiếu IMAX/4DX/3D và âm thanh rạp theo tiêu chuẩn quốc tế.</p>
                                </div>
                            </div>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'ads'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">MEDIA &amp; ADVERTISING</span>
                            <h1 class="svc-info-title" data-i18n="footer.ads">Liên Hệ Quảng Cáo SVC</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>Tiếp cận hàng triệu lượt khán giả yêu điện ảnh mỗi tháng thông qua hệ thống màn hình LED sảnh chờ, TVC trước giờ chiếu và sự kiện ra mắt phim tại SVC.</p>
                            <p><strong>Liên hệ bộ phận Kinh doanh Quảng cáo:</strong> ads@svc.vn · Hotline: 1900 6017 (Nhánh 2).</p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'partners'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">PARTNERSHIP</span>
                            <h1 class="svc-info-title" data-i18n="footer.partners">Dành Cho Đối Tác</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>SVC cung cấp giải pháp thuê phòng chiếu riêng (Private Screening), tổ chức hội nghị doanh nghiệp, workshop và hợp tác phát hành phim.</p>
                            <p><strong>Email hợp tác:</strong> partnership@svc.vn · Giờ làm việc: 08:30 - 17:30 (Thứ 2 - Thứ 6).</p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'terms'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">LEGAL</span>
                            <h1 class="svc-info-title" data-i18n="footer.terms">Điều Khoản Chung</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>Khi truy cập và sử dụng website Starlight View Cinema (SVC), khách hàng đồng ý tuân thủ các quy định về bản quyền nội dung, quyền sở hữu trí tuệ và quy tắc ứng xử trên nền tảng.</p>
                            <p>SVC có quyền cập nhật, điều chỉnh các điều khoản mà không cần thông báo trước; phiên bản mới nhất luôn được niêm yết công khai tại trang này.</p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'transaction-terms'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">TRANSACTIONS</span>
                            <h1 class="svc-info-title" data-i18n="footer.txTerms">Điều Khoản Giao Dịch</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>Vé xem phim sau khi thanh toán thành công sẽ được cấp mã đặt chỗ duy nhất. Khách hàng có trách nhiệm bảo mật mã vé khi đến rạp.</p>
                            <p>Hệ thống giữ ghế tạm thời trong vòng 10 phút trong quá trình thanh toán; quá thời gian trên, ghế sẽ tự động được giải phóng.</p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'payment-policy'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">PAYMENTS</span>
                            <h1 class="svc-info-title" data-i18n="footer.paymentPolicy">Chính Sách Thanh Toán</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>SVC hỗ trợ thanh toán qua thẻ nội địa Napas, thẻ quốc tế Visa/Mastercard và ví điện tử phổ biến (VNPAY, MoMo) với chuẩn mã hóa bảo mật giao dịch.</p>
                            <p>Mọi giao dịch lỗi do đường truyền ngân hàng sẽ được đối soát và hoàn tiền trong vòng 3–7 ngày làm việc.</p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'privacy-policy'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">PRIVACY</span>
                            <h1 class="svc-info-title" data-i18n="footer.privacyPolicy">Chính Sách Bảo Mật</h1>
                        </header>
                        <div class="svc-info-prose">
                            <p>SVC cam kết bảo vệ thông tin cá nhân của thành viên bao gồm họ tên, email, số điện thoại và lịch sử giao dịch. Dữ liệu chỉ được sử dụng cho mục đích cung cấp dịch vụ đặt vé và chăm sóc khách hàng.</p>
                            <p>Chúng tôi không chia sẻ hoặc bán thông tin khách hàng cho bên thứ ba khi chưa có sự đồng ý của chủ tài khoản.</p>
                        </div>
                    </c:when>

                    <c:when test="${activeInfoPage == 'theater-rules'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">CINEMA ETIQUETTE</span>
                            <h1 class="svc-info-title" data-i18n="footer.theaterRules">Những Quy Định Tại Rạp Phim</h1>
                        </header>
                        <div class="svc-info-prose">
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>1. Quy định độ tuổi</h3>
                                    <p>Xuất trình giấy tờ tùy thân khi xem các phim phân loại T13, T16, T18. Phim P dành cho mọi lứa tuổi.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>2. Không quay phim, chụp ảnh</h3>
                                    <p>Chuyển điện thoại sang chế độ im lặng; nghiêm cấm ghi hình màn chiếu dưới mọi hình thức.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>3. Đồ ăn &amp; thức uống</h3>
                                    <p>Không mang thức ăn, đồ uống bên ngoài vào phòng chiếu để giữ vệ sinh chung.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>4. Chính sách đổi vé</h3>
                                    <p>Hỗ trợ đổi suất chiếu tại quầy trước giờ chiếu tối thiểu 120 phút; vé đã mua không hoàn tiền.</p>
                                </div>
                            </div>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">HELP CENTER</span>
                            <h1 class="svc-info-title" data-i18n="footer.faq">Câu Hỏi Thường Gặp (FAQ)</h1>
                        </header>
                        <div class="svc-info-prose">
                            <div class="svc-info-grid-blocks">
                                <div class="svc-info-block">
                                    <h3>Làm sao để lấy lại mật khẩu?</h3>
                                    <p>Nhấn vào nút Thành viên ở góc phải, chọn "Quên mật khẩu?", nhập email đã đăng ký và xác thực mã OTP 6 số.</p>
                                </div>
                                <div class="svc-info-block">
                                    <h3>Tôi có thể đến rạp trước bao lâu?</h3>
                                    <p>Khuyến khích có mặt trước giờ chiếu 15 phút để soát vé và nhận bắp nước.</p>
                                </div>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </article>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
