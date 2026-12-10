<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">ADMIN</span>
                <h1 class="svc-info-title">Quản Lý Đơn Vé</h1>
            </header>

            <c:if test="${not empty message}">
                <p class="svc-auth-sub"><strong><c:out value="${message}"/></strong></p>
            </c:if>

            <c:choose>
                <c:when test="${empty bookings}">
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
                                    <th>Khách</th>
                                    <th>Phim / Suất</th>
                                    <th>Ghế</th>
                                    <th>Tổng tiền</th>
                                    <th>Thanh toán</th>
                                    <th>Check-in</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="b" items="${bookings}">
                                    <tr>
                                        <td><strong><c:out value="${b.bookingCode}"/></strong></td>
                                        <td><c:out value="${b.username}"/></td>
                                        <td>
                                            <c:out value="${b.movieTitle}"/><br>
                                            <small>
                                                <c:out value="${b.roomName}"/> ·
                                                <c:out value="${b.startTime}"/> - <c:out value="${b.showDate}"/>
                                            </small>
                                        </td>
                                        <td><c:out value="${b.seatLabels}"/></td>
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
                                            <br><small><c:out value="${b.paymentMethod}"/></small>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${b.checkedIn}">Đã vào rạp</c:when>
                                                <c:otherwise>Chưa vào rạp</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:if test="${b.paymentStatus != 'CANCELLED' && !b.checkedIn}">
                                                <form method="post" action="${pageContext.request.contextPath}/admin/bookings"
                                                      onsubmit="return confirm('Hủy đơn này? Ghế sẽ được giải phóng.');">
                                                    <input type="hidden" name="action" value="cancel">
                                                    <input type="hidden" name="bookingId" value="${b.bookingId}">
                                                    <button type="submit" class="svc-ticket-cancel-btn">Hủy đơn</button>
                                                </form>
                                            </c:if>
                                            <c:if test="${b.paymentStatus == 'CANCELLED' || b.checkedIn}">
                                                <span style="color:#888;">Không thể hủy</span>
                                            </c:if>
                                        </td>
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