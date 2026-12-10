<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">ADMIN</span>
                <h1 class="svc-info-title">Tổng Quan</h1>
            </header>

            <!-- Thẻ thống kê -->
            <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:16px;margin-bottom:28px;">
                <div class="svc-tx-empty" style="text-align:left;">
                    <p>Tổng doanh thu</p>
                    <h3 style="color:var(--svc-gold);">
                        <fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true"/>đ
                    </h3>
                </div>
                <div class="svc-tx-empty" style="text-align:left;">
                    <p>Vé đã bán</p>
                    <h3><c:out value="${ticketsSold}"/></h3>
                </div>
                <div class="svc-tx-empty" style="text-align:left;">
                    <p>Tổng số phim</p>
                    <h3><c:out value="${movieCount}"/></h3>
                </div>
                <div class="svc-tx-empty" style="text-align:left;">
                    <p>Tổng người dùng</p>
                    <h3><c:out value="${userCount}"/></h3>
                </div>
            </div>

            <!-- Đơn đặt vé gần nhất -->
            <h2 class="svc-info-title" style="font-size:1.4rem;margin-bottom:12px;">Đơn Đặt Vé Gần Đây</h2>

            <c:choose>
                <c:when test="${empty recentBookings}">
                    <div class="svc-tx-empty">
                        <h3>Chưa có đơn đặt vé nào</h3>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="svc-tx-table-wrap">
                        <table class="svc-tx-table">
                            <thead>
                                <tr>
                                    <th>Mã đơn</th>
                                    <th>Người đặt</th>
                                    <th>Tổng tiền</th>
                                    <th>Thanh toán</th>
                                    <th>Hình thức</th>
                                    <th>Thời gian</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="b" items="${recentBookings}">
                                    <tr>
                                        <td><strong><c:out value="${b.bookingCode}"/></strong></td>
                                        <td><c:out value="${b.username}"/></td>
                                        <td>
                                            <fmt:formatNumber value="${b.totalAmount}" type="number" groupingUsed="true"/>đ
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${b.paymentStatus == 'PAID'}">
                                                    <span class="svc-tx-status svc-tx-status--paid">Đã thanh toán</span>
                                                </c:when>
                                                <c:when test="${b.paymentStatus == 'CANCELLED'}">
                                                    <span class="svc-tx-status svc-tx-status--cancelled">Đã hủy</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="svc-tx-status svc-tx-status--pending">Chờ thanh toán</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><c:out value="${b.paymentMethod}"/></td>
                                        <td><fmt:formatDate value="${b.bookingTime}" pattern="HH:mm dd/MM/yyyy"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>