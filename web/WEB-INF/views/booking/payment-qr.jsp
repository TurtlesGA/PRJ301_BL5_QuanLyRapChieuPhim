<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container">
        <div class="svc-checkout-grid">
            <!-- LEFT COLUMN: ORDER INFO (Image 3 Style) -->
            <div class="svc-checkout-left">
                <section class="svc-checkout-card">
                    <h2 class="svc-checkout-heading" data-i18n="booking.movieInfoTitle">Thông tin phim</h2>
                    <div class="svc-checkout-info-grid">
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.movieLabel">Phim</span>
                            <strong class="svc-movie-title"
                                    data-title-vi="<c:out value='${booking.movieTitle}'/>"
                                    data-title-en="<c:out value='${booking.movieEnTitle}'/>">
                                <c:out value="${booking.movieTitle}"/>
                            </strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.showDateTimeLabel">Ngày giờ chiếu</span>
                            <strong>
                                <span style="color: var(--svc-gold);"><c:out value="${booking.formattedStartTime}"/></span>
                                - <fmt:formatDate value="${booking.showDate}" pattern="dd/MM/yyyy"/>
                            </strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="${booking.ticketCount == 1 ? 'booking.seatLabel' : 'booking.seatsLabel'}">Ghế</span>
                            <strong><c:out value="${booking.seatLabels}"/></strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.formatLabel">Định dạng</span>
                            <strong><c:out value="${booking.roomType}"/></strong>
                        </div>
                        <div>
                            <span class="svc-checkout-label" data-i18n="booking.roomLabel">Phòng chiếu</span>
                            <strong class="svc-room-name"><c:out value="${booking.roomName}"/></strong>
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
                                <td><span data-i18n="${booking.ticketCount == 1 ? 'booking.seatLabel' : 'booking.seatsLabel'}">Ghế</span> (<c:out value="${booking.seatLabels}"/>)</td>
                                <td><c:out value="${booking.ticketCount}"/></td>
                                <td style="color: var(--svc-gold); font-weight: 700;">
                                    <fmt:formatNumber value="${booking.ticketTotal}" type="number" groupingUsed="true"/>đ
                                </td>
                            </tr>
                            <c:if test="${not empty booking.comboSummary}">
                                <tr>
                                    <td><span data-i18n="booking.comboSummaryLabel">Bắp nước:</span> <c:out value="${booking.comboSummary}"/></td>
                                    <td><c:out value="${booking.comboCount}"/></td>
                                    <td style="color: var(--svc-gold); font-weight: 700;">
                                        <fmt:formatNumber value="${booking.comboTotal}" type="number" groupingUsed="true"/>đ
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                    </div>
                </section>
            </div>

            <!-- RIGHT COLUMN: QR CODE + MOCK CONFIRM / CANCEL (Images 3 & 4) -->
            <aside class="svc-checkout-card svc-qr-panel">
                <div class="svc-qr-method-tag">
                    <i class="ti ti-qrcode"></i>
                    <span data-i18n="booking.qrTitle">Quét mã thanh toán</span>
                    <c:choose>
                        <c:when test="${booking.paymentMethod == 'VietQR'}">
                            <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/vietqr.png" alt="VietQR" class="svc-pm-logo-img"></span>
                        </c:when>
                        <c:when test="${booking.paymentMethod == 'VNPAY'}">
                            <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/vnpay.png" alt="VNPAY" class="svc-pm-logo-img"></span>
                        </c:when>
                        <c:when test="${booking.paymentMethod == 'Viettel Money'}">
                            <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/viettel-money.png" alt="Viettel Money" class="svc-pm-logo-img"></span>
                        </c:when>
                        <c:when test="${booking.paymentMethod == 'MoMo'}">
                            <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/momo.webp" alt="MoMo" class="svc-pm-logo-img"></span>
                        </c:when>
                    </c:choose>
                    <strong><c:out value="${booking.paymentMethod}"/></strong>
                </div>

                <div class="svc-qr-box">
                    <img src="https://api.qrserver.com/v1/create-qr-code/?size=240x240&data=https%3A%2F%2Fyoutu.be%2FdQw4w9WgXcQ%3Flist%3DRDdQw4w9WgXcQ"
                         alt="QR Payment" class="svc-qr-img">
                </div>

                <div class="svc-qr-timer">
                    <span data-i18n="booking.qrExpireLabel">Thời gian thanh toán:</span>
                    <strong id="svcQrCountdown" data-expires-at="${booking.expiresAtMs}" style="color: var(--svc-gold);">10:00</strong>
                </div>

                <div class="svc-qr-order-details">
                    <div class="svc-cost-row">
                        <span data-i18n="booking.orderCodeLabel">Mã đơn hàng</span>
                        <strong>#<c:out value="${booking.bookingCode}"/></strong>
                    </div>
                    <div class="svc-cost-row">
                        <span data-i18n="booking.amountLabel">Số tiền thanh toán</span>
                        <strong style="color: var(--svc-gold); font-size: 1.1rem;">
                            <fmt:formatNumber value="${booking.totalAmount}" type="number" groupingUsed="true"/>đ
                        </strong>
                    </div>
                    <div class="svc-cost-row">
                        <span data-i18n="booking.transferNoteLabel">Nội dung chuyển khoản</span>
                        <span class="svc-transfer-chip">SVC <c:out value="${booking.bookingCode}"/></span>
                    </div>
                </div>

                <p class="svc-qr-hint" data-i18n="booking.qrDemoHint">
                    Quét mã QR hoặc bấm "Tôi Đã Chuyển Khoản Thành Công" để mô phỏng hoàn tất đơn vé (hoặc "Hủy Thanh Toán" để giải phóng ghế).
                </p>

                <div class="svc-qr-actions">
                    <form action="${pageContext.request.contextPath}/booking/confirm" method="post" style="flex: 1;">
                        <input type="hidden" name="bookingCode" value="<c:out value='${booking.bookingCode}'/>">
                        <button type="submit" class="svc-btn-success">
                            <i class="ti ti-circle-check"></i>
                            <span data-i18n="booking.confirmTransferBtn">Tôi Đã Chuyển Khoản Thành Công</span>
                        </button>
                    </form>

                    <form action="${pageContext.request.contextPath}/booking/cancel" method="post">
                        <input type="hidden" name="bookingCode" value="<c:out value='${booking.bookingCode}'/>">
                        <button type="submit" class="svc-btn-cancel-outline">
                            <i class="ti ti-x"></i>
                            <span data-i18n="booking.cancelPaymentBtn">Hủy Thanh Toán</span>
                        </button>
                    </form>
                </div>
            </aside>
        </div>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=3"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
