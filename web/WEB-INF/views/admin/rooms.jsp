<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">ADMIN</span>
                <h1 class="svc-info-title">Quản Lý Phòng Chiếu</h1>
            </header>

            <c:if test="${not empty message}">
                <p class="svc-auth-sub"><strong><c:out value="${message}"/></strong></p>
            </c:if>

            <!-- Form thêm phòng -->
            <h2 class="svc-info-title" style="font-size:1.3rem;margin:16px 0 8px;">Thêm phòng mới</h2>
            <form method="post" action="${pageContext.request.contextPath}/admin/rooms" class="svc-account-form">
                <input type="hidden" name="action" value="add">
                <div class="svc-field">
                    <label>Tên phòng</label>
                    <input type="text" name="roomName" maxlength="100" required>
                </div>
                <div class="svc-field">
                    <label>Loại phòng</label>
                    <select name="roomType">
                        <option value="2D">2D</option>
                        <option value="3D">3D</option>
                        <option value="IMAX">IMAX</option>
                        <option value="4DX">4DX</option>
                    </select>
                </div>
                <div class="svc-field">
                    <label>Số hàng (1 đến 26)</label>
                    <input type="number" name="totalRows" min="1" max="26" required>
                </div>
                <div class="svc-field">
                    <label>Số cột (1 đến 30)</label>
                    <input type="number" name="totalCols" min="1" max="30" required>
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width:100%;">Thêm phòng</button>
            </form>

            <!-- Danh sách phòng -->
            <h2 class="svc-info-title" style="font-size:1.3rem;margin:28px 0 8px;">Danh sách phòng</h2>
            <c:choose>
                <c:when test="${empty rooms}">
                    <div class="svc-tx-empty"><h3>Chưa có phòng nào</h3></div>
                </c:when>
                <c:otherwise>
                    <div class="svc-tx-table-wrap">
                        <table class="svc-tx-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Tên phòng</th>
                                    <th>Loại</th>
                                    <th>Kích thước</th>
                                    <th>Số ghế</th>
                                    <th>Số suất</th>
                                    <th>Trạng thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="r" items="${rooms}">
                                    <tr>
                                        <td><c:out value="${r.roomId}"/></td>
                                        <td colspan="2">
                                            <form method="post" action="${pageContext.request.contextPath}/admin/rooms" style="display:flex;gap:6px;flex-wrap:wrap;">
                                                <input type="hidden" name="action" value="edit">
                                                <input type="hidden" name="roomId" value="${r.roomId}">
                                                <input type="text" name="roomName" maxlength="100" value="<c:out value='${r.roomName}'/>" required>
                                                <select name="roomType">
                                                    <option value="2D" ${r.roomType == '2D' ? 'selected' : ''}>2D</option>
                                                    <option value="3D" ${r.roomType == '3D' ? 'selected' : ''}>3D</option>
                                                    <option value="IMAX" ${r.roomType == 'IMAX' ? 'selected' : ''}>IMAX</option>
                                                    <option value="4DX" ${r.roomType == '4DX' ? 'selected' : ''}>4DX</option>
                                                </select>
                                                <button type="submit" class="svc-acc-submit-btn">Lưu</button>
                                            </form>
                                        </td>
                                        <td><c:out value="${r.totalRows}"/> x <c:out value="${r.totalCols}"/></td>
                                        <td><c:out value="${r.seatCount}"/></td>
                                        <td><c:out value="${r.showtimeCount}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${r.status}">
                                                    <span class="svc-tx-status svc-tx-status--paid">Hoạt động</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="svc-tx-status svc-tx-status--cancelled">Đã tắt</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <form method="post" action="${pageContext.request.contextPath}/admin/rooms" style="display:inline;">
                                                <input type="hidden" name="action" value="toggle">
                                                <input type="hidden" name="roomId" value="${r.roomId}">
                                                <button type="submit" class="svc-acc-cancel-btn">
                                                    ${r.status ? 'Tắt' : 'Bật'}
                                                </button>
                                            </form>
                                            <c:choose>
                                                <c:when test="${r.showtimeCount == 0}">
                                                    <form method="post" action="${pageContext.request.contextPath}/admin/rooms"
                                                          style="display:inline;"
                                                          onsubmit="return confirm('Xóa phòng này và toàn bộ ghế của phòng?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="roomId" value="${r.roomId}">
                                                        <button type="submit" class="svc-ticket-cancel-btn">Xóa</button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color:#888;">Có suất, không xóa</span>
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