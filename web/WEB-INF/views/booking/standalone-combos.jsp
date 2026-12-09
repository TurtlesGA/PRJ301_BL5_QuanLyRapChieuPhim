<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container" style="max-width: 960px;">
        <div class="svc-marquee-heading" style="margin-bottom: 12px;">
            <span class="svc-marquee-lines"></span>
            <h1 class="svc-marquee-title" data-i18n="combos.pageTitle">ĐẶT COMBO BẮP NƯỚC RIÊNG</h1>
            <span class="svc-marquee-lines"></span>
        </div>
        <p style="text-align: center; color: var(--svc-muted); margin-bottom: 24px;" data-i18n="combos.pageSubtitle">
            Đặt trước combo bắp nước không cần mua vé, nhận mã QR lấy đồ nhanh tại quầy SVC! (Tối đa 8 phần mỗi món)
        </p>

        <c:if test="${not empty comboError}">
            <div class="svc-seat-alert visible" style="margin-bottom: 18px;">
                <i class="ti ti-alert-triangle"></i>
                <span><c:out value="${comboError}"/></span>
            </div>
        </c:if>

        <div class="svc-combo-list" id="svcStandaloneComboList" data-ticket-total="0">
            <c:forEach var="cb" items="${combos}">
                <article class="svc-combo-card" data-combo-id="${cb.comboId}" data-price="${cb.price}">
                    <div class="svc-combo-thumb">
                        <img src="<c:out value='${cb.imageUrl}'/>" alt="<c:out value='${cb.comboName}'/>" loading="lazy">
                        <c:if test="${not empty cb.badgeText}">
                            <span class="svc-combo-badge"><c:out value="${cb.badgeText}"/></span>
                        </c:if>
                    </div>
                    <div class="svc-combo-info">
                        <h2 class="svc-combo-name svc-movie-title"
                            data-title-vi="<c:out value='${cb.comboName}'/>"
                            data-title-en="<c:out value='${cb.comboNameEn}'/>">
                            <c:out value="${cb.comboName}"/>
                        </h2>
                        <p class="svc-combo-desc svc-movie-desc"
                           data-desc-vi="<c:out value='${cb.description}'/>"
                           data-desc-en="<c:out value='${cb.descriptionEn}'/>">
                            <c:out value="${cb.description}"/>
                        </p>
                        <div class="svc-combo-price">
                            <fmt:formatNumber value="${cb.price}" type="number" groupingUsed="true"/>đ
                        </div>
                    </div>
                    <div class="svc-combo-stepper">
                        <button type="button" class="svc-qty-btn svc-qty-minus" disabled><i class="ti ti-minus"></i></button>
                        <span class="svc-qty-val">0</span>
                        <button type="button" class="svc-qty-btn svc-qty-plus"><i class="ti ti-plus"></i></button>
                    </div>
                </article>
            </c:forEach>
        </div>

        <form class="svc-seat-summary-bar" style="margin-top: 24px;" action="${pageContext.request.contextPath}/combos/checkout" method="post">
            <input type="hidden" name="comboData" id="svcComboDataInput" value="">
            <div class="svc-seat-summary-left">
                <div>
                    <span data-i18n="booking.comboSubtotalLabel">Tiền bắp nước:</span>
                    <strong id="svcComboTotalText" style="color: var(--svc-gold); font-size: 1.15rem;">0đ</strong>
                </div>
            </div>
            <div class="svc-seat-summary-actions">
                <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-btn-ghost" data-i18n="booking.backHomeBtn">Về Trang Chủ</a>
                <button type="submit" class="svc-btn-red svc-seat-submit-btn" id="svcStandaloneContinueBtn" disabled data-i18n="booking.continueBtn">Tiếp tục</button>
            </div>
        </form>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=6"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
