<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.checkinTitle">Soát Vé Tại Rạp</h1>
</div>

<section class="svc-admin-card" style="margin-bottom: 20px;">
    <form method="post" action="${pageContext.request.contextPath}/staff/checkin" id="svcCheckinForm" class="svc-admin-form-grid" style="align-items: end;">
        <input type="hidden" name="filterDate" value="${checkinDate}">
        <input type="hidden" name="filterType" value="${filterType}">
        <div class="svc-admin-field">
            <label data-i18n="admin.fieldCheckinCode">Mã đặt vé / Mã bắp nước *</label>
            <input type="text" name="bookingCode" id="svcCheckinCodeInput" required
                   placeholder="VD: SVC9001001 hoặc FNB123456"
                   data-i18n-placeholder="admin.phCheckinCode"
                   value="${fn:escapeXml(bookingCode)}">
        </div>
        <div>
            <button type="submit" name="action" value="search" class="svc-admin-btn-primary" style="height: 42px; width: 100%;">
                <i class="ti ti-search"></i>
                <span data-i18n="admin.searchTicketBtn">Tìm Vé / Đơn</span>
            </button>
        </div>
    </form>
</section>

<c:if test="${not empty messageVi}">
    <div class="svc-admin-alert ${msgIsError ? 'svc-admin-alert--err' : 'svc-admin-alert--ok'}">
        <i class="ti ${msgIsError ? 'ti-alert-circle' : 'ti-circle-check'}"></i>
        <span class="svc-bilingual-msg"
              data-msg-vi="<c:out value='${messageVi}'/>"
              data-msg-en="<c:out value='${messageEn}'/>"><c:out value="${messageVi}"/></span>
    </div>
</c:if>

