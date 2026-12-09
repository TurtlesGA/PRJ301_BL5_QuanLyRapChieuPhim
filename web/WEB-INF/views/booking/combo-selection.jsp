<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container" style="max-width: 960px;">
        <div class="svc-seat-header-bar">
            <div class="svc-seat-show-info">
                <span class="svc-badge svc-movie-title"
                      data-title-vi="<c:out value='${showtime.movieTitle}'/>"
                      data-title-en="<c:out value='${showtime.movieEnTitle}'/>">
                    <c:out value="${showtime.movieTitle}"/>
                </span>
                <span><c:out value="${showtime.formattedStartTime}"/> - <fmt:formatDate value="${showtime.showDate}" pattern="dd/MM/yyyy"/></span>
                <span style="color: var(--svc-muted);">· <span class="svc-room-name"><c:out value="${showtime.roomName}"/></span></span>
                <span class="svc-badge svc-badge-gold"><c:out value="${seatLabels}"/></span>
            </div>
            <div class="svc-seat-timer-box" id="svcComboTimerBox" data-expire-url="${pageContext.request.contextPath}/booking/showtimes?movieId=${showtime.movieId}">
                <span data-i18n="booking.seatTimerLabel">Thời gian chọn ghế:</span>
                <strong id="svcComboCountdown" data-expires-at="${holdExpiresAtMs}">10:00</strong>
            </div>
        </div>

        <div class="svc-marquee-heading" style="margin-bottom: 12px;">
            <span class="svc-marquee-lines"></span>
            <h1 class="svc-marquee-title" data-i18n="booking.comboPageTitle">COMBO - BẮP NƯỚC</h1>
            <span class="svc-marquee-lines"></span>
        </div>
        <p style="text-align: center; color: var(--svc-muted); margin-bottom: 24px;" data-i18n="booking.comboSubtitle">
            Bắp thơm nước ngọt mời bạn chọn nha! (Tối đa 8 phần mỗi món)
        </p>

        <div class="svc-combo-list" id="svcComboList" data-ticket-total="${ticketTotal}">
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
                        <button type="button" class="svc-qty-btn svc-qty-minus" aria-label="Decrease" disabled>
                            <i class="ti ti-minus"></i>
                        </button>
                        <span class="svc-qty-val">0</span>
                        <button type="button" class="svc-qty-btn svc-qty-plus" aria-label="Increase">
                            <i class="ti ti-plus"></i>
                        </button>
                    </div>
                </article>
            </c:forEach>
        </div>

        <form class="svc-seat-summary-bar" style="margin-top: 24px;" id="svcComboCheckoutForm" action="${pageContext.request.contextPath}/booking/checkout" method="post">
            <input type="hidden" name="showtimeId" value="${showtime.showtimeId}">
            <input type="hidden" name="seatIds" value="<c:out value='${seatIdsJoined}'/>">
            <input type="hidden" name="audienceType" value="<c:out value='${audienceType}'/>">
            <input type="hidden" name="comboData" id="svcComboDataInput" value="">

            <div class="svc-seat-summary-left">
                <div>
                    <span data-i18n="booking.ticketSubtotalLabel">Tiền vé:</span>
                    <strong style="color: #e5e7eb;"><fmt:formatNumber value="${ticketTotal}" type="number" groupingUsed="true"/>đ</strong>
                    <span style="margin: 0 8px; color: var(--svc-muted);">·</span>
                    <span data-i18n="booking.comboSubtotalLabel">Tiền bắp nước:</span>
                    <strong id="svcComboTotalText" style="color: #e5e7eb;">0đ</strong>
                </div>
                <div>
                    <span data-i18n="booking.provisionalTotalLabel">Tạm tính:</span>
                    <strong id="svcGrandTotalText" style="color: var(--svc-gold); font-size: 1.15rem;">
                        <fmt:formatNumber value="${ticketTotal}" type="number" groupingUsed="true"/>đ
                    </strong>
                </div>
            </div>

            <div class="svc-seat-summary-actions">
                <a href="${pageContext.request.contextPath}/booking/seats?showtimeId=${showtime.showtimeId}" class="svc-btn-ghost" data-i18n="booking.backBtn">Quay lại</a>
                <button type="submit" class="svc-btn-red svc-seat-submit-btn" data-i18n="booking.continueBtn">Tiếp tục</button>
            </div>
        </form>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=6"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
