<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.usersTitle">Người Dùng</h1>
    <div class="svc-admin-head-actions">
        <c:choose>
            <c:when test="${showAll}">
                <a href="${pageContext.request.contextPath}/admin/users?page=1&sort=${sort}&dir=${dir}"
                   class="svc-admin-btn-ghost">
                    <i class="ti ti-list-numbers"></i>
                    <span data-i18n="admin.paginateUsers">Phân trang</span>
                </a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/admin/users?showAll=1&sort=${sort}&dir=${dir}"
                   class="svc-admin-btn-ghost">
                    <i class="ti ti-eye"></i>
                    <span data-i18n="admin.viewAllUsers">Xem tất cả</span>
                </a>
            </c:otherwise>
        </c:choose>

        <a href="${pageContext.request.contextPath}/admin/user-edit" class="svc-admin-btn-primary">
            <i class="ti ti-plus"></i>
            <span data-i18n="admin.addNewUser">Thêm Người Dùng Mới</span>
        </a>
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
    <c:choose>
        <c:when test="${empty users}">
            <div class="svc-tx-empty">
                <h3 data-i18n="admin.noUsers">Chưa có người dùng nào</h3>
            </div>
        </c:when>
        <c:otherwise>
            <c:set var="modeParam" value="${showAll ? 'showAll=1' : 'page=1'}"/>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th>
                                <a class="svc-sort-link ${sort == 'id' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=id&dir=${sort == 'id' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span>ID</span>
                                    <i class="ti ${sort == 'id' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'username' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=username&dir=${sort == 'username' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colUsername">Tên đăng nhập</span>
                                    <i class="ti ${sort == 'username' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'fullName' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=fullName&dir=${sort == 'fullName' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colFullName">Họ Tên</span>
                                    <i class="ti ${sort == 'fullName' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'email' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=email&dir=${sort == 'email' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span>Email</span>
                                    <i class="ti ${sort == 'email' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'phone' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=phone&dir=${sort == 'phone' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colPhone">Số Điện Thoại</span>
                                    <i class="ti ${sort == 'phone' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'role' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=role&dir=${sort == 'role' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colRole">Vai Trò</span>
                                    <i class="ti ${sort == 'role' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'status' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=status&dir=${sort == 'status' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colStatus">Trạng Thái</span>
                                    <i class="ti ${sort == 'status' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'createdAt' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/users?${modeParam}&sort=createdAt&dir=${sort == 'createdAt' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colCreated">Ngày Tạo</span>
                                    <i class="ti ${sort == 'createdAt' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td><strong>#${u.userId}</strong></td>
                                <td><strong><c:out value="${u.username}"/></strong></td>
                                <td><c:out value="${u.fullName}"/></td>
                                <td><c:out value="${u.email}"/></td>
                                <td><c:out value="${empty u.phone ? '—' : u.phone}"/></td>
                                <td class="svc-col-center">
                                    <span class="svc-badge-role ${u.role == 'ADMIN' ? 'svc-badge-role--admin' : (u.role == 'STAFF' ? 'svc-badge-role--staff' : 'svc-badge-role--customer')}">
                                        <c:out value="${u.role == 'ADMIN' ? 'Admin' : (u.role == 'STAFF' ? 'Staff' : 'Customer')}"/>
                                    </span>
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${u.status}">
                                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hoạt động</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.lockedStatus">Đã khóa</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy"/>
                                </td>
                                <td class="svc-col-center">
                                    <div class="svc-action-group">
                                        <a href="${pageContext.request.contextPath}/admin/user-edit?id=${u.userId}"
                                           class="svc-icon-btn svc-icon-btn--edit"
                                           title="Edit" data-i18n-title="admin.editTooltip">
                                            <i class="ti ti-pencil"></i>
                                        </a>

                                        <form method="post" action="${pageContext.request.contextPath}/admin/users"
                                              class="svc-admin-confirm-form"
                                              data-confirm-type="${u.status ? 'lock' : 'unlock'}"
                                              data-target-name="<c:out value='${u.username}'/>">
                                            <input type="hidden" name="action" value="toggle">
                                            <input type="hidden" name="userId" value="${u.userId}">
                                            <input type="hidden" name="page" value="${page}">
                                            <input type="hidden" name="sort" value="${sort}">
                                            <input type="hidden" name="dir" value="${dir}">
                                            <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                            <button type="submit"
                                                    class="svc-icon-btn ${u.status ? 'svc-icon-btn--lock' : 'svc-icon-btn--unlock'}"
                                                    ${u.userId == currentUserId ? 'disabled' : ''}
                                                    title="${u.status ? 'Lock' : 'Unlock'}">
                                                <i class="ti ${u.status ? 'ti-lock' : 'ti-lock-open'}"></i>
                                            </button>
                                        </form>

                                        <form method="post" action="${pageContext.request.contextPath}/admin/users"
                                              class="svc-admin-confirm-form"
                                              data-confirm-type="delete"
                                              data-target-name="<c:out value='${u.username}'/>">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="userId" value="${u.userId}">
                                            <input type="hidden" name="page" value="${page}">
                                            <input type="hidden" name="sort" value="${sort}">
                                            <input type="hidden" name="dir" value="${dir}">
                                            <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                            <button type="submit"
                                                    class="svc-icon-btn svc-icon-btn--delete"
                                                    ${u.userId == currentUserId ? 'disabled' : ''}
                                                    title="Delete">
                                                <i class="ti ti-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="svc-admin-mobile-cards">
                <c:forEach var="u" items="${users}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <div>
                                <strong>#${u.userId} · <c:out value="${u.username}"/></strong>
                            </div>
                            <span class="svc-badge-role ${u.role == 'ADMIN' ? 'svc-badge-role--admin' : (u.role == 'STAFF' ? 'svc-badge-role--staff' : 'svc-badge-role--customer')}">
                                <c:out value="${u.role}"/>
                            </span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colFullName">Họ Tên</span>
                            <strong><c:out value="${u.fullName}"/></strong>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span>Email</span>
                            <span><c:out value="${u.email}"/></span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colPhone">Số Điện Thoại</span>
                            <span><c:out value="${empty u.phone ? '—' : u.phone}"/></span>
                        </div>
                        <div class="svc-admin-mcard-foot">
                            <c:choose>
                                <c:when test="${u.status}">
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.lockedStatus">Đã khóa</span>
                                </c:otherwise>
                            </c:choose>
                            <div class="svc-action-group">
                                <a href="${pageContext.request.contextPath}/admin/user-edit?id=${u.userId}"
                                   class="svc-icon-btn svc-icon-btn--edit"><i class="ti ti-pencil"></i></a>
                                <form method="post" action="${pageContext.request.contextPath}/admin/users"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="${u.status ? 'lock' : 'unlock'}"
                                      data-target-name="<c:out value='${u.username}'/>">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="userId" value="${u.userId}">
                                    <input type="hidden" name="page" value="${page}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                    <button type="submit"
                                            class="svc-icon-btn ${u.status ? 'svc-icon-btn--lock' : 'svc-icon-btn--unlock'}"
                                            ${u.userId == currentUserId ? 'disabled' : ''}>
                                        <i class="ti ${u.status ? 'ti-lock' : 'ti-lock-open'}"></i>
                                    </button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/users"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="delete"
                                      data-target-name="<c:out value='${u.username}'/>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="userId" value="${u.userId}">
                                    <input type="hidden" name="page" value="${page}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                    <button type="submit"
                                            class="svc-icon-btn svc-icon-btn--delete"
                                            ${u.userId == currentUserId ? 'disabled' : ''}>
                                        <i class="ti ti-trash"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>

            <div class="svc-admin-table-foot">
                <c:choose>
                    <c:when test="${showAll}">
                        <div>
                            <span data-i18n="admin.showingAllUsers">Đang hiển thị tất cả</span>
                            <strong>${totalUsers}</strong>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div>
                            <span data-i18n="admin.pageLabel">Trang</span>
                            <strong>${page} / ${totalPages}</strong>
                            (<span data-i18n="admin.totalUsersLabel">Tổng</span> ${totalUsers})
                        </div>
                        <c:if test="${totalPages > 1}">
                            <nav class="svc-pagination" aria-label="Users pagination">
                                <a href="${pageContext.request.contextPath}/admin/users?page=${page > 1 ? page - 1 : 1}&sort=${sort}&dir=${dir}"
                                   class="svc-page-edge ${page <= 1 ? 'disabled' : ''}">&lsaquo;</a>
                                <c:if test="${startPage > 1}">
                                    <span class="svc-page-ellipsis">...</span>
                                </c:if>
                                <c:forEach var="p" begin="${startPage}" end="${endPage}">
                                    <a href="${pageContext.request.contextPath}/admin/users?page=${p}&sort=${sort}&dir=${dir}"
                                       class="svc-page-num ${p == page ? 'active' : ''}">${p}</a>
                                </c:forEach>
                                <c:if test="${endPage < totalPages}">
                                    <span class="svc-page-ellipsis">...</span>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/admin/users?page=${page < totalPages ? page + 1 : totalPages}&sort=${sort}&dir=${dir}"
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