<c:if test="${not empty info}">
    <section class="svc-admin-card" style="margin-bottom: 20px;">
        <c:choose>
            <c:when test="${info.orderType == 'COMBO_ORDER'}">
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colType">Loại đơn</span>
                    <span class="svc-badge-type" data-i18n="admin.comboOnlyBadge">Bắp Nước Riêng</span>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colCode">Mã đơn</span>
                    <strong>#<c:out value="${info.orderCode}"/></strong>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.comboItemsLabel">Bắp nước</span>
                    <strong class="svc-movie-title"
                            data-title-vi="<c:out value='${info.comboSummary}'/>"
                            data-title-en="<c:out value='${info.comboSummaryEn}'/>"><c:out value="${info.comboSummary}"/></strong>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colTotal">Tổng tiền</span>
                    <strong style="color: var(--svc-gold);"><fmt:formatNumber value="${info.totalAmount}" type="number" groupingUsed="true"/>đ</strong>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colPayment">Thanh toán</span>
                    <span>
                        <c:choose>
                            <c:when test="${info.paymentStatus == 'PAID'}">
                                <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusPaid">Đã thanh toán</span>
                            </c:when>
                            <c:when test="${info.paymentStatus == 'CANCELLED'}">
                                <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.statusCancelled">Đã hủy</span>
                            </c:when>
                            <c:otherwise>
                                <span class="svc-tx-status svc-tx-status--pending" data-i18n="admin.statusPending">Chờ thanh toán</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0;">
                    <span data-i18n="admin.comboPickupStatusLabel">Giao bắp nước</span>
                    <span>
                        <c:choose>
                            <c:when test="${info.pickedUp}">
                                <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.pickedUpTrue">Đã giao</span>
                            </c:when>
                            <c:otherwise>
                                <span class="svc-tx-status svc-tx-status--pending" data-i18n="admin.pickedUpFalse">Chưa giao</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <c:if test="${info.canPickUp}">
                    <form method="post" action="${pageContext.request.contextPath}/staff/checkin" style="margin-top: 18px;">
                        <input type="hidden" name="filterDate" value="${checkinDate}">
                        <input type="hidden" name="filterType" value="${filterType}">
                        <input type="hidden" name="bookingCode" value="${fn:escapeXml(info.orderCode)}">
                        <button type="submit" name="action" value="pickup" class="svc-admin-btn-gold" style="width: 100%; height: 44px;">
                            <i class="ti ti-popcorn"></i>
                            <span data-i18n="admin.confirmPickupBtn">Xác Nhận Đã Giao Bắp Nước</span>
                        </button>
                    </form>
                </c:if>
            </c:when>
            <c:otherwise>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colCode">Mã vé</span>
                    <strong>#<c:out value="${info.bookingCode}"/></strong>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colMovie">Phim</span>
                    <strong><c:out value="${info.movieTitle}"/></strong>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colRoom">Phòng</span>
                    <span class="svc-room-name"><c:out value="${info.roomName}"/></span>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colSlot">Suất chiếu</span>
                    <span>${info.startTime} - <fmt:formatDate value="${info.showDate}" pattern="dd/MM/yyyy"/></span>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.seatsLabel">Ghế</span>
                    <strong><c:out value="${info.seatLabels}"/></strong>
                </div>
                <c:if test="${not empty info.comboSummary}">
                    <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                        <span data-i18n="admin.comboItemsLabel">Bắp nước kèm theo</span>
                        <strong style="color: var(--svc-gold);"
                                class="svc-movie-title"
                                data-title-vi="<c:out value='${info.comboSummary}'/>"
                                data-title-en="<c:out value='${info.comboSummaryEn}'/>"><c:out value="${info.comboSummary}"/></strong>
                    </div>
                </c:if>
                <div class="svc-admin-mcard-row" style="padding: 8px 0; border-bottom: 1px dashed rgba(255,255,255,0.1);">
                    <span data-i18n="admin.colPayment">Thanh toán</span>
                    <span>
                        <c:choose>
                            <c:when test="${info.paymentStatus == 'PAID'}">
                                <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusPaid">Đã thanh toán</span>
                            </c:when>
                            <c:when test="${info.paymentStatus == 'CANCELLED'}">
                                <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.statusCancelled">Đã hủy</span>
                            </c:when>
                            <c:otherwise>
                                <span class="svc-tx-status svc-tx-status--pending" data-i18n="admin.statusPending">Chờ thanh toán</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div class="svc-admin-mcard-row" style="padding: 8px 0;">
                    <span data-i18n="admin.checkinStatusLabel">Soát vé</span>
                    <span>
                        <c:choose>
                            <c:when test="${info.checkedIn}">
                                <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.checkedInTrue">Đã vào rạp</span>
                            </c:when>
                            <c:otherwise>
                                <span class="svc-tx-status svc-tx-status--pending" data-i18n="admin.checkedInFalse">Chưa vào rạp</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>

                <c:if test="${info.canCheckIn}">
                    <form method="post" action="${pageContext.request.contextPath}/staff/checkin" style="margin-top: 18px;">
                        <input type="hidden" name="filterDate" value="${checkinDate}">
                        <input type="hidden" name="filterType" value="${filterType}">
                        <input type="hidden" name="bookingCode" value="${fn:escapeXml(info.bookingCode)}">
                        <button type="submit" name="action" value="checkin" class="svc-admin-btn-gold" style="width: 100%; height: 44px;">
                            <i class="ti ti-check"></i>
                            <span data-i18n="admin.confirmCheckinBtn">Xác Nhận Vào Rạp</span>
                        </button>
                    </form>
                </c:if>
            </c:otherwise>
        </c:choose>
    </section>
</c:if>

