<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.moviesTitle">Danh Sách Phim</h1>
    <div class="svc-admin-head-actions">
        <a href="${pageContext.request.contextPath}/admin/movie-form" class="svc-admin-btn-primary">
            <i class="ti ti-plus"></i>
            <span data-i18n="admin.addMovieBtn">Thêm Phim Mới</span>
        </a>
        <c:choose>
            <c:when test="${showAll}">
                <a href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&page=1&sort=${sort}&dir=${dir}"
                   class="svc-admin-btn-ghost">
                    <i class="ti ti-list-numbers"></i>
                    <span data-i18n="admin.paginateUsers">Phân trang</span>
                </a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&showAll=1&sort=${sort}&dir=${dir}"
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

<section class="svc-admin-card">
    <c:set var="modeParam" value="${showAll ? 'showAll=1' : 'page=1'}"/>
    <div class="svc-admin-filter-bar">
        <div class="svc-admin-filter-group">
            <a href="${pageContext.request.contextPath}/admin/movies?status=ALL&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${statusFilter == 'ALL' ? 'active' : ''}" data-i18n="admin.filterAll">Tất cả</a>
            <a href="${pageContext.request.contextPath}/admin/movies?status=NOW_SHOWING&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${statusFilter == 'NOW_SHOWING' ? 'active' : ''}" data-i18n="admin.movieStatusNow">Đang chiếu</a>
            <a href="${pageContext.request.contextPath}/admin/movies?status=COMING_SOON&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${statusFilter == 'COMING_SOON' ? 'active' : ''}" data-i18n="admin.movieStatusSoon">Sắp chiếu</a>
            <a href="${pageContext.request.contextPath}/admin/movies?status=ENDED&${modeParam}&sort=${sort}&dir=${dir}"
               class="svc-admin-chip ${statusFilter == 'ENDED' ? 'active' : ''}" data-i18n="admin.movieStatusEnded">Đã kết thúc</a>
        </div>
    </div>

    <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
        <table class="svc-admin-table">
            <thead>
                <tr>
                    <th data-i18n="admin.colPoster">Poster</th>
                    <th>
                        <a class="svc-sort-link ${sort == 'title' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&${modeParam}&sort=title&dir=${sort == 'title' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colMovieTitle">Tên phim</span>
                            <i class="ti ${sort == 'title' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th>
                        <a class="svc-sort-link ${sort == 'genre' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&${modeParam}&sort=genre&dir=${sort == 'genre' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colGenre">Thể loại</span>
                            <i class="ti ${sort == 'genre' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'duration' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&${modeParam}&sort=duration&dir=${sort == 'duration' and dir == 'desc' ? 'asc' : 'desc'}">
                            <span data-i18n="admin.colDuration">Thời lượng</span>
                            <i class="ti ${sort == 'duration' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'release' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&${modeParam}&sort=release&dir=${sort == 'release' and dir == 'desc' ? 'asc' : 'desc'}">
                            <span data-i18n="admin.colReleaseDate">Khởi chiếu</span>
                            <i class="ti ${sort == 'release' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'age' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&${modeParam}&sort=age&dir=${sort == 'age' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colAgeRating">Giới hạn tuổi</span>
                            <i class="ti ${sort == 'age' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center">
                        <a class="svc-sort-link ${sort == 'status' ? 'active' : ''}"
                           href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&${modeParam}&sort=status&dir=${sort == 'status' and dir == 'asc' ? 'desc' : 'asc'}">
                            <span data-i18n="admin.colStatus">Trạng thái</span>
                            <i class="ti ${sort == 'status' and dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                        </a>
                    </th>
                    <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="m" items="${movies}">
                    <tr>
                        <td>
                            <img class="svc-admin-poster-thumb"
                                 src="${empty m.posterUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : m.posterUrl}"
                                 alt="<c:out value='${m.title}'/>">
                        </td>
                        <td>
                            <strong class="svc-movie-title"
                                    data-title-vi="<c:out value='${m.title}'/>"
                                    data-title-en="<c:out value='${m.enTitle}'/>"><c:out value="${m.title}"/></strong>
                        </td>
                        <td>
                            <span class="svc-movie-title"
                                  data-title-vi="<c:out value='${m.genre}'/>"
                                  data-title-en="<c:out value='${m.enGenre}'/>"><c:out value="${m.genre}"/></span>
                        </td>
                        <td class="svc-col-center">${m.duration} <span data-i18n="admin.minutesUnit">phút</span></td>
                        <td class="svc-col-center"><fmt:formatDate value="${m.releaseDate}" pattern="dd/MM/yyyy"/></td>
                        <td class="svc-col-center"><span class="svc-badge-type">${m.ageRating}</span></td>
                        <td class="svc-col-center">
                            <c:choose>
                                <c:when test="${m.status == 'NOW_SHOWING'}">
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.movieStatusNow">Đang chiếu</span>
                                </c:when>
                                <c:when test="${m.status == 'COMING_SOON'}">
                                    <span class="svc-tx-status svc-tx-status--pending" data-i18n="admin.movieStatusSoon">Sắp chiếu</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.movieStatusEnded">Đã kết thúc</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="svc-col-center">
                            <div class="svc-action-group">
                                <a href="${pageContext.request.contextPath}/admin/movie-form?id=${m.movieId}"
                                   class="svc-icon-btn svc-icon-btn--edit" title="Edit">
                                    <i class="ti ti-pencil"></i>
                                </a>
                                <form method="post" action="${pageContext.request.contextPath}/admin/movies"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="delete"
                                      data-target-name="<c:out value='${m.title}'/>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="movieId" value="${m.movieId}">
                                    <input type="hidden" name="status" value="${statusFilter}">
                                    <input type="hidden" name="sort" value="${sort}">
                                    <input type="hidden" name="dir" value="${dir}">
                                    <input type="hidden" name="showAll" value="${showAll ? '1' : '0'}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete"
                                            ${m.showtimeCount > 0 ? 'disabled' : ''}>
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
        <c:forEach var="m" items="${movies}">
            <article class="svc-admin-mcard">
                <div class="svc-admin-mcard-head">
                    <div style="display: flex; align-items: center; gap: 10px; min-width: 0;">
                        <img class="svc-admin-poster-thumb"
                             src="${empty m.posterUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : m.posterUrl}"
                             alt="<c:out value='${m.title}'/>">
                        <strong class="svc-movie-title"
                                data-title-vi="<c:out value='${m.title}'/>"
                                data-title-en="<c:out value='${m.enTitle}'/>"><c:out value="${m.title}"/></strong>
                    </div>
                    <span class="svc-badge-type">${m.ageRating}</span>
                </div>
                <div class="svc-admin-mcard-row">
                    <span data-i18n="admin.colGenre">Thể loại</span>
                    <span class="svc-movie-title"
                          data-title-vi="<c:out value='${m.genre}'/>"
                          data-title-en="<c:out value='${m.enGenre}'/>"><c:out value="${m.genre}"/></span>
                </div>
                <div class="svc-admin-mcard-row">
                    <span data-i18n="admin.colDuration">Thời lượng</span>
                    <span>${m.duration} <span data-i18n="admin.minutesUnit">phút</span> · <fmt:formatDate value="${m.releaseDate}" pattern="dd/MM/yyyy"/></span>
                </div>
                <div class="svc-admin-mcard-foot">
                    <c:choose>
                        <c:when test="${m.status == 'NOW_SHOWING'}">
                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.movieStatusNow">Đang chiếu</span>
                        </c:when>
                        <c:when test="${m.status == 'COMING_SOON'}">
                            <span class="svc-tx-status svc-tx-status--pending" data-i18n="admin.movieStatusSoon">Sắp chiếu</span>
                        </c:when>
                        <c:otherwise>
                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.movieStatusEnded">Đã kết thúc</span>
                        </c:otherwise>
                    </c:choose>
                    <div class="svc-action-group">
                        <a href="${pageContext.request.contextPath}/admin/movie-form?id=${m.movieId}"
                           class="svc-icon-btn svc-icon-btn--edit"><i class="ti ti-pencil"></i></a>
                        <form method="post" action="${pageContext.request.contextPath}/admin/movies"
                              class="svc-admin-confirm-form" data-confirm-type="delete"
                              data-target-name="<c:out value='${m.title}'/>">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="movieId" value="${m.movieId}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete" ${m.showtimeCount > 0 ? 'disabled' : ''}>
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
                    <strong>${totalMovies}</strong>
                </div>
            </c:when>
            <c:otherwise>
                <div>
                    <span data-i18n="admin.pageLabel">Trang</span>
                    <strong>${page} / ${totalPages}</strong>
                    (<span data-i18n="admin.totalOrdersLabel">Tổng</span> ${totalMovies})
                </div>
                <c:if test="${totalPages > 1}">
                    <nav class="svc-pagination" aria-label="Movies pagination">
                        <a href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&page=${page > 1 ? page - 1 : 1}&sort=${sort}&dir=${dir}"
                           class="svc-page-edge ${page <= 1 ? 'disabled' : ''}">&lsaquo;</a>
                        <c:if test="${startPage > 1}"><span class="svc-page-ellipsis">...</span></c:if>
                        <c:forEach var="p" begin="${startPage}" end="${endPage}">
                            <a href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&page=${p}&sort=${sort}&dir=${dir}"
                               class="svc-page-num ${p == page ? 'active' : ''}">${p}</a>
                        </c:forEach>
                        <c:if test="${endPage < totalPages}"><span class="svc-page-ellipsis">...</span></c:if>
                        <a href="${pageContext.request.contextPath}/admin/movies?status=${statusFilter}&page=${page < totalPages ? page + 1 : totalPages}&sort=${sort}&dir=${dir}"
                           class="svc-page-edge ${page >= totalPages ? 'disabled' : ''}">&rsaquo;</a>
                    </nav>
                </c:if>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
