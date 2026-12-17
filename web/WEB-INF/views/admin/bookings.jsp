<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.bookingsTitle">Lịch Sử Đặt Vé / Combo</h1>
    <div class="svc-admin-head-actions">
        <form method="post" action="${pageContext.request.contextPath}/admin/bookings"
              class="svc-admin-confirm-form" data-confirm-type="cleanup-history" style="display:inline;">
            <input type="hidden" name="action" value="cleanup">
            <input type="hidden" name="type" value="${typeFilter}">
            <input type="hidden" name="status" value="${statusFilter}">
            <input type="hidden" name="sort" value="${sort}">
            <input type="hidden" name="dir" value="${dir}">
            <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
            <button type="submit" class="svc-admin-btn-gold">
                <i class="ti ti-broom"></i>
                <span data-i18n="admin.cleanupHistoryBtn">Dọn dẹp lịch sử Admin</span>
                <c:if test="${cleanableCount > 0}">
                    <span>(${cleanableCount})</span>
                </c:if>
            </button>
        </form>
        <c:choose>
            <c:when test="${showAll}">
                <a href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&page=1&sort=${sort}&dir=${dir}"
                   class="svc-admin-btn-ghost">
                    <i class="ti ti-list-numbers"></i>
                    <span data-i18n="admin.paginateUsers">Phân trang</span>
                </a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&showAll=1&sort=${sort}&dir=${dir}"
                   class="svc-admin-btn-ghost">
                    <i class="ti ti-eye"></i>
                    <span data-i18n="admin.viewAllUsers">Xem tất cả</span>
                </a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<c:if test="${not empty messageVi}">
    <div class="svc-admin-alert ${msgIsError ? 'svc-admin-alert--err' : 'svc-admin-alert--ok'}">
        <i class="ti ${msgIsError ? 'ti-alert-circle' : 'ti-circle-check'}"></i>
        <span class="svc-bilingual-msg"
              data-msg-vi="<c:out value='${messageVi}'/>"
              data-msg-en="<c:out value='${messageEn}'/>"><c:out value="${messageVi}"/></span>
    </div>
</c:if>

