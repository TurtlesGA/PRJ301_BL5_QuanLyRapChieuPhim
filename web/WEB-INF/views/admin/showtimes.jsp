<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">ADMIN</span>
                <h1 class="svc-info-title">Quản Lý Suất Chiếu</h1>
            </header>

            <c:if test="${not empty message}">
                <p class="svc-auth-sub"><strong><c:out value="${message}"/></strong></p>
            </c:if>

            <!-- Form thêm suất -->
            <h2 class="svc-info-title" style="font-size:1.3rem;margin:16px 0 8px;">Thêm suất chiếu</h2>
            <form method="post" action="${pageContext.request.contextPath}/admin/showtimes" class="svc-account-form">
                <input type="hidden" name="action" value="add">
                <div class="svc-field">
                    <label>Phim</label>
                    <select name="movieId" required>
                        <c:forEach var="m" items="${movies}">
                            <option value="${m.id}"><c:out value="${m.name}"/></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="svc-field">
                    <label>Phòng (chỉ phòng đang hoạt động)</label>
                    <select name="roomId" required>
                        <c:forEach var="r" items="${rooms}">
                            <option value="${r.id}"><c:out value="${r.name}"/> (<c:out value="${r.extra}"/>)</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="svc-field">
                    <label>Ngày chiếu</label>
                    <input type="date" name="showDate" required>
                </div>
                <div class="svc-field">
                    <label>Giờ bắt đầu</label>
                    <input type="time" name="startTime" required>
                </div>
                <div class="svc-field">
                    <label>Giá vé cơ bản (VNĐ)</label>
                    <input type="number" name="basePrice" min="1000" step="1000" value="120000" required>
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width:100%;">Thêm suất</button>
            </form>

            <!-- Danh sách suất -->
            <h2 class="svc-info-title" style="font-size:1.3rem;margin:28px 0 8px;">Danh sách suất chiếu</h2>
            <c:choose>
                <c:when test="${empty showtimes}">
                    <div class="svc-tx-empty"><h3>Chưa có suất chiếu nào</h3></div>
                </c:when>
                <c:otherwise>
                    <div class="svc-tx-table-wrap">
                        <table class="svc-tx-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Phim</th>
                                    <th>Phòng</th>
                                    <th>Ngày</th>
                                    <th>Giờ</th>
                                    <th>Giá</th>
                                    <th>Đơn đã đặt</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="s" items="${showtimes}">
                                    <tr>
                                        <td><c:out value="${s.showtimeId}"/></td>
                                        <td><c:out value="${s.movieTitle}"/></td>
                                        <td><c:out value="${s.roomName}"/></td>
                                        <td><c:out value="${s.showDate}"/></td>
                                        <td><c:out value="${s.startTime}"/> - <c:out value="${s.endTime}"/></td>
                                        <td><c:out value="${s.basePrice}"/></td>
                                        <td><c:out value="${s.bookingCount}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${s.bookingCount == 0}">
                                                    <form method="post" action="${pageContext.request.contextPath}/admin/showtimes"
                                                          onsubmit="return confirm('Xóa suất chiếu này?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="showtimeId" value="${s.showtimeId}">
                                                        <button type="submit" class="svc-ticket-cancel-btn">Xóa</button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color:#888;">Đã có đơn, không xóa</span>
                                                </c:otherwise>
                                            </c:choose>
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