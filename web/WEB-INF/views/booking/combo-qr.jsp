<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container" style="max-width: 620px;">
        <aside class="svc-checkout-card svc-qr-panel">
            <div class="svc-qr-method-tag">
                <i class="ti ti-qrcode"></i>
                <span data-i18n="booking.qrTitle">Quét mã thanh toán</span>
                <c:choose>
                    <c:when test="${comboOrder.paymentMethod == 'VietQR'}">
                        <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/vietqr.png" alt="VietQR" class="svc-pm-logo-img"></span>
                    </c:when>
                    <c:when test="${comboOrder.paymentMethod == 'VNPAY'}">
                        <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/vnpay.png" alt="VNPAY" class="svc-pm-logo-img"></span>
                    </c:when>
                    <c:when test="${comboOrder.paymentMethod == 'Viettel Money'}">
                        <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/viettel-money.png" alt="Viettel Money" class="svc-pm-logo-img"></span>
                    </c:when>
                    <c:when test="${comboOrder.paymentMethod == 'MoMo'}">
                        <span class="svc-pm-logo-box svc-pm-logo-box--sm"><img src="${pageContext.request.contextPath}/assets/images/payment/momo.webp" alt="MoMo" class="svc-pm-logo-img"></span>
                    </c:when>
                </c:choose>
                <strong><c:out value="${comboOrder.paymentMethod}"/></strong>
            </div>

            <div class="svc-qr-box">
                <img src="https://api.qrserver.com/v1/create-qr-code/?size=240x240&data=https%3A%2F%2Fyoutu.be%2FdQw4w9WgXcQ%3Flist%3DRDdQw4w9WgXcQ"
                     alt="QR Payment" class="svc-qr-img">
            </div>

            <div class="svc-qr-timer">
                <span data-i18n="booking.qrExpireLabel">Thời gian thanh toán:</span>
                <strong id="svcQrCountdown" data-expires-at="${comboOrder.expiresAtMs}" style="color: var(--svc-gold);">10:00</strong>
            </div>

            <div class="svc-qr-order-details">
                <div class="svc-cost-row">
                    <span data-i18n="booking.orderCodeLabel">Mã đơn hàng</span>
                    <strong>#<c:out value="${comboOrder.orderCode}"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.comboSummaryLabel">Bắp nước</span>
                    <strong style="text-align: right;"><c:out value="${comboOrder.itemSummary}"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.amountLabel">Số tiền thanh toán</span>
                    <strong style="color: var(--svc-gold); font-size: 1.1rem;">
                        <fmt:formatNumber value="${comboOrder.totalAmount}" type="number" groupingUsed="true"/>đ
                    </strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.transferNoteLabel">Nội dung chuyển khoản</span>
                    <span class="svc-transfer-chip">SVC <c:out value="${comboOrder.orderCode}"/></span>
                </div>
            </div>

            <div class="svc-qr-actions">
                <form action="${pageContext.request.contextPath}/combos/confirm" method="post" style="flex: 1;">
                    <input type="hidden" name="orderCode" value="<c:out value='${comboOrder.orderCode}'/>">
                    <button type="submit" class="svc-btn-success">
                        <i class="ti ti-circle-check"></i>
                        <span data-i18n="booking.confirmTransferBtn">Tôi Đã Chuyển Khoản Thành Công</span>
                    </button>
                </form>

                <form action="${pageContext.request.contextPath}/combos/cancel" method="post">
                    <input type="hidden" name="orderCode" value="<c:out value='${comboOrder.orderCode}'/>">
                    <button type="submit" class="svc-btn-cancel-outline">
                        <i class="ti ti-x"></i>
                        <span data-i18n="booking.cancelPaymentBtn">Hủy Thanh Toán</span>
                    </button>
                </form>
            </div>
        </aside>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=6"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
