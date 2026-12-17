<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.showtimesTitle">Quản Lý Suất Chiếu</h1>
    <div class="svc-admin-head-actions">
        <button type="button" id="svcToggleAddShowtimeBtn" class="svc-admin-btn-primary" aria-expanded="false">
            <i class="ti ti-plus"></i>
            <span data-i18n="admin.addShowtimeBtn">Thêm Suất Chiếu</span>
        </button>
        <form method="post" action="${pageContext.request.contextPath}/admin/showtimes"
              class="svc-admin-confirm-form" data-confirm-type="cleanup-expired" style="display:inline;">
            <input type="hidden" name="action" value="cleanup">
            <button type="submit" class="svc-admin-btn-gold">
                <i class="ti ti-broom"></i>
                <span data-i18n="admin.cleanupExpiredBtn">Dọn dẹp quá hạn</span>
                <c:if test="${expiredCount > 0}">
                    <span>(${expiredCount})</span>
                </c:if>
            </button>
        </form>
        <c:choose>
            <c:when test="${showAll}">
                <a href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&page=1&sort=${sort}&dir=${dir}"
                   class="svc-admin-btn-ghost">
                    <i class="ti ti-list-numbers"></i>
                    <span data-i18n="admin.paginateUsers">Phân trang</span>
                </a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&showAll=1&sort=${sort}&dir=${dir}"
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

<section id="svcAddShowtimeCard" class="svc-admin-card" style="margin-bottom: 22px; display: none;">
    <h2 class="svc-admin-sec-title" style="margin-bottom: 14px;" data-i18n="admin.addShowtimeTitle">Thêm Suất Chiếu Mới</h2>
    <form method="post" action="${pageContext.request.contextPath}/admin/showtimes">
        <input type="hidden" name="action" value="add">
        <div class="svc-admin-form-grid">
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldMovie">Phim *</label>
                <select name="movieId" required>
                    <c:forEach var="m" items="${movies}">
                        <option value="${m.id}"><c:out value="${m.name}"/> (${m.extra}m)</option>
                    </c:forEach>
                </select>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldRoom">Phòng chiếu *</label>
                <select name="roomId" required>
                    <c:forEach var="r" items="${rooms}">
                        <option value="${r.id}"><c:out value="${r.name}"/><c:if test="${not empty r.extra and not r.name.contains(r.extra)}"> (${r.extra})</c:if></option>
                    </c:forEach>
                </select>
            </div>
        </div>
        <div class="svc-admin-form-grid-3" style="margin-top: 14px;">
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldShowDate">Ngày chiếu *</label>
                <input type="text" name="showDate" class="svc-dmy-picker" inputmode="numeric" maxlength="10"
                       placeholder="dd/mm/yyyy"
                       pattern="^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$" required>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldStartTime">Giờ bắt đầu *</label>
                <input type="hidden" name="startTime" id="svcAddShowtimeStart" value="19:30">
                <div style="display: flex; align-items: center; gap: 6px;">
                    <input type="number" class="svc-time-wheel svc-time-hour" data-target="svcAddShowtimeStart"
                           min="0" max="23" step="1" value="19" aria-label="Hour (0-23)"
                           title="Lăn chuột 00-23" style="flex: 1; text-align: center;">
                    <span style="color: #9ca3af; font-weight: 700;">:</span>
                    <input type="number" class="svc-time-wheel svc-time-min" data-target="svcAddShowtimeStart"
                           min="0" max="59" step="1" value="30" aria-label="Minute (0-59)"
                           title="Lăn chuột 00-59" style="flex: 1; text-align: center;">
                </div>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldBasePrice">Giá gốc (VNĐ) *</label>
                <input type="number" name="basePrice" min="10000" step="1000" required
                       placeholder="VD: 95000" data-i18n-placeholder="admin.phBasePrice">
            </div>
        </div>
        <div class="svc-admin-form-actions">
            <button type="submit" class="svc-admin-btn-primary">
                <i class="ti ti-plus"></i>
                <span data-i18n="admin.addShowtimeBtn">Thêm Suất Chiếu</span>
            </button>
        </div>
    </form>
</section>

