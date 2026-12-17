<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.dashboardTitle">Tổng Quan Hệ Thống</h1>
</div>

<div class="svc-admin-kpi-grid">
    <div class="svc-admin-kpi">
        <div>
            <div class="svc-admin-kpi-label" data-i18n="admin.kpiRevenue">Tổng doanh thu</div>
            <div class="svc-admin-kpi-val svc-admin-kpi-val--gold">
                <fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true"/>đ
            </div>
        </div>
        <div class="svc-admin-kpi-icon"><i class="ti ti-coin"></i></div>
    </div>

    <div class="svc-admin-kpi">
        <div>
            <div class="svc-admin-kpi-label" data-i18n="admin.kpiTickets">Vé đã bán</div>
            <div class="svc-admin-kpi-val"><c:out value="${ticketsSold}"/></div>
        </div>
        <div class="svc-admin-kpi-icon"><i class="ti ti-ticket"></i></div>
    </div>

    <div class="svc-admin-kpi">
        <div>
            <div class="svc-admin-kpi-label" data-i18n="admin.kpiMovies">Tổng số phim</div>
            <div class="svc-admin-kpi-val"><c:out value="${movieCount}"/></div>
        </div>
        <div class="svc-admin-kpi-icon"><i class="ti ti-movie"></i></div>
    </div>

    <div class="svc-admin-kpi">
        <div>
            <div class="svc-admin-kpi-label" data-i18n="admin.kpiUsers">Tổng người dùng</div>
            <div class="svc-admin-kpi-val"><c:out value="${userCount}"/></div>
        </div>
        <div class="svc-admin-kpi-icon"><i class="ti ti-users"></i></div>
    </div>
</div>

<section class="svc-admin-card">
    <div class="svc-admin-sec-head">
        <h2 class="svc-admin-sec-title" data-i18n="admin.recentOrdersTitle">Đơn Đặt Vé / Combo Gần Đây</h2>
        <a href="${pageContext.request.contextPath}/admin/bookings" class="svc-admin-btn-ghost">
            <span data-i18n="admin.viewAll">Xem tất cả</span>
            <i class="ti ti-arrow-right"></i>
        </a>
    </div>

    <c:choose>
        <c:when test="${empty recentOrders}">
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
                            <th data-i18n="admin.colCode">Mã đơn</th>
                            <th data-i18n="admin.colType">Loại</th>
                            <th data-i18n="admin.colUser">Người đặt</th>
                            <th class="svc-col-center" data-i18n="admin.colTotal">Tổng tiền</th>
                            <th class="svc-col-center" data-i18n="admin.colPayment">Thanh toán</th>
                            <th class="svc-col-center" data-i18n="admin.colMethod">Hình thức</th>
                            <th class="svc-col-right" data-i18n="admin.colTime">Thời gian</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="o" items="${recentOrders}">
                            <tr>
                                <td><strong>#<c:out value="${o.bookingCode}"/></strong></td>
                                <td>
                                    <span class="svc-badge-type">
                                        <c:out value="${o.orderType == 'FNB' ? 'COMBO' : (o.hasCombo ? 'TICKET + COMBO' : 'TICKET')}"/>
                                    </span>
                                </td>
                                <td><c:out value="${o.username}"/></td>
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
                                <td class="svc-col-center"><c:out value="${empty o.paymentMethod ? '—' : o.paymentMethod}"/></td>
                                <td class="svc-col-right"><fmt:formatDate value="${o.orderTime}" pattern="HH:mm - dd/MM/yyyy"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="svc-admin-mobile-cards">
                <c:forEach var="o" items="${recentOrders}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <div>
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
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colUser">Người đặt</span>
                            <strong><c:out value="${o.username}"/></strong>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colMethod">Hình thức</span>
                            <span><c:out value="${empty o.paymentMethod ? '—' : o.paymentMethod}"/></span>
                        </div>
                        <div class="svc-admin-mcard-foot">
                            <span style="font-size: 0.78rem; color: #9ca3af;">
                                <fmt:formatDate value="${o.orderTime}" pattern="HH:mm - dd/MM/yyyy"/>
                            </span>
                            <strong style="color: var(--svc-gold);">
                                <fmt:formatNumber value="${o.totalAmount}" type="number" groupingUsed="true"/>đ
                            </strong>
                        </div>
                    </article>
                </c:forEach>
            </div>

            <div class="svc-admin-table-foot">
                <div>
                    <span data-i18n="admin.pageLabel">Trang</span>
                    <strong>${page} / ${totalPages}</strong>
                    (<span data-i18n="admin.totalOrdersLabel">Tổng</span> ${totalOrders})
                </div>
                <c:if test="${totalPages > 1}">
                    <nav class="svc-pagination" aria-label="Dashboard pagination">
                        <a href="${pageContext.request.contextPath}/admin/dashboard?page=${page > 1 ? page - 1 : 1}"
                           class="svc-page-edge ${page <= 1 ? 'disabled' : ''}">&lsaquo;</a>
                        <c:if test="${startPage > 1}">
                            <span class="svc-page-ellipsis">...</span>
                        </c:if>
                        <c:forEach var="p" begin="${startPage}" end="${endPage}">
                            <a href="${pageContext.request.contextPath}/admin/dashboard?page=${p}"
                               class="svc-page-num ${p == page ? 'active' : ''}">${p}</a>
                        </c:forEach>
                        <c:if test="${endPage < totalPages}">
                            <span class="svc-page-ellipsis">...</span>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/admin/dashboard?page=${page < totalPages ? page + 1 : totalPages}"
                           class="svc-page-edge ${page >= totalPages ? 'disabled' : ''}">&rsaquo;</a>
                    </nav>
                </c:if>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
