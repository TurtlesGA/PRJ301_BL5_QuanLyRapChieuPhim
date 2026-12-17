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
                    <c:set var="cp" value="${customInfoPages['about']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/about.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'careers' ? 'active' : ''}" data-info-panel="careers">
                    <c:set var="cp" value="${customInfoPages['careers']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/careers.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'ads' ? 'active' : ''}" data-info-panel="ads">
                    <c:set var="cp" value="${customInfoPages['ads']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">MEDIA &amp; ADVERTISING</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise>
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
                        </c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'partners' ? 'active' : ''}" data-info-panel="partners">
                    <c:set var="cp" value="${customInfoPages['partners']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/partners.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'terms' ? 'active' : ''}" data-info-panel="terms">
                    <c:set var="cp" value="${customInfoPages['terms']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/terms.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'transaction-terms' ? 'active' : ''}" data-info-panel="transaction-terms">
                    <c:set var="cp" value="${customInfoPages['transaction-terms']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/transaction-terms.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'payment-policy' ? 'active' : ''}" data-info-panel="payment-policy">
                    <c:set var="cp" value="${customInfoPages['payment-policy']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/payment-policy.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'privacy-policy' ? 'active' : ''}" data-info-panel="privacy-policy">
                    <c:set var="cp" value="${customInfoPages['privacy-policy']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/privacy-policy.jsp"/></c:otherwise>
                    </c:choose>
                </section>

                <section class="svc-info-panel ${activeInfoPage == 'theater-rules' ? 'active' : ''}" data-info-panel="theater-rules">
                    <c:set var="cp" value="${customInfoPages['theater-rules']}"/>
                    <c:choose>
                        <c:when test="${not empty cp}">
                            <header class="svc-info-header">
                                <span class="svc-info-kicker">STARLIGHT VIEW CINEMA</span>
                                <h1 class="svc-info-title">
                                    <span class="svc-lang-vi"><c:out value="${cp.titleVi}"/></span>
                                    <span class="svc-lang-en"><c:out value="${cp.titleEn}"/></span>
                                </h1>
                            </header>
                            <c:if test="${not empty cp.heroImageUrl}">
                                <div class="svc-info-hero"><img src="<c:out value='${cp.heroImageUrl}'/>" alt="<c:out value='${cp.titleVi}'/>" loading="lazy"></div>
                            </c:if>
                            <div class="svc-info-prose" style="white-space: pre-line;">
                                <div class="svc-lang-vi"><c:out value="${cp.contentVi}"/></div>
                                <div class="svc-lang-en"><c:out value="${cp.contentEn}"/></div>
                            </div>
                        </c:when>
                        <c:otherwise><jsp:include page="/WEB-INF/views/info/theater-rules.jsp"/></c:otherwise>
                    </c:choose>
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

<script src="${pageContext.request.contextPath}/assets/js/info.js?v=21"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
