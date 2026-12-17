<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="${empty editUser ? 'admin.createUserTitle' : 'admin.editUserTitle'}">
        <c:out value="${empty editUser ? 'THÊM NGƯỜI DÙNG MỚI' : 'CHỈNH SỬA NGƯỜI DÙNG'}"/>
    </h1>
    <a href="${pageContext.request.contextPath}/admin/users" class="svc-admin-btn-ghost">
        <i class="ti ti-arrow-left"></i>
        <span data-i18n="admin.backBtn">Quay Lại</span>
    </a>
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
    <form method="post" action="${pageContext.request.contextPath}/admin/user-edit">
        <c:if test="${not empty editUser}">
            <input type="hidden" name="userId" value="${editUser.userId}">
        </c:if>

        <div class="svc-admin-form-grid">
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldUsername">Tên đăng nhập *</label>
                <input type="text" name="username" required
                       value="<c:out value='${editUser.username}'/>"
                       ${not empty editUser ? 'readonly style="opacity:0.7;cursor:not-allowed;"' : ''}
                       placeholder="VD: nguyenvana"
                       data-i18n-placeholder="admin.phUsername">
            </div>

            <div class="svc-admin-field">
                <label data-i18n="${empty editUser ? 'admin.fieldPasswordRequired' : 'admin.fieldPasswordOptional'}">
                    <c:out value="${empty editUser ? 'Mật khẩu *' : 'Mật khẩu (để trống nếu giữ nguyên)'}"/>
                </label>
                <input type="password" name="password" ${empty editUser ? 'required minlength="6"' : 'minlength="6"'}
                       placeholder="${empty editUser ? 'Tối thiểu 6 ký tự' : 'Để trống nếu không đổi mật khẩu'}"
                       data-i18n-placeholder="${empty editUser ? 'admin.phPasswordNew' : 'admin.phPasswordKeep'}">
            </div>

            <div class="svc-admin-field">
                <label data-i18n="admin.fieldFullName">Họ và tên *</label>
                <input type="text" name="fullName" required
                       value="<c:out value='${editUser.fullName}'/>"
                       placeholder="VD: Nguyễn Văn An"
                       data-i18n-placeholder="admin.phFullName">
            </div>

            <div class="svc-admin-field">
                <label>Email *</label>
                <input type="email" name="email" required
                       value="<c:out value='${editUser.email}'/>"
                       placeholder="VD: user@svc.vn"
                       data-i18n-placeholder="admin.phEmail">
            </div>
        </div>

        <div class="svc-admin-form-grid-3" style="margin-top: 16px;">
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldPhone">Số điện thoại</label>
                <input type="tel" name="phone"
                       value="<c:out value='${editUser.phone}'/>"
                       placeholder="VD: 0901234567"
                       data-i18n-placeholder="admin.phPhone">
            </div>

            <div class="svc-admin-field">
                <label data-i18n="admin.fieldRole">Vai trò *</label>
                <select name="role" required>
                    <option value="CUSTOMER" ${empty editUser or editUser.role == 'CUSTOMER' ? 'selected' : ''}>Customer</option>
                    <option value="STAFF" ${editUser.role == 'STAFF' ? 'selected' : ''}>Staff</option>
                    <option value="ADMIN" ${editUser.role == 'ADMIN' ? 'selected' : ''}>Admin</option>
                </select>
            </div>

            <div class="svc-admin-field">
                <label data-i18n="admin.fieldStatus">Trạng thái *</label>
                <select name="status" required>
                    <option value="1" ${empty editUser or editUser.status ? 'selected' : ''} data-i18n="admin.activeStatus">Hoạt động</option>
                    <option value="0" ${not empty editUser and not editUser.status ? 'selected' : ''} data-i18n="admin.lockedStatus">Đã khóa</option>
                </select>
            </div>
        </div>

        <div class="svc-admin-form-actions">
            <a href="${pageContext.request.contextPath}/admin/users" class="svc-admin-btn-ghost" data-i18n="admin.cancelBtn">Hủy bỏ</a>
            <button type="submit" class="svc-admin-btn-primary">
                <i class="ti ti-device-floppy"></i>
                <span data-i18n="${empty editUser ? 'admin.createBtn' : 'admin.updateBtn'}">
                    <c:out value="${empty editUser ? 'Tạo Tài Khoản' : 'Cập Nhật'}"/>
                </span>
            </button>
        </div>
    </form>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
