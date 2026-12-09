<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<style>
    @media print {
        header, footer, .svc-header, .svc-footer, .no-print,
        .svc-mobile-drawer, .svc-mobile-backdrop {
            display: none !important;
        }
        body { background: #fff !important; color: #000 !important; }
        .svc-receipt { box-shadow: none !important; border: none !important;
                       background: #fff !important; color: #000 !important; }
        .svc-receipt * { color: #000 !important; }
    }
    .svc-receipt { max-width: 480px; margin: 40px auto; padding: 24px;
                   border: 1px dashed #888; border-radius: 8px; }
    .svc-receipt-row { display: flex; justify-content: space-between; padding: 6px 0;
                       border-bottom: 1px solid #ddd; }
    .svc-receipt-title { text-align: center; font-size: 1.3rem; font-weight: 700; }
</style>

<main class="svc-info-section">
    <div class="svc-container">
        <c:choose>
            <c:when test="${empty receipt}">
                <p class="svc-auth-sub no-print" style="text-align:center;margin-top:40px;">
                    Không tìm thấy đơn với mã này.
                </p>
            </c:when>
            <c:otherwise>
                <div class="svc-receipt">
                    <div class="svc-receipt-title">STARLIGHT VIEW CINEMA</div>
                    <p style="text-align:center;">HÓA ĐƠN BÁN VÉ</p>

                    <div class="svc-receipt-row"><span>Mã đơn</span><strong><c:out value="${receipt.bookingCode}"/></strong></div>
                    <div class="svc-receipt-row"><span>Phim</span><span><c:out value="${receipt.movieTitle}"/></span></div>
                    <div class="svc-receipt-row"><span>Phòng</span><span><c:out value="${receipt.roomName}"/></span></div>
                    <div class="svc-receipt-row"><span>Suất chiếu</span><span><c:out value="${receipt.startTime}"/> - <c:out value="${receipt.showDate}"/></span></div>
                    <div class="svc-receipt-row"><span>Ghế</span><span><c:out value="${receipt.seatLabels}"/></span></div>
                    <div class="svc-receipt-row"><span>Hình thức</span><span><c:out value="${receipt.paymentMethod}"/></span></div>
                    <div class="svc-receipt-row"><span>Thời gian bán</span><span><c:out value="${receipt.bookingTime}"/></span></div>
                    <div class="svc-receipt-row" style="font-weight:700;">
                        <span>Tổng tiền</span>
                        <span><fmt:formatNumber value="${receipt.totalAmount}" type="number" groupingUsed="true"/>đ</span>
                    </div>

                    <p style="text-align:center;margin-top:16px;">Cảm ơn quý khách!</p>
                </div>

                <div class="no-print" style="text-align:center;margin-bottom:40px;">
                    <button type="button" class="svc-acc-submit-btn" onclick="window.print()">In hóa đơn</button>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>