<section class="svc-admin-card">
    <div class="svc-admin-sec-head" style="flex-wrap: wrap;">
        <h2 class="svc-admin-sec-title" data-i18n="admin.showtimeListTitle">Danh Sách Suất Chiếu</h2>
        <form method="get" action="${pageContext.request.contextPath}/admin/showtimes"
              style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap;">
            <input type="hidden" name="sort" value="${sort}">
            <input type="hidden" name="dir" value="${dir}">
            <c:if test="${showAll}">
                <input type="hidden" name="showAll" value="1">
            </c:if>
            <select name="filterMovieId" style="height: 36px; padding: 0 10px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16); background: #0d1018; color: #fff; font-size: 0.84rem;">
                <option value="" data-i18n="admin.filterMovieAll">Tất cả phim</option>
                <c:forEach var="m" items="${movies}">
                    <option value="${m.id}" ${filterMovieId == m.id ? 'selected' : ''}><c:out value="${m.name}"/></option>
                </c:forEach>
            </select>
            <input type="text" name="filterDate" value="${filterDate}"
                   class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                   pattern="^$|^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$"
                   style="width: 138px; height: 36px; padding: 0 10px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16); background: #0d1018; color: #fff; font-size: 0.84rem;">
            <button type="submit" class="svc-admin-btn-gold" style="height: 36px;">
                <i class="ti ti-filter"></i>
                <span data-i18n="admin.filterBtn">Lọc</span>
            </button>
            <c:if test="${not empty filterMovieId or not empty filterDate}">
                <a href="${pageContext.request.contextPath}/admin/showtimes" class="svc-admin-btn-ghost" style="height: 36px;" data-i18n="admin.resetBtn">Đặt lại</a>
            </c:if>
        </form>
    </div>

    <c:set var="modeParam" value="${showAll ? 'showAll=1' : 'page=1'}"/>
    <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
        <table class="svc-admin-table">
            <thead>
                <tr>
                    <th>
                        <a class="svc-sort-link ${sort == 'id' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=id&dir=${sort == 'id' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span>ID</span>
                            <i class="ti ${sort == 'id' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th>
                        <a class="svc-sort-link ${sort == 'movie' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=movie&dir=${sort == 'movie' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colMovie">Phim</span>
                            <i class="ti ${sort == 'movie' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th>
                        <a class="svc-sort-link ${sort == 'room' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=room&dir=${sort == 'room' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colRoom">Phòng</span>
                            <i class="ti ${sort == 'room' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'date' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=date&dir=${sort == 'date' and dir == 'desc' ? 'asc' : 'desc'}">
                            <span data-i18n="admin.colShowDate">Ngày</span>
                            <i class="ti ${sort == 'date' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'time' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=time&dir=${sort == 'time' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colSlot">Khung giờ</span>
                            <i class="ti ${sort == 'time' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-right">
                        <a class="svc-sort-link ${sort == 'price' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=price&dir=${sort == 'price' and dir == 'desc' ? 'asc' : 'desc'}">
                            <span data-i18n="admin.colBasePrice">Giá gốc</span>
                            <i class="ti ${sort == 'price' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'status' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&${modeParam}&sort=status&dir=${sort == 'status' and dir == 'desc' ? 'asc' : 'desc'}">
                            <span data-i18n="admin.colStatus">Trạng Thái</span>
                            <i class="ti ${sort == 'status' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="st" items="${showtimes}">
                    <tr>
                        <td><strong>#${st.showtimeId}</strong></td>
                        <td><strong><c:out value="${st.movieTitle}"/></strong></td>
                        <td><span class="svc-room-name"><c:out value="${st.roomName}"/></span></td>
                        <td class="svc-col-center"><fmt:formatDate value="${st.showDate}" pattern="dd/MM/yyyy"/></td>
                        <td class="svc-col-center">${st.startTime} - ${st.endTime}</td>
                        <td class="svc-col-right" style="color: var(--svc-gold); font-weight: 700;">
                            <fmt:formatNumber value="${st.basePrice}" type="number" groupingUsed="true"/>đ
                        </td>
                        <td class="svc-col-center">
                            <c:choose>
                                <c:when test="${st.status == 'CLOSED'}">
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.statusClosed">Ngừng bán</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusOpen">Mở bán</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="svc-col-center">
                            <div class="svc-action-group">
                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-showtime-btn"
                                        title="Chỉnh sửa"
                                        data-showtime-id="${st.showtimeId}"
                                        data-movie-id="${st.movieId}"
                                        data-room-id="${st.roomId}"
                                        data-show-date="${st.rawDate}"
                                        data-start-time="${st.startTime}"
                                        data-base-price="${st.basePrice}"
                                        data-booking-count="${st.bookingCount}">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/showtimes"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="toggle-item"
                                      data-target-name="<c:out value='${st.movieTitle}'/> (${st.startTime})">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="showtimeId" value="${st.showtimeId}">
                                    <input type="hidden" name="filterMovieId" value="${filterMovieId}">
                                    <input type="hidden" name="filterDate" value="${filterDate}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                    <input type="hidden" name="page" value="${page}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--lock"
                                            data-i18n-title="${st.status == 'OPEN' ? 'admin.pauseShowtimeBtn' : 'admin.resumeShowtimeBtn'}"
                                            title="${st.status == 'OPEN' ? 'Ngưng bán vé' : 'Mở bán lại'}"
                                            ${st.status == 'CLOSED' and st.expired ? 'disabled' : ''}>
                                        <i class="ti ${st.status == 'OPEN' ? 'ti-player-pause' : 'ti-player-play'}"></i>
                                    </button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/showtimes"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="delete"
                                      data-target-name="<c:out value='${st.movieTitle}'/> (${st.startTime})">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="showtimeId" value="${st.showtimeId}">
                                    <input type="hidden" name="filterMovieId" value="${filterMovieId}">
                                    <input type="hidden" name="filterDate" value="${filterDate}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                    <input type="hidden" name="page" value="${page}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete"
                                            ${st.bookingCount > 0 ? 'disabled' : ''}>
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
        <c:forEach var="st" items="${showtimes}">
            <article class="svc-admin-mcard">
                <div class="svc-admin-mcard-head">
                    <strong>#<c:out value="${st.showtimeId}"/> · <c:out value="${st.movieTitle}"/></strong>
                    <c:choose>
                        <c:when test="${st.status == 'CLOSED'}">
                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.statusClosed">Ngừng bán</span>
                        </c:when>
                        <c:otherwise>
                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusOpen">Mở bán</span>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="svc-admin-mcard-row">
                    <span data-i18n="admin.colRoom">Phòng</span>
                    <span class="svc-room-name"><c:out value="${st.roomName}"/></span>
                </div>
                <div class="svc-admin-mcard-row">
                    <span data-i18n="admin.colSlot">Khung giờ</span>
                    <span>${st.startTime} - ${st.endTime} · <fmt:formatDate value="${st.showDate}" pattern="dd/MM/yyyy"/></span>
                </div>
                <div class="svc-admin-mcard-foot">
                    <strong style="color: var(--svc-gold);">
                        <fmt:formatNumber value="${st.basePrice}" type="number" groupingUsed="true"/>đ
                    </strong>
                    <div class="svc-action-group">
                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-showtime-btn"
                                data-showtime-id="${st.showtimeId}"
                                data-movie-id="${st.movieId}"
                                data-room-id="${st.roomId}"
                                data-show-date="${st.rawDate}"
                                data-start-time="${st.startTime}"
                                data-base-price="${st.basePrice}"
                                data-booking-count="${st.bookingCount}">
                            <i class="ti ti-pencil"></i>
                        </button>
                        <form method="post" action="${pageContext.request.contextPath}/admin/showtimes"
                              class="svc-admin-confirm-form"
                              data-confirm-type="toggle-item"
                              data-target-name="<c:out value='${st.movieTitle}'/> (${st.startTime})">
                            <input type="hidden" name="action" value="toggle">
                            <input type="hidden" name="showtimeId" value="${st.showtimeId}">
                            <input type="hidden" name="filterMovieId" value="${filterMovieId}">
                            <input type="hidden" name="filterDate" value="${filterDate}">
                            <input type="hidden" name="sort" value="${sort}">
                            <input type="hidden" name="dir" value="${dir}">
                            <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                            <input type="hidden" name="page" value="${page}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--lock"
                                    ${st.status == 'CLOSED' and st.expired ? 'disabled' : ''}>
                                <i class="ti ${st.status == 'OPEN' ? 'ti-player-pause' : 'ti-player-play'}"></i>
                            </button>
                        </form>
                        <form method="post" action="${pageContext.request.contextPath}/admin/showtimes"
                              class="svc-admin-confirm-form"
                              data-confirm-type="delete"
                              data-target-name="<c:out value='${st.movieTitle}'/>">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="showtimeId" value="${st.showtimeId}">
                            <input type="hidden" name="filterMovieId" value="${filterMovieId}">
                            <input type="hidden" name="filterDate" value="${filterDate}">
                            <input type="hidden" name="sort" value="${sort}">
                            <input type="hidden" name="dir" value="${dir}">
                            <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                            <input type="hidden" name="page" value="${page}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete" ${st.bookingCount > 0 ? 'disabled' : ''}>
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
                    <strong>${totalShowtimes}</strong>
                </div>
            </c:when>
            <c:otherwise>
                <div>
                    <span data-i18n="admin.pageLabel">Trang</span>
                    <strong>${page} / ${totalPages}</strong>
                    (<span data-i18n="admin.totalOrdersLabel">Tổng</span> ${totalShowtimes})
                </div>
                <c:if test="${totalPages > 1}">
                    <nav class="svc-pagination" aria-label="Showtimes pagination">
                        <a href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&page=${page > 1 ? page - 1 : 1}&sort=${sort}&dir=${dir}"
                           class="svc-page-edge ${page <= 1 ? 'disabled' : ''}">&lsaquo;</a>
                        <c:if test="${startPage > 1}">
                            <span class="svc-page-ellipsis">...</span>
                        </c:if>
                        <c:forEach var="p" begin="${startPage}" end="${endPage}">
                            <a href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&page=${p}&sort=${sort}&dir=${dir}"
                               class="svc-page-num ${p == page ? 'active' : ''}">${p}</a>
                        </c:forEach>
                        <c:if test="${endPage < totalPages}">
                            <span class="svc-page-ellipsis">...</span>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/admin/showtimes?filterMovieId=${filterMovieId}&filterDate=${filterDate}&page=${page < totalPages ? page + 1 : totalPages}&sort=${sort}&dir=${dir}"
                           class="svc-page-edge ${page >= totalPages ? 'disabled' : ''}">&rsaquo;</a>
                    </nav>
                </c:if>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<!-- EDIT SHOWTIME MODAL -->
