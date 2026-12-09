<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container" style="max-width: 720px;">
        <section class="svc-checkout-card svc-result-card">
            <c:choose>
                <c:when test="${booking.paymentStatus == 'PAID'}">
                    <div class="svc-result-icon svc-result-icon--paid">
                        <i class="ti ti-circle-check"></i>
                    </div>
                    <h1 class="svc-result-title" data-i18n="booking.resultPaidTitle">Thanh Toán Thành Công!</h1>
                    <p class="svc-result-sub" data-i18n="booking.resultPaidDesc">
                        Vé xem phim của bạn đã được xác nhận và lưu vào Lịch Sử Giao Dịch.
                    </p>
                </c:when>
                <c:otherwise>
                    <div class="svc-result-icon svc-result-icon--cancelled">
                        <i class="ti ti-circle-x"></i>
                    </div>
                    <h1 class="svc-result-title" data-i18n="booking.resultCancelledTitle">Đã Hủy Thanh Toán</h1>
                    <p class="svc-result-sub" data-i18n="booking.resultCancelledDesc">
                        Giao dịch đã bị hủy, các ghế đã được giải phóng và trạng thái hủy đã được lưu vào Lịch Sử Giao Dịch.
                    </p>
                </c:otherwise>
            </c:choose>

            <div class="svc-qr-order-details" style="text-align: left; margin-top: 20px;">
                <div class="svc-cost-row">
                    <span data-i18n="booking.orderCodeLabel">Mã đơn hàng</span>
                    <strong>#<c:out value="${booking.bookingCode}"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.movieLabel">Phim</span>
                    <strong class="svc-movie-title"
                            data-title-vi="<c:out value='${booking.movieTitle}'/>"
                            data-title-en="<c:out value='${booking.movieEnTitle}'/>">
                        <c:out value="${booking.movieTitle}"/>
                    </strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.showDateTimeLabel">Ngày giờ chiếu</span>
                    <strong><c:out value="${booking.formattedStartTime}"/> - <fmt:formatDate value="${booking.showDate}" pattern="dd/MM/yyyy"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="booking.roomLabel">Phòng chiếu</span>
                    <strong class="svc-room-name"><c:out value="${booking.roomName}"/></strong>
                </div>
                <div class="svc-cost-row">
                    <span data-i18n="${booking.ticketCount == 1 ? 'booking.seatLabel' : 'booking.seatsLabel'}">Ghế</span>
                    <strong><c:out value="${booking.seatLabels}"/></strong>
                </div>
                <c:if test="${not empty booking.comboSummary}">
                    <div class="svc-cost-row">
                        <span data-i18n="booking.comboSummaryLabel">Bắp nước</span>
                        <strong><c:out value="${booking.comboSummary}"/></strong>
                    </div>
                </c:if>
                <div class="svc-cost-row">
                    <span data-i18n="booking.amountLabel">Số tiền thanh toán</span>
                    <strong style="color: var(--svc-gold);">
                        <fmt:formatNumber value="${booking.totalAmount}" type="number" groupingUsed="true"/>đ
                    </strong>
                </div>
            </div>

            <div class="svc-result-actions">
                <c:if test="${booking.paymentStatus == 'PAID'}">
                    <a href="${pageContext.request.contextPath}/booking/ticket-pdf?code=${booking.bookingCode}"
                       target="_blank" class="svc-btn-red">
                        <i class="ti ti-file-type-pdf"></i>
                        <span data-i18n="booking.downloadPdfBtn">Tải vé PDF</span>
                    </a>
                </c:if>
                <a href="${pageContext.request.contextPath}/account?tab=tickets" class="svc-btn-primary" data-i18n="tickets.viewMyTicketsBtn">
                    Xem Vé Của Tôi
                </a>
                <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-btn-ghost" data-i18n="booking.backHomeBtn">
                    Về Trang Chủ
                </a>
            </div>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