<section class="svc-admin-card">
    <c:set var="modeParam" value="${showAll ? 'showAll=1' : 'page=1'}"/>
    <div class="svc-admin-filter-bar">
        <div class="svc-admin-filter-group">
            <a href="${pageContext.request.contextPath}/admin/bookings?type=ALL&status=${statusFilter}&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == 'ALL' ? 'active' : ''}" data-i18n="admin.filterAll">Tất cả</a>
            <a href="${pageContext.request.contextPath}/admin/bookings?type=TICKET&status=${statusFilter}&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == 'TICKET' ? 'active' : ''}" data-i18n="admin.filterTicket">Vé Xem Phim / Combo</a>
            <a href="${pageContext.request.contextPath}/admin/bookings?type=FNB&status=${statusFilter}&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == 'FNB' ? 'active' : ''}" data-i18n="admin.filterCombo">Combo Riêng</a>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="svc-tx-empty">
                <i class="ti ti-receipt-off" style="font-size: 2rem; color: var(--svc-muted);"></i>
                <h3 data-i18n="admin.noOrders">Chưa có đơn hàng nào</h3>
            </div>
        </c:when>
        <c:otherwise>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th>
                                <a class="svc-sort-link ${sort == 'id' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=id&dir=${sort == 'id' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span>ID</span>
                                    <i class="ti ${sort == 'id' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'code' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=code&dir=${sort == 'code' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colCode">Mã đơn</span>
                                    <i class="ti ${sort == 'code' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'type' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=type&dir=${sort == 'type' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colType">Loại</span>
                                    <i class="ti ${sort == 'type' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'user' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=user&dir=${sort == 'user' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colUser">Người đặt</span>
                                    <i class="ti ${sort == 'user' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'title' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=title&dir=${sort == 'title' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colDetails">Nội dung</span>
                                    <i class="ti ${sort == 'title' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'total' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=total&dir=${sort == 'total' and dir == 'desc' ? 'asc' : 'desc'}">
                                    <span data-i18n="admin.colTotal">Tổng tiền</span>
                                    <i class="ti ${sort == 'total' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'status' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=status&dir=${sort == 'status' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colPayment">Thanh toán</span>
                                    <i class="ti ${sort == 'status' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'time' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&${modeParam}&sort=time&dir=${sort == 'time' and dir == 'desc' ? 'asc' : 'desc'}">
                                    <span data-i18n="admin.colTime">Thời gian</span>
                                    <i class="ti ${sort == 'time' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="o" items="${orders}">
                            <tr>
                                <td><strong>#${o.orderId}</strong></td>
                                <td><strong>#<c:out value="${o.bookingCode}"/></strong></td>
                                <td>
                                    <span class="svc-badge-type">
                                        <c:out value="${o.orderType == 'FNB' ? 'COMBO' : (o.hasCombo ? 'TICKET + COMBO' : 'TICKET')}"/>
                                    </span>
                                </td>
                                <td><c:out value="${o.username}"/></td>
                                <td>
                                    <strong class="svc-movie-title"
                                            data-title-vi="<c:out value='${o.itemTitle}'/>"
                                            data-title-en="<c:out value='${o.itemEnTitle}'/>"><c:out value="${o.itemTitle}"/></strong>
                                    <c:if test="${not empty o.roomName}">
                                        <div style="font-size: 0.78rem; color: #9ca3af;">
                                            <span class="svc-room-name"><c:out value="${o.roomName}"/></span>
                                            <c:if test="${not empty o.showDate}">
                                                · <c:out value="${o.startTime}"/> - <fmt:formatDate value="${o.showDate}" pattern="dd/MM/yyyy"/>
                                            </c:if>
                                        </div>
                                    </c:if>
                                    <c:if test="${not empty o.seatLabels}">
                                        <div style="font-size: 0.78rem; color: #d1d5db;">
                                            <span data-i18n="admin.seatsPrefix">Ghế:</span> <c:out value="${o.seatLabels}"/>
                                        </div>
                                    </c:if>
                                    <c:if test="${not empty o.comboLabels}">
                                        <div style="font-size: 0.78rem; color: var(--svc-gold);">
                                            <span data-i18n="admin.comboPrefix">Combo:</span>
                                            <span class="svc-movie-title"
                                                  data-title-vi="<c:out value='${o.comboLabels}'/>"
                                                  data-title-en="<c:out value='${o.comboEnLabels}'/>"><c:out value="${o.comboLabels}"/></span>
                                        </div>
                                    </c:if>
                                </td>
                                <td class="svc-col-center" style="color: var(--svc-gold); font-weight: 700;">
                                    <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true"/>đ
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${o.paymentStatus == 'PAID'}">
                                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusPaid">Đã thanh toán</span>
                                        </c:when>
                                        <c:when test="${o.paymentStatus == 'CANCELLED'}">
                                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.statusCancelled">Đã hủy</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-tx-status svc-tx-status--pending">
                                                <span data-i18n="admin.statusPending">Chờ thanh toán</span>
                                                <span class="svc-ticket-timer" data-pending-expires="${o.expiresAtMs}">--:--</span>
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <fmt:formatDate value="${o.bookingTime}" pattern="HH:mm - dd/MM/yyyy"/>
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${o.cancellable}">
                                            <form method="post" action="${pageContext.request.contextPath}/admin/bookings"
                                                  class="svc-admin-confirm-form"
                                                  data-confirm-type="cancel-order"
                                                  data-target-name="#<c:out value='${o.bookingCode}'/>">
                                                <input type="hidden" name="action" value="cancel">
                                                <input type="hidden" name="orderType" value="${o.orderType}">
                                                <input type="hidden" name="orderId" value="${o.orderId}">
                                                <input type="hidden" name="type" value="${typeFilter}">
                                                <input type="hidden" name="status" value="${statusFilter}">
                                                <input type="hidden" name="page" value="${page}">
                                                <input type="hidden" name="sort" value="${sort}">
                                                <input type="hidden" name="dir" value="${dir}">
                                                <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                                <button type="submit" class="svc-icon-btn svc-icon-btn--delete" title="Cancel Order">
                                                    <i class="ti ti-ban"></i>
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="color: #6b7280;">—</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="svc-admin-mobile-cards">
                <c:forEach var="o" items="${orders}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <div>
                                <span style="color: #9ca3af; font-size: 0.78rem; margin-right: 6px;">ID #${o.orderId}</span>
                                <strong>#<c:out value="${o.bookingCode}"/></strong>
                                <span class="svc-badge-type" style="margin-left: 6px;">
                                    <c:out value="${o.orderType == 'FNB' ? 'COMBO' : (o.hasCombo ? 'TICKET + COMBO' : 'TICKET')}"/>
                                </span>
                            </div>
                            <c:choose>
                                <c:when test="${o.paymentStatus == 'PAID'}">
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusPaid">Đã thanh toán</span>
                                </c:when>
                                <c:when test="${o.paymentStatus == 'CANCELLED'}">
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.statusCancelled">Đã hủy</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--pending">
                                        <span data-i18n="admin.statusPending">Chờ thanh toán</span>
                                        <span class="svc-ticket-timer" data-pending-expires="${o.expiresAtMs}">--:--</span>
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div style="font-weight: 700; color: #fff;" class="svc-movie-title"
                             data-title-vi="<c:out value='${o.itemTitle}'/>"
                             data-title-en="<c:out value='${o.itemEnTitle}'/>"><c:out value="${o.itemTitle}"/></div>
                        <c:if test="${not empty o.roomName}">
                            <div style="font-size: 0.8rem; color: #9ca3af;">
                                <span class="svc-room-name"><c:out value="${o.roomName}"/></span> · <c:out value="${o.startTime}"/> - <fmt:formatDate value="${o.showDate}" pattern="dd/MM/yyyy"/>
                            </div>
                        </c:if>
                        <c:if test="${not empty o.seatLabels}">
                            <div style="font-size: 0.8rem; color: #d1d5db;">
                                <span data-i18n="admin.seatsPrefix">Ghế:</span> <c:out value="${o.seatLabels}"/>
                            </div>
                        </c:if>
                        <c:if test="${not empty o.comboLabels}">
                            <div style="font-size: 0.8rem; color: var(--svc-gold);">
                                <span data-i18n="admin.comboPrefix">Combo:</span>
                                <span class="svc-movie-title"
                                      data-title-vi="<c:out value='${o.comboLabels}'/>"
                                      data-title-en="<c:out value='${o.comboEnLabels}'/>"><c:out value="${o.comboLabels}"/></span>
                            </div>
                        </c:if>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colUser">Người đặt</span>
                            <strong><c:out value="${o.username}"/></strong>
                        </div>
                        <div class="svc-admin-mcard-foot">
                            <strong style="color: var(--svc-gold);">
                                <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true"/>đ
                            </strong>
                            <c:if test="${o.cancellable}">
                                <form method="post" action="${pageContext.request.contextPath}/admin/bookings"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="cancel-order"
                                      data-target-name="#<c:out value='${o.bookingCode}'/>">
                                    <input type="hidden" name="action" value="cancel">
                                    <input type="hidden" name="orderType" value="${o.orderType}">
                                    <input type="hidden" name="orderId" value="${o.orderId}">
                                    <input type="hidden" name="type" value="${typeFilter}">
                                    <input type="hidden" name="status" value="${statusFilter}">
                                    <input type="hidden" name="page" value="${page}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                    <button type="submit" class="svc-ticket-cancel-btn" data-i18n="admin.cancelOrderBtn">Hủy Đơn</button>
                                </form>
                            </c:if>
                        </div>
                    </article>
                </c:forEach>
            </div>

            <div class="svc-admin-table-foot">
                <c:choose>
                    <c:when test="${showAll}">
                        <div>
                            <span data-i18n="admin.showingAllUsers">Đang hiển thị tất cả</span>
                            <strong>${totalOrders}</strong>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div>
                            <span data-i18n="admin.pageLabel">Trang</span>
                            <strong>${page} / ${totalPages}</strong>
                            (<span data-i18n="admin.totalOrdersLabel">Tổng</span> ${totalOrders})
                        </div>
                        <c:if test="${totalPages > 1}">
                            <nav class="svc-pagination" aria-label="Orders pagination">
                                <a href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&page=${page > 1 ? page - 1 : 1}&sort=${sort}&dir=${dir}"
                                   class="svc-page-edge ${page <= 1 ? 'disabled' : ''}">&lsaquo;</a>
                                <c:if test="${startPage > 1}">
                                    <span class="svc-page-ellipsis">...</span>
                                </c:if>
                                <c:forEach var="p" begin="${startPage}" end="${endPage}">
                                    <a href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&page=${p}&sort=${sort}&dir=${dir}"
                                       class="svc-page-num ${p == page ? 'active' : ''}">${p}</a>
                                </c:forEach>
                                <c:if test="${endPage < totalPages}">
                                    <span class="svc-page-ellipsis">...</span>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/admin/bookings?type=${typeFilter}&status=${statusFilter}&page=${page < totalPages ? page + 1 : totalPages}&sort=${sort}&dir=${dir}"
                                   class="svc-page-edge ${page >= totalPages ? 'disabled' : ''}">&rsaquo;</a>
                            </nav>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