<!-- DANH SÁCH VÉ & BẮP NƯỚC THEO NGÀY -->
<section class="svc-admin-card">
    <div class="svc-admin-sec-head" style="flex-wrap: wrap; gap: 12px;">
        <div>
            <h2 class="svc-admin-sec-title" style="margin: 0;" data-i18n="admin.checkinListTitle">Danh Sách Vé &amp; Bắp Nước Theo Ngày</h2>
            <p class="svc-admin-muted" style="margin: 4px 0 0;">
                <span data-i18n="admin.shiftDateLabel">Ngày:</span> <strong>${checkinDateDmy}</strong>
            </p>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/staff/checkin" class="svc-checkin-filter-form" style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
            <input type="hidden" name="action" value="filter">
            <input type="text" name="filterDate" value="${checkinDateDmy}"
                   class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                   pattern="^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$" required>
            <select name="filterType" class="svc-admin-select">
                <option value="ALL" ${filterType == 'ALL' ? 'selected' : ''} data-i18n="admin.filterAllTypes">Tất cả (Vé &amp; Bắp nước)</option>
                <option value="BOOKING" ${filterType == 'BOOKING' ? 'selected' : ''} data-i18n="admin.filterTicketsOnly">Chỉ Vé Xem Phim</option>
                <option value="COMBO_ORDER" ${filterType == 'COMBO_ORDER' ? 'selected' : ''} data-i18n="admin.filterCombosOnly">Chỉ Bắp Nước Riêng</option>
            </select>
            <button type="submit" class="svc-admin-btn-primary" style="height: 40px;">
                <i class="ti ti-filter"></i>
                <span data-i18n="admin.filterBtn">Lọc</span>
            </button>
        </form>
    </div>

    <c:choose>
        <c:when test="${empty checkinList}">
            <p class="svc-admin-muted" style="margin: 12px 0 0;" data-i18n="admin.noCheckinItems">Chưa có vé hoặc đơn bắp nước nào đã thanh toán trong ngày này.</p>
        </c:when>
        <c:otherwise>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive" style="margin-top: 14px;">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th data-i18n="admin.colCode">Mã đơn</th>
                            <th data-i18n="admin.colType">Loại</th>
                            <th data-i18n="admin.colMovie">Chi tiết</th>
                            <th data-i18n="admin.seatsLabel">Ghế</th>
                            <th data-i18n="admin.comboItemsLabel">Bắp nước</th>
                            <th class="svc-col-center" data-i18n="admin.colStatus">Trạng thái</th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${checkinList}">
                            <tr>
                                <td><strong>#<c:out value="${item.code}"/></strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${item.orderType == 'COMBO_ORDER'}">
                                            <span class="svc-badge-type" data-i18n="admin.comboOnlyBadge">Bắp Nước Riêng</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-badge-type" data-i18n="admin.ticketBadge">Vé Xem Phim</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${item.orderType == 'COMBO_ORDER'}">
                                            <span style="color: var(--svc-gold); font-weight: 700;">
                                                <fmt:formatNumber value="${item.totalAmount}" type="number" groupingUsed="true"/>đ
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <strong><c:out value="${item.movieTitle}"/></strong>
                                            <small class="svc-admin-muted" style="display: block;">${item.startTime} · <fmt:formatDate value="${item.showDate}" pattern="dd/MM/yyyy"/> · <c:out value="${item.roomName}"/></small>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td><strong><c:out value="${empty item.seatLabels ? '-' : item.seatLabels}"/></strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty item.comboSummary}">
                                            <span class="svc-movie-title"
                                                  data-title-vi="<c:out value='${item.comboSummary}'/>"
                                                  data-title-en="<c:out value='${item.comboSummaryEn}'/>"><c:out value="${item.comboSummary}"/></span>
                                        </c:when>
                                        <c:otherwise><span class="svc-admin-muted">-</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${item.orderType == 'COMBO_ORDER'}">
                                            <span class="svc-tx-status ${item.done ? 'svc-tx-status--paid' : 'svc-tx-status--pending'}"
                                                  data-i18n="${item.done ? 'admin.pickedUpTrue' : 'admin.pickedUpFalse'}">
                                                ${item.done ? 'Đã giao' : 'Chưa giao'}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-tx-status ${item.done ? 'svc-tx-status--paid' : 'svc-tx-status--pending'}"
                                                  data-i18n="${item.done ? 'admin.checkedInTrue' : 'admin.checkedInFalse'}">
                                                ${item.done ? 'Đã vào rạp' : 'Chưa vào rạp'}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${not item.done}">
                                            <form method="post" action="${pageContext.request.contextPath}/staff/checkin" style="display: inline;">
                                                <input type="hidden" name="filterDate" value="${checkinDate}">
                                                <input type="hidden" name="filterType" value="${filterType}">
                                                <input type="hidden" name="bookingCode" value="${fn:escapeXml(item.code)}">
                                                <button type="submit" name="action"
                                                        value="${item.orderType == 'COMBO_ORDER' ? 'pickup' : 'checkin'}"
                                                        class="svc-admin-btn-gold svc-btn-sm">
                                                    <i class="ti ${item.orderType == 'COMBO_ORDER' ? 'ti-popcorn' : 'ti-check'}"></i>
                                                    <span data-i18n="${item.orderType == 'COMBO_ORDER' ? 'admin.confirmPickupBtn' : 'admin.confirmCheckinBtn'}">
                                                        ${item.orderType == 'COMBO_ORDER' ? 'Giao bắp nước' : 'Xác nhận vào rạp'}
                                                    </span>
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-admin-muted"><i class="ti ti-circle-check"></i></span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="svc-admin-mobile-cards" style="margin-top: 14px;">
                <c:forEach var="item" items="${checkinList}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <strong>#<c:out value="${item.code}"/></strong>
                            <c:choose>
                                <c:when test="${item.orderType == 'COMBO_ORDER'}">
                                    <span class="svc-badge-type" data-i18n="admin.comboOnlyBadge">Bắp Nước Riêng</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-badge-type" data-i18n="admin.ticketBadge">Vé Xem Phim</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <c:choose>
                            <c:when test="${item.orderType == 'COMBO_ORDER'}">
                                <div class="svc-admin-mcard-row">
                                    <span data-i18n="admin.colTotal">Tổng tiền</span>
                                    <strong style="color: var(--svc-gold);"><fmt:formatNumber value="${item.totalAmount}" type="number" groupingUsed="true"/>đ</strong>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="svc-admin-mcard-row">
                                    <span data-i18n="admin.colMovie">Phim</span>
                                    <strong><c:out value="${item.movieTitle}"/></strong>
                                </div>
                                <div class="svc-admin-mcard-row">
                                    <span data-i18n="admin.colSlot">Suất chiếu</span>
                                    <span>${item.startTime} · <c:out value="${item.roomName}"/></span>
                                </div>
                                <div class="svc-admin-mcard-row">
                                    <span data-i18n="admin.seatsLabel">Ghế</span>
                                    <strong><c:out value="${empty item.seatLabels ? '-' : item.seatLabels}"/></strong>
                                </div>
                            </c:otherwise>
                        </c:choose>
                        <c:if test="${not empty item.comboSummary}">
                            <div class="svc-admin-mcard-row">
                                <span data-i18n="admin.comboItemsLabel">Bắp nước</span>
                                <span class="svc-movie-title"
                                      data-title-vi="<c:out value='${item.comboSummary}'/>"
                                      data-title-en="<c:out value='${item.comboSummaryEn}'/>"><c:out value="${item.comboSummary}"/></span>
                            </div>
                        </c:if>
                        <div class="svc-admin-mcard-foot">
                            <c:choose>
                                <c:when test="${item.orderType == 'COMBO_ORDER'}">
                                    <span class="svc-tx-status ${item.done ? 'svc-tx-status--paid' : 'svc-tx-status--pending'}"
                                          data-i18n="${item.done ? 'admin.pickedUpTrue' : 'admin.pickedUpFalse'}">
                                        ${item.done ? 'Đã giao' : 'Chưa giao'}
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status ${item.done ? 'svc-tx-status--paid' : 'svc-tx-status--pending'}"
                                          data-i18n="${item.done ? 'admin.checkedInTrue' : 'admin.checkedInFalse'}">
                                        ${item.done ? 'Đã vào rạp' : 'Chưa vào rạp'}
                                    </span>
                                </c:otherwise>
                            </c:choose>
                            <c:if test="${not item.done}">
                                <form method="post" action="${pageContext.request.contextPath}/staff/checkin" style="display: inline;">
                                    <input type="hidden" name="filterDate" value="${checkinDate}">
                                    <input type="hidden" name="filterType" value="${filterType}">
                                    <input type="hidden" name="bookingCode" value="${fn:escapeXml(item.code)}">
                                    <button type="submit" name="action"
                                            value="${item.orderType == 'COMBO_ORDER' ? 'pickup' : 'checkin'}"
                                            class="svc-admin-btn-gold svc-btn-sm">
                                        <i class="ti ${item.orderType == 'COMBO_ORDER' ? 'ti-popcorn' : 'ti-check'}"></i>
                                        <span data-i18n="${item.orderType == 'COMBO_ORDER' ? 'admin.confirmPickupBtn' : 'admin.confirmCheckinBtn'}">
                                            ${item.orderType == 'COMBO_ORDER' ? 'Giao bắp nước' : 'Xác nhận vào rạp'}
                                        </span>
                                    </button>
                                </form>
                            </c:if>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
