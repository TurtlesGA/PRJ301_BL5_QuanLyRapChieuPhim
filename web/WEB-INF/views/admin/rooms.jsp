<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.roomsTitle">Danh Sách Phòng Chiếu</h1>
    <button type="button" class="svc-admin-btn-primary" id="svcOpenAddRoomBtn">
        <i class="ti ti-plus"></i>
        <span data-i18n="admin.addNewRoom">Thêm Phòng Mới</span>
    </button>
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
    <div class="svc-admin-filter-bar">
        <div class="svc-admin-filter-group">
            <a href="${pageContext.request.contextPath}/admin/rooms?type=ALL&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == 'ALL' ? 'active' : ''}" data-i18n="admin.filterAll">Tất cả</a>
            <a href="${pageContext.request.contextPath}/admin/rooms?type=2D&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == '2D' ? 'active' : ''}">2D</a>
            <a href="${pageContext.request.contextPath}/admin/rooms?type=3D&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == '3D' ? 'active' : ''}">3D</a>
            <a href="${pageContext.request.contextPath}/admin/rooms?type=IMAX&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == 'IMAX' ? 'active' : ''}">IMAX</a>
            <a href="${pageContext.request.contextPath}/admin/rooms?type=4DX&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${typeFilter == '4DX' ? 'active' : ''}">4DX</a>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty rooms}">
            <div class="svc-tx-empty">
                <h3 data-i18n="admin.noRooms">Chưa có phòng chiếu nào</h3>
            </div>
        </c:when>
        <c:otherwise>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th>
                                <a class="svc-sort-link ${sort == 'id' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=id&dir=${sort == 'id' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span>ID</span>
                                    <i class="ti ${sort == 'id' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'name' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=name&dir=${sort == 'name' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colRoomName">Tên Phòng</span>
                                    <i class="ti ${sort == 'name' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'type' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=type&dir=${sort == 'type' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colRoomType">Loại Phòng</span>
                                    <i class="ti ${sort == 'type' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'rows' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=rows&dir=${sort == 'rows' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colRows">Số Hàng</span>
                                    <i class="ti ${sort == 'rows' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'cols' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=cols&dir=${sort == 'cols' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colCols">Số Ghế / Hàng</span>
                                    <i class="ti ${sort == 'cols' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'seats' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=seats&dir=${sort == 'seats' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colTotalSeats">Tổng Ghế</span>
                                    <i class="ti ${sort == 'seats' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'status' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/rooms?type=${typeFilter}&sort=status&dir=${sort == 'status' and dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colStatus">Trạng Thái</span>
                                    <i class="ti ${sort == 'status' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${rooms}">
                            <tr>
                                <td><strong>#${r.roomId}</strong></td>
                                <td><strong class="svc-room-name"><c:out value="${r.roomName}"/></strong></td>
                                <td class="svc-col-center">
                                    <span class="svc-badge-type"><c:out value="${r.roomType}"/></span>
                                </td>
                                <td class="svc-col-center">${r.totalRows} <span data-i18n="admin.rowsUnit">hàng</span></td>
                                <td class="svc-col-center">${r.totalCols} <span data-i18n="admin.seatsUnit">ghế</span></td>
                                <td class="svc-col-center"><strong>${r.seatCount} <span data-i18n="admin.seatsUnit">ghế</span></strong></td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${r.status}">
                                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hoạt động</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.pausedStatus">Tạm ngưng</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <div class="svc-action-group">
                                        <a href="${pageContext.request.contextPath}/admin/room-seats?roomId=${r.roomId}"
                                           class="svc-icon-btn svc-icon-btn--seats"
                                           title="Sơ đồ ghế / Seat Layout">
                                            <i class="ti ti-armchair"></i>
                                        </a>
                                        <button type="button"
                                                class="svc-icon-btn svc-icon-btn--edit svc-open-edit-room-btn"
                                                data-room-id="${r.roomId}"
                                                data-room-name="<c:out value='${r.roomName}'/>"
                                                data-room-type="${r.roomType}"
                                                title="Edit">
                                            <i class="ti ti-pencil"></i>
                                        </button>

                                        <form method="post" action="${pageContext.request.contextPath}/admin/rooms"
                                              class="svc-admin-confirm-form"
                                              data-confirm-type="toggle-room"
                                              data-target-name="<c:out value='${r.roomName}'/>">
                                            <input type="hidden" name="action" value="toggle">
                                            <input type="hidden" name="roomId" value="${r.roomId}">
                                            <input type="hidden" name="filterType" value="${typeFilter}">
                                            <input type="hidden" name="sort" value="${sort}">
                                            <input type="hidden" name="dir" value="${dir}">
                                            <button type="submit"
                                                    class="svc-icon-btn ${r.status ? 'svc-icon-btn--lock' : 'svc-icon-btn--unlock'}"
                                                    title="${r.status ? 'Pause' : 'Activate'}">
                                                <i class="ti ${r.status ? 'ti-player-pause' : 'ti-player-play'}"></i>
                                            </button>
                                        </form>

                                        <form method="post" action="${pageContext.request.contextPath}/admin/rooms"
                                              class="svc-admin-confirm-form"
                                              data-confirm-type="delete"
                                              data-target-name="<c:out value='${r.roomName}'/>">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="roomId" value="${r.roomId}">
                                            <input type="hidden" name="filterType" value="${typeFilter}">
                                            <input type="hidden" name="sort" value="${sort}">
                                            <input type="hidden" name="dir" value="${dir}">
                                            <button type="submit"
                                                    class="svc-icon-btn svc-icon-btn--delete"
                                                    ${r.showtimeCount > 0 ? 'disabled' : ''}
                                                    title="${r.showtimeCount > 0 ? 'Room has showtimes' : 'Delete'}">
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
                <c:forEach var="r" items="${rooms}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <strong class="svc-room-name">#${r.roomId} · <c:out value="${r.roomName}"/></strong>
                            <span class="svc-badge-type"><c:out value="${r.roomType}"/></span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colDimensions">Kích thước</span>
                            <span>${r.totalRows} x ${r.totalCols} (${r.seatCount} <span data-i18n="admin.seatsUnit">ghế</span>)</span>
                        </div>
                        <div class="svc-admin-mcard-foot">
                            <c:choose>
                                <c:when test="${r.status}">
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.pausedStatus">Tạm ngưng</span>
                                </c:otherwise>
                            </c:choose>
                            <div class="svc-action-group">
                                <a href="${pageContext.request.contextPath}/admin/room-seats?roomId=${r.roomId}"
                                   class="svc-icon-btn svc-icon-btn--seats"
                                   title="Sơ đồ ghế / Seat Layout">
                                    <i class="ti ti-armchair"></i>
                                </a>
                                <button type="button"
                                        class="svc-icon-btn svc-icon-btn--edit svc-open-edit-room-btn"
                                        data-room-id="${r.roomId}"
                                        data-room-name="<c:out value='${r.roomName}'/>"
                                        data-room-type="${r.roomType}">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/rooms"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="toggle-room"
                                      data-target-name="<c:out value='${r.roomName}'/>">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="roomId" value="${r.roomId}">
                                    <input type="hidden" name="filterType" value="${typeFilter}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <button type="submit" class="svc-icon-btn ${r.status ? 'svc-icon-btn--lock' : 'svc-icon-btn--unlock'}">
                                        <i class="ti ${r.status ? 'ti-player-pause' : 'ti-player-play'}"></i>
                                    </button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/rooms"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="delete"
                                      data-target-name="<c:out value='${r.roomName}'/>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="roomId" value="${r.roomId}">
                                    <input type="hidden" name="filterType" value="${typeFilter}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete" ${r.showtimeCount > 0 ? 'disabled' : ''}>
                                        <i class="ti ti-trash"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<!-- Modal Add / Edit Room -->
