<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container">
        <c:if test="${not empty checkoutError}">
            <div class="svc-seat-alert visible" style="margin-bottom: 18px;">
                <i class="ti ti-alert-triangle"></i>
                <span><c:out value="${checkoutError}"/></span>
            </div>
        </c:if>

        <form id="svcCheckoutForm" action="${pageContext.request.contextPath}/booking/qr" method="post" class="svc-checkout-grid">
            <input type="hidden" name="showtimeId" value="${showtime.showtimeId}">
            <input type="hidden" name="seatIds" value="<c:out value='${seatIdsJoined}'/>">
            <input type="hidden" name="audienceType" value="<c:out value='${audienceType}'/>">
            <input type="hidden" name="comboData" value="<c:out value='${comboData}'/>">

            <!-- LEFT COLUMN: MOVIE INFO & PAYMENT SUMMARY (Image 2 Style) -->
            <div class="svc-checkout-left">
                <section class="svc-checkout-card">
                    <h2 class="svc-checkout-heading" data-i18n="booking.movieInfoTitle">Thông tin phim</h2>
                    <div class="svc-checkout-info-grid">
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.movieLabel">Phim</span>
                            <strong class="svc-movie-title"
                                    data-title-vi="<c:out value='${showtime.movieTitle}'/>"
                                    data-title-en="<c:out value='${showtime.movieEnTitle}'/>">
                                <c:out value="${showtime.movieTitle}"/>
                            </strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.showDateTimeLabel">Ngày giờ chiếu</span>
                            <strong>
                                <span style="color: var(--svc-gold);"><c:out value="${showtime.formattedStartTime}"/></span>
                                - <fmt:formatDate value="${showtime.showDate}" pattern="dd/MM/yyyy"/>
                            </strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="${ticketCount == 1 ? 'booking.seatLabel' : 'booking.seatsLabel'}">Ghế</span>
                            <strong><c:out value="${seatLabels}"/></strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.formatLabel">Định dạng</span>
                            <strong><c:out value="${showtime.roomType}"/></strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.roomLabel">Phòng chiếu</span>
                            <strong class="svc-room-name"><c:out value="${showtime.roomName}"/></strong>
                        </div>
                    </div>
                </section>

                <section class="svc-checkout-card">
                    <h2 class="svc-checkout-heading" data-i18n="booking.paymentInfoTitle">Thông tin thanh toán</h2>
                    <div class="svc-tx-table-wrap">
                    <table class="svc-tx-table">
                        <thead>
                            <tr>
                                <th data-i18n="booking.colItem">Danh mục</th>
                                <th data-i18n="booking.colQty">Số lượng</th>
                                <th data-i18n="booking.colTotal">Tổng tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td><span data-i18n="${ticketCount == 1 ? 'booking.seatLabel' : 'booking.seatsLabel'}">Ghế</span> (<c:out value="${seatLabels}"/>)</td>
                                <td><c:out value="${ticketCount}"/></td>
                                <td style="color: var(--svc-gold); font-weight: 700;">
                                    <fmt:formatNumber value="${ticketTotal}" type="number" groupingUsed="true"/>đ
                                </td>
                            </tr>
                            <c:forEach var="item" items="${selectedCombos}">
                                <tr>
                                    <td class="svc-movie-title"
                                        data-title-vi="<c:out value='${item.combo.comboName}'/>"
                                        data-title-en="<c:out value='${item.combo.comboNameEn}'/>">
                                        <c:out value="${item.combo.comboName}"/>
                                    </td>
                                    <td><c:out value="${item.quantity}"/></td>
                                    <td style="color: var(--svc-gold); font-weight: 700;">
                                        <fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true"/>đ
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    </div>
                </section>
            </div>

            <!-- RIGHT COLUMN: PAYMENT METHODS & TERMS (Image 2 Style) -->
            <aside class="svc-checkout-card svc-checkout-right">
                <h2 class="svc-checkout-heading" data-i18n="booking.paymentMethodTitle">Phương thức thanh toán</h2>

                <div class="svc-pm-list">
                    <label class="svc-pm-option active">
                        <input type="radio" name="paymentMethod" value="VietQR" checked>
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/vietqr.png" alt="VietQR" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">VietQR</span>
                    </label>
                    <label class="svc-pm-option">
                        <input type="radio" name="paymentMethod" value="VNPAY">
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/vnpay.png" alt="VNPAY" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">VNPAY</span>
                    </label>
                    <label class="svc-pm-option">
                        <input type="radio" name="paymentMethod" value="Viettel Money">
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/viettel-money.png" alt="Viettel Money" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">Viettel Money</span>
                    </label>
                    <label class="svc-pm-option">
                        <input type="radio" name="paymentMethod" value="MoMo">
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/momo.webp" alt="MoMo" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">MoMo</span>
                    </label>
                </div>

                <div class="svc-cost-breakdown">
                    <h3 class="svc-checkout-heading" style="font-size: 1rem;" data-i18n="booking.costTitle">Chi phí</h3>
                    <c:if test="${not empty pricingBreakdown.appliedRules}">
                        <div class="svc-checkout-rules">
                            <c:forEach var="rule" items="${pricingBreakdown.appliedRules}">
                                <span class="svc-pricing-pill svc-pricing-pill--sm">
                                    <span class="svc-movie-title"
                                          data-title-vi="<c:out value='${rule.ruleName}'/>"
                                          data-title-en="<c:out value='${rule.ruleNameEn}'/>"><c:out value="${rule.ruleName}"/></span>
                                    (<fmt:formatNumber value="${rule.adjustmentValue}" type="number" groupingUsed="true"/>đ)
                                </span>
                            </c:forEach>
                        </div>
                    </c:if>
                    <div class="svc-cost-row">
                        <span data-i18n="booking.ticketSubtotalLabel">Tiền vé</span>
                        <strong><fmt:formatNumber value="${ticketTotal}" type="number" groupingUsed="true"/>đ</strong>
                    </div>
                    <c:if test="${comboTotal > 0}">
                        <div class="svc-cost-row">
                            <span data-i18n="booking.comboSubtotalLabel">Tiền bắp nước</span>
                            <strong><fmt:formatNumber value="${comboTotal}" type="number" groupingUsed="true"/>đ</strong>
                        </div>
                    </c:if>
                    <div class="svc-cost-row">
                        <span data-i18n="booking.feeLabel">Phí</span>
                        <strong>0đ</strong>
                    </div>
                    <div class="svc-cost-row svc-cost-total">
                        <span data-i18n="booking.grandTotalLabel">Tổng cộng</span>
                        <strong style="color: var(--svc-gold);">
                            <fmt:formatNumber value="${totalAmount}" type="number" groupingUsed="true"/>đ
                        </strong>
                    </div>
                </div>

                <label class="svc-terms-check">
                    <input type="checkbox" name="agreeTerms" id="svcAgreeTermsCheckbox" required>
                    <span>
                        <span data-i18n="booking.agreePrefix">Tôi xác nhận các thông tin đã chính xác và đồng ý với</span>
                        <a href="${pageContext.request.contextPath}/info?page=payment-policy" target="_blank" data-i18n="footer.paymentPolicy">Chính Sách Thanh Toán</a>
                        &amp;
                        <a href="${pageContext.request.contextPath}/info?page=transaction-terms" target="_blank" data-i18n="footer.txTerms">Điều Khoản Giao Dịch</a>.
                    </span>
                </label>

                <button type="submit" class="svc-btn-red svc-checkout-submit" id="svcConfirmPayBtn" disabled data-i18n="booking.payBtn">Thanh toán</button>
                <a href="${pageContext.request.contextPath}/booking/seats?showtimeId=${showtime.showtimeId}" class="svc-checkout-back" data-i18n="booking.backBtn">Quay lại</a>
            </aside>
        </form>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=6"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