<div class="svc-admin-modal-backdrop" id="svcEditShowtimeModal">
    <div class="svc-admin-modal">
        <div class="svc-admin-modal-head">
            <h3 data-i18n="admin.editShowtimeTitle">Chỉnh Sửa Suất Chiếu</h3>
            <button type="button" class="svc-actor-close-btn" id="svcCloseShowtimeModalBtn" aria-label="Close">
                <i class="ti ti-x"></i>
            </button>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/admin/showtimes" id="svcEditShowtimeForm">
            <input type="hidden" name="action" value="edit">
            <input type="hidden" name="showtimeId" id="svcEditShowtimeId" value="">
            <input type="hidden" name="filterMovieId" value="${filterMovieId}">
            <input type="hidden" name="filterDate" value="${filterDate}">
            <input type="hidden" name="sort" value="${sort}">
            <input type="hidden" name="dir" value="${dir}">
            <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
            <input type="hidden" name="page" value="${page}">

            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldMovie">Phim *</label>
                    <select name="movieId" id="svcEditShowtimeMovieId" required>
                        <c:forEach var="m" items="${movies}">
                            <option value="${m.id}"><c:out value="${m.name}"/> (${m.extra}m)</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldRoom">Phòng chiếu *</label>
                    <select name="roomId" id="svcEditShowtimeRoomId" required>
                        <c:forEach var="r" items="${rooms}">
                            <option value="${r.id}"><c:out value="${r.name}"/><c:if test="${not empty r.extra and not r.name.contains(r.extra)}"> (${r.extra})</c:if></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldShowDate">Ngày chiếu *</label>
                    <input type="text" name="showDate" id="svcEditShowtimeDate"
                           class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                           pattern="^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$" required>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldStartTime">Giờ bắt đầu *</label>
                    <input type="hidden" name="startTime" id="svcEditShowtimeStart" value="19:30">
                    <div style="display: flex; align-items: center; gap: 6px;">
                        <input type="number" class="svc-time-wheel svc-time-hour" id="svcEditShowtimeHour" data-target="svcEditShowtimeStart"
                               min="0" max="23" step="1" value="19" aria-label="Hour (0-23)"
                               title="Lăn chuột 00-23" style="flex: 1; text-align: center;">
                        <span style="color: #9ca3af; font-weight: 700;">:</span>
                        <input type="number" class="svc-time-wheel svc-time-min" id="svcEditShowtimeMin" data-target="svcEditShowtimeStart"
                               min="0" max="59" step="1" value="30" aria-label="Minute (0-59)"
                               title="Lăn chuột 00-59" style="flex: 1; text-align: center;">
                    </div>
                </div>
                <div class="svc-admin-field" style="grid-column: 1 / -1;">
                    <label data-i18n="admin.fieldBasePrice">Giá gốc (VNĐ) *</label>
                    <input type="number" name="basePrice" id="svcEditShowtimePrice" min="10000" step="1000" required>
                </div>
            </div>

            <div class="svc-admin-form-actions">
                <button type="button" class="svc-admin-btn-ghost" id="svcCancelShowtimeModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
