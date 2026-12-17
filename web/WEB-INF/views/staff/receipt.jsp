<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<style>
    @media print {
        .svc-admin-topbar, .svc-admin-sidebar, .no-print { display: none !important; }
        .svc-admin-main { padding: 0 !important; }
        body { background: #fff !important; color: #000 !important; }
        .svc-receipt { box-shadow: none !important; border: 1px dashed #333 !important; background: #fff !important; color: #000 !important; }
        .svc-receipt * { color: #000 !important; }
    }
    .svc-receipt { max-width: 480px; margin: 18px auto; padding: 24px; border: 1px dashed rgba(255,255,255,0.28); border-radius: 10px; background: #141824; }
    .svc-receipt-row { display: flex; justify-content: space-between; gap: 12px; padding: 8px 0; border-bottom: 1px solid rgba(255,255,255,0.08); font-size: 0.88rem; }
    .svc-receipt-title { text-align: center; font-size: 1.25rem; font-weight: 800; color: var(--svc-gold); }
</style>

<c:choose>
    <c:when test="${empty receipt}">
        <div class="svc-admin-card no-print">
            <p style="text-align: center; margin: 0;" data-i18n="admin.receiptNotFound">Không tìm thấy đơn với mã này.</p>
        </div>
    </c:when>
    <c:otherwise>
        <div class="svc-receipt">
            <div class="svc-receipt-title">STARLIGHT VIEW CINEMA</div>
            <p style="text-align: center; color: #9ca3af; font-size: 0.85rem;"
               data-i18n="${receipt.receiptType == 'COMBO_ORDER' ? 'admin.comboReceiptHeading' : 'admin.receiptHeading'}">
                ${receipt.receiptType == 'COMBO_ORDER' ? 'HÓA ĐƠN BẮP NƯỚC' : 'HÓA ĐƠN BÁN VÉ'}
            </p>
            <div class="svc-receipt-row"><span data-i18n="admin.colCode">Mã đơn</span><strong>#<c:out value="${receipt.bookingCode}"/></strong></div>
            <c:if test="${receipt.receiptType != 'COMBO_ORDER'}">
                <div class="svc-receipt-row"><span data-i18n="admin.colMovie">Phim</span><strong><c:out value="${receipt.movieTitle}"/></strong></div>
                <div class="svc-receipt-row"><span data-i18n="admin.colRoom">Phòng</span><span class="svc-room-name"><c:out value="${receipt.roomName}"/></span></div>
                <div class="svc-receipt-row"><span data-i18n="admin.colSlot">Suất chiếu</span><span>${receipt.startTime} - <fmt:formatDate value="${receipt.showDate}" pattern="dd/MM/yyyy"/></span></div>
                <div class="svc-receipt-row"><span data-i18n="admin.seatsLabel">Ghế</span><strong><c:out value="${receipt.seatLabels}"/></strong></div>
            </c:if>
            <c:if test="${not empty receipt.comboSummary}">
                <div class="svc-receipt-row">
                    <span data-i18n="admin.comboItemsLabel">Bắp nước</span>
                    <strong class="svc-movie-title"
                            data-title-vi="<c:out value='${receipt.comboSummary}'/>"
                            data-title-en="<c:out value='${receipt.comboSummaryEn}'/>"><c:out value="${receipt.comboSummary}"/></strong>
                </div>
            </c:if>
            <div class="svc-receipt-row">
                <span data-i18n="admin.colMethod">Hình thức</span>
                <span>
                    <c:choose>
                        <c:when test="${receipt.paymentMethod == 'COUNTER_CASH'}"><span data-i18n="admin.pmCash">Tiền mặt</span></c:when>
                        <c:when test="${receipt.paymentMethod == 'COUNTER_QR'}"><span data-i18n="admin.pmQr">QR Chuyển khoản</span></c:when>
                        <c:when test="${receipt.paymentMethod == 'COUNTER_CARD'}"><span data-i18n="admin.pmCard">Thẻ</span></c:when>
                        <c:otherwise><c:out value="${receipt.paymentMethod}"/></c:otherwise>
                    </c:choose>
                </span>
            </div>
            <div class="svc-receipt-row"><span data-i18n="admin.colTime">Thời gian</span><span><fmt:formatDate value="${receipt.bookingTime}" pattern="HH:mm - dd/MM/yyyy"/></span></div>
            <div class="svc-receipt-row" style="border-bottom: none; font-weight: 800; font-size: 1rem;">
                <span data-i18n="admin.colTotal">Tổng tiền</span>
                <span style="color: var(--svc-gold);"><fmt:formatNumber value="${receipt.totalAmount}" type="number" groupingUsed="true"/>đ</span>
            </div>
        </div>
        <div class="no-print" style="display: flex; justify-content: center; gap: 10px;">
            <a href="${pageContext.request.contextPath}${receipt.receiptType == 'COMBO_ORDER' ? '/staff/combos' : '/staff/pos'}"
               class="svc-admin-btn-ghost" data-i18n="admin.backBtn">Quay Lại</a>
            <button type="button" class="svc-admin-btn-gold" onclick="window.print()">
                <i class="ti ti-printer"></i>
                <span data-i18n="admin.printReceiptBtn">In Hóa Đơn</span>
            </button>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
