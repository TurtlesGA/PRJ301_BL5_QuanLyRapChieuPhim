<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container">
        <!-- TOP INFO + 10:00 TIMER (Image 1 Style) -->
        <div class="svc-seat-header-bar">
            <div class="svc-seat-show-info">
                <span data-i18n="booking.showtimeLabel">Giờ chiếu:</span>
                <strong><c:out value="${showtime.formattedStartTime}"/></strong>
                <span style="color: var(--svc-muted);">· <fmt:formatDate value="${showtime.showDate}" pattern="dd/MM/yyyy"/></span>
                <span class="svc-badge svc-movie-title"
                      data-title-vi="<c:out value='${showtime.movieTitle}'/>"
                      data-title-en="<c:out value='${showtime.movieEnTitle}'/>">
                    <c:out value="${showtime.movieTitle}"/>
                </span>
            </div>
            <div class="svc-seat-timer-box" id="svcSeatTimerBox" data-expire-url="${pageContext.request.contextPath}/booking/showtimes?movieId=${showtime.movieId}">
                <span data-i18n="booking.seatTimerLabel">Thời gian chọn ghế:</span>
                <strong id="svcCountdownClock" data-expires-at="${holdExpiresAtMs}">10:00</strong>
            </div>
        </div>

        <!-- CURVED CINEMA SCREEN WITH LIGHT CAST -->
        <div class="svc-screen-stage">
            <div class="svc-screen-visual">
                <div class="svc-screen-bar"></div>
                <div class="svc-screen-light"></div>
            </div>
            <div class="svc-screen-room-name">
                <span class="svc-room-name"><c:out value="${showtime.roomName}"/></span> · <span data-i18n="booking.maxSeatsNote">Tối đa 10 ghế / giao dịch</span>
            </div>
        </div>

        <!-- INLINE RULE / VALIDATION ALERT -->
        <div class="svc-seat-alert ${not empty seatError ? 'visible' : ''}" id="svcSeatAlert">
            <i class="ti ti-alert-triangle"></i>
            <span id="svcSeatAlertText"><c:out value="${seatError}"/></span>
        </div>

        <!-- SEAT MATRIX -->
        <div class="svc-seat-map-scroll">
            <div class="svc-seat-matrix" id="svcSeatMatrix"
                 data-showtime-id="${showtime.showtimeId}"
                 data-base-price="${showtime.basePrice}"
                 data-base-adj="${pricingBreakdown.perTicketAdjustment}"
                 data-u22-adj="${pricingBreakdown.u22DiscountAmount}">
                <c:forEach var="entry" items="${seatsByRow}">
                    <div class="svc-seat-row" data-row="${entry.key}">
                        <c:forEach var="seat" items="${entry.value}">
                            <c:choose>
                                <c:when test="${seat.hidden}">
                                    <span class="svc-seat-btn svc-seat--hidden" aria-hidden="true"></span>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="seatUnavailable" value="${seat.booked or seat.lockedByOther or not seat.active}"/>
                                    <button type="button"
                                            class="svc-seat-btn svc-seat--${seat.seatType.toLowerCase()} ${seat.booked ? 'is-booked' : (seat.lockedByOther ? 'is-locked-other' : (not seat.active ? 'is-disabled' : ''))}"
                                            data-seat-id="${seat.seatId}"
                                            data-row="${seat.seatRow}"
                                            data-col="${seat.seatNumber}"
                                            data-label="${seat.label}"
                                            data-type="${seat.seatType}"
                                            data-price="${showtime.basePrice + seat.priceModifier}"
                                            ${seatUnavailable ? 'disabled' : ''}>
                                        <c:choose>
                                            <c:when test="${seat.booked}">
                                                <i class="ti ti-x"></i>
                                            </c:when>
                                            <c:when test="${seat.lockedByOther}">
                                                <i class="ti ti-lock"></i>
                                            </c:when>
                                            <c:when test="${not seat.active}">
                                                <i class="ti ti-tool"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <c:out value="${seat.label}"/>
                                            </c:otherwise>
                                        </c:choose>
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </div>
                </c:forEach>
            </div>
        </div>

        <!-- LEGEND (Image 1 Style) -->
        <div class="svc-seat-legend">
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-booked"><i class="ti ti-x"></i></span>
                <span data-i18n="booking.legendBooked">Đã đặt</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-locked"><i class="ti ti-lock"></i></span>
                <span data-i18n="booking.legendLocked">Đang được giữ</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-disabled"><i class="ti ti-tool"></i></span>
                <span data-i18n="booking.legendMaintenance">Bảo trì / Hỏng</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-selected"></span>
                <span data-i18n="booking.legendSelected">Ghế bạn chọn</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-standard"></span>
                <span data-i18n="booking.legendStandard">Ghế thường</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-vip"></span>
                <span data-i18n="booking.legendVip">Ghế VIP</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-couple"></span>
                <span data-i18n="booking.legendCouple">Ghế đôi</span>
            </div>
        </div>

        <!-- DYNAMIC PRICING -->
        <div class="svc-pricing-banner">
            <div class="svc-pricing-rules-list">
                <span class="svc-pricing-label" data-i18n="booking.pricingActiveLabel">Giá vé động:</span>
                <c:forEach var="rule" items="${pricingBreakdown.appliedRules}">
                    <span class="svc-pricing-pill">
                        <span class="svc-movie-title"
                              data-title-vi="<c:out value='${rule.ruleName}'/>"
                              data-title-en="<c:out value='${rule.ruleNameEn}'/>">
                            <c:out value="${rule.ruleName}"/>
                        </span>
                        <c:choose>
                            <c:when test="${rule.adjustmentType == 'PERCENT'}">
                                (${rule.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${rule.adjustmentValue}" maxFractionDigits="1"/>%)
                            </c:when>
                            <c:otherwise>
                                (${rule.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${rule.adjustmentValue}" type="number" groupingUsed="true"/>đ)
                            </c:otherwise>
                        </c:choose>
                    </span>
                </c:forEach>
            </div>
            <label class="svc-audience-picker">
                <span data-i18n="booking.audienceLabel">Đối tượng:</span>
                <select id="svcAudienceSelect" class="svc-audience-select">
                    <option value="STANDARD" data-adj="0" data-i18n="booking.audienceStandard">Người lớn (Chuẩn)</option>
                    <c:forEach var="opt" items="${pricingBreakdown.audienceOptions}">
                        <option value="<c:out value='${opt.code}'/>"
                                data-adj="${opt.adjustmentAmount}"
                                class="svc-movie-title"
                                data-title-vi="<c:out value='${opt.nameVi}'/> (${opt.adjustmentAmount > 0 ? '+' : ''}<fmt:formatNumber value='${opt.adjustmentAmount}' type='number' groupingUsed='true'/>đ)"
                                data-title-en="<c:out value='${opt.nameEn}'/> (${opt.adjustmentAmount > 0 ? '+' : ''}<fmt:formatNumber value='${opt.adjustmentAmount}' type='number' groupingUsed='true'/>đ)">
                            <c:out value="${opt.nameVi}"/> (${opt.adjustmentAmount > 0 ? '+' : ''}<fmt:formatNumber value="${opt.adjustmentAmount}" type="number" groupingUsed="true"/>đ)
                        </option>
                    </c:forEach>
                </select>
            </label>
        </div>

        <!-- BOTTOM SUMMARY BAR -->
        <form class="svc-seat-summary-bar" id="svcSeatCheckoutForm" action="${pageContext.request.contextPath}/booking/combos" method="post">
            <input type="hidden" name="showtimeId" value="${showtime.showtimeId}">
            <input type="hidden" name="seatIds" id="svcSelectedSeatIds" value="">
            <input type="hidden" name="audienceType" id="svcAudienceInput" value="STANDARD">

            <div class="svc-seat-summary-left">
                <div>
                    <span data-i18n="booking.selectedSeatsLabel">Ghế đã chọn:</span>
                    <strong id="svcSelectedSeatsText" style="color: var(--svc-gold);">--</strong>
                </div>
                <div>
                    <span data-i18n="booking.totalLabel">Tổng tiền:</span>
                    <strong id="svcSelectedTotalText" style="color: var(--svc-gold);">0đ</strong>
                </div>
                <div id="svcMinPriceNote" style="display: none; font-size: 0.78rem; color: #fbbf24; margin-top: 2px;">
                    <i class="ti ti-info-circle"></i>
                    <span data-i18n="booking.minPriceApplied">Đã áp dụng giá vé tối thiểu 45.000đ/vé</span>
                </div>
            </div>

            <div class="svc-seat-summary-actions">
                <a href="${pageContext.request.contextPath}/booking/showtimes?movieId=${showtime.movieId}" class="svc-btn-ghost" data-i18n="booking.backBtn">Quay lại</a>
                <button type="submit" class="svc-btn-red svc-seat-submit-btn" id="svcProceedCheckoutBtn" disabled data-i18n="booking.continueBtn">Tiếp tục</button>
            </div>
        </form>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=9"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