<div class="svc-admin-modal-backdrop" id="svcRoomModal" aria-hidden="true">
    <div class="svc-admin-modal" role="dialog" aria-modal="true">
        <div class="svc-admin-modal-head">
            <h2 class="svc-admin-modal-title" id="svcRoomModalTitle" data-i18n="admin.addNewRoom">Thêm Phòng Mới</h2>
            <button type="button" class="svc-modal-close" id="svcCloseRoomModalBtn" aria-label="Close">
                <i class="ti ti-x"></i>
            </button>
        </div>

        <form method="post" action="${pageContext.request.contextPath}/admin/rooms">
            <input type="hidden" name="action" id="svcRoomAction" value="add">
            <input type="hidden" name="roomId" id="svcRoomId" value="">
            <input type="hidden" name="filterType" value="${typeFilter}">
            <input type="hidden" name="sort" value="${sort}">
            <input type="hidden" name="dir" value="${dir}">

            <div class="svc-admin-field" style="margin-bottom: 14px;">
                <label data-i18n="admin.colRoomName">Tên Phòng *</label>
                <input type="text" name="roomName" id="svcRoomName" required maxlength="100"
                       placeholder="VD: Phòng chiếu số 11 (2D)"
                       data-i18n-placeholder="admin.phRoomName">
            </div>

            <div class="svc-admin-field" style="margin-bottom: 14px;">
                <label data-i18n="admin.colRoomType">Loại Phòng *</label>
                <select name="roomType" id="svcRoomType" required>
                    <option value="2D">2D</option>
                    <option value="3D">3D</option>
                    <option value="IMAX">IMAX</option>
                    <option value="4DX">4DX</option>
                </select>
            </div>

            <div class="svc-admin-form-grid" id="svcRoomDimensionsWrap">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldRows">Số hàng (1–26) *</label>
                    <input type="number" name="totalRows" id="svcRoomRows" min="1" max="26" required
                           placeholder="VD: 10"
                           data-i18n-placeholder="admin.phRoomRows">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldCols">Số ghế mỗi hàng (1–30) *</label>
                    <input type="number" name="totalCols" id="svcRoomCols" min="1" max="30" required
                           placeholder="VD: 16"
                           data-i18n-placeholder="admin.phRoomCols">
                </div>
            </div>

            <div class="svc-admin-form-actions">
                <a href="#" id="svcRoomEditSeatsLink" class="svc-admin-btn-secondary" style="display: none;">
                    <i class="ti ti-armchair"></i>
                    <span data-i18n="admin.editSeatLayoutBtn">Chỉnh Sửa Sơ Đồ Ghế</span>
                </a>
                <button type="button" class="svc-admin-btn-ghost" id="svcCancelRoomModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                <button type="submit" class="svc-admin-btn-primary">
                    <i class="ti ti-device-floppy"></i>
                    <span data-i18n="admin.saveRoomBtn">Lưu Phòng Chiếu</span>
                </button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
