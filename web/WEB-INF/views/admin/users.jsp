<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">ADMIN</span>
                <h1 class="svc-info-title">Quản Lý Người Dùng</h1>
            </header>

            <c:if test="${not empty message}">
                <p class="svc-auth-sub"><strong><c:out value="${message}"/></strong></p>
            </c:if>

            <div class="svc-tx-table-wrap">
                <table class="svc-tx-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên đăng nhập</th>
                            <th>Họ tên</th>
                            <th>Email</th>
                            <th>Vai trò</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${users}">
                            <c:set var="isSelf" value="${u.userId == currentUserId}"/>
                            <tr>
                                <td><c:out value="${u.userId}"/></td>
                                <td><c:out value="${u.username}"/></td>
                                <td><c:out value="${u.fullName}"/></td>
                                <td><c:out value="${u.email}"/></td>
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/users">
                                        <input type="hidden" name="action" value="role">
                                        <input type="hidden" name="userId" value="${u.userId}">
                                        <select name="role">
                                            <option value="ADMIN" ${u.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                                            <option value="STAFF" ${u.role == 'STAFF' ? 'selected' : ''}>STAFF</option>
                                            <option value="CUSTOMER" ${u.role == 'CUSTOMER' ? 'selected' : ''}>CUSTOMER</option>
                                        </select>
                                        <button type="submit" class="svc-acc-submit-btn">Lưu</button>
                                    </form>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.status}">
                                            <span class="svc-tx-status svc-tx-status--paid">Hoạt động</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-tx-status svc-tx-status--cancelled">Đã khóa</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/users" style="display:inline;">
                                        <input type="hidden" name="action" value="toggle">
                                        <input type="hidden" name="userId" value="${u.userId}">
                                        <button type="submit" class="svc-acc-cancel-btn" ${isSelf ? 'disabled' : ''}>
                                            ${u.status ? 'Khóa' : 'Mở khóa'}
                                        </button>
                                    </form>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/users"
                                          style="display:inline;"
                                          onsubmit="return confirm('Xóa tài khoản này? Chỉ xóa được khi chưa có đơn đặt vé.');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="userId" value="${u.userId}">
                                        <button type="submit" class="svc-ticket-cancel-btn" ${isSelf ? 'disabled' : ''}>Xóa</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>