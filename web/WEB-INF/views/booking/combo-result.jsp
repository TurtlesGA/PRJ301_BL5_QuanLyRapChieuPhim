<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container" style="max-width: 780px;">
        <section class="svc-checkout-card svc-result-card">
            <c:choose>
                <c:when test="${comboOrder.paymentStatus == 'PAID'}">
                    <div class="svc-result-icon svc-result-icon--paid"><i class="ti ti-circle-check"></i></div>
                    <h1 class="svc-result-title" data-i18n="combos.resultPaidTitle">Đặt Bắp Nước Thành Công!</h1>
                    <p class="svc-result-sub" data-i18n="combos.resultPaidDesc">Vui lòng đưa mã nhận đồ bên dưới cho nhân viên tại quầy F&amp;B SVC.</p>
                </c:when>
                <c:otherwise>
                    <div class="svc-result-icon svc-result-icon--cancelled"><i class="ti ti-circle-x"></i></div>
                    <h1 class="svc-result-title" data-i18n="booking.resultCancelledTitle">Đã Hủy Thanh Toán</h1>
                    <p class="svc-result-sub" data-i18n="booking.resultCancelledDesc">Đơn bắp nước đã được hủy và lưu vào Lịch Sử Giao Dịch.</p>
                </c:otherwise>
            </c:choose>

            <div class="svc-qr-order-details" style="text-align: left; margin-top: 20px;">
                <div class="svc-cost-row">
                    <span data-i18n="combos.pickupCodeLabel">Mã nhận đồ tại quầy</span>
                    <strong style="color: var(--svc-gold); font-size: 1.1rem;">#<c:out value="${comboOrder.orderCode}"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.comboSummaryLabel">Bắp nước</span>
                    <strong class="svc-movie-title"
                            data-title-vi="<c:out value='${comboOrder.itemSummary}'/>"
                            data-title-en="<c:out value='${comboOrder.itemSummaryEn}'/>"><c:out value="${comboOrder.itemSummary}"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.amountLabel">Số tiền thanh toán</span>
                    <strong style="color: var(--svc-gold);">
                        <fmt:formatNumber value="${comboOrder.totalAmount}" type="number" groupingUsed="true"/>đ
                    </strong>
                </div>
            </div>

            <div class="svc-result-actions">
                <c:if test="${comboOrder.paymentStatus == 'PAID'}">
                    <a href="${pageContext.request.contextPath}/combos/pdf?code=${comboOrder.orderCode}"
                       target="_blank" class="svc-btn-red">
                        <i class="ti ti-file-type-pdf"></i>
                        <span data-i18n="combos.downloadPdfBtn">Tải phiếu PDF</span>
                    </a>
                </c:if>
                <a href="${pageContext.request.contextPath}/account?tab=transactions" class="svc-btn-primary" data-i18n="booking.viewHistoryBtn">Xem Lịch Sử Giao Dịch</a>
                <a href="${pageContext.request.contextPath}/combos" class="svc-btn-ghost" data-i18n="combos.orderMoreBtn">Đặt Thêm Bắp Nước</a>
            </div>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
