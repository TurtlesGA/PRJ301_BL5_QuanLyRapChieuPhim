<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-section">
    <div class="svc-container">
        <div class="svc-marquee-heading">
            <span class="svc-marquee-lines"></span>
            <h1 class="svc-marquee-title" data-i18n="movies.pageTitle">DANH SÁCH PHIM SVC</h1>
            <span class="svc-marquee-lines"></span>
        </div>

        <div style="display: flex; justify-content: center; gap: 12px; flex-wrap: wrap; margin-bottom: 28px;">
            <a href="${pageContext.request.contextPath}/movies?status=ALL"
               class="svc-city-btn ${selectedStatus == 'ALL' ? 'active' : ''}"
               data-i18n="movies.filterAll">Tất Cả</a>
            <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING"
               class="svc-city-btn ${selectedStatus == 'NOW_SHOWING' ? 'active' : ''}"
               data-i18n="movies.filterNow">Phim Đang Chiếu</a>
            <a href="${pageContext.request.contextPath}/movies?status=COMING_SOON"
               class="svc-city-btn ${selectedStatus == 'COMING_SOON' ? 'active' : ''}"
               data-i18n="movies.filterSoon">Phim Sắp Chiếu</a>
        </div>

        <c:if test="${not empty searchQuery}">
            <p style="text-align: center; color: var(--svc-muted); margin-bottom: 24px;">
                <span data-i18n="movies.searchResultFor">Kết quả tìm kiếm cho:</span>
                <strong style="color: var(--svc-gold);">"<c:out value='${searchQuery}'/>"</strong>
            </p>
        </c:if>

        <c:choose>
            <c:when test="${empty movies}">
                <div style="text-align: center; padding: 60px 20px; background: var(--svc-surface); border-radius: var(--svc-radius); border: 1px solid var(--svc-border);">
                    <i class="ti ti-movie-off" style="font-size: 2.5rem; color: var(--svc-muted);"></i>
                    <h3 style="margin-top: 10px;" data-i18n="movies.emptyTitle">Không tìm thấy phim phù hợp</h3>
                    <p style="color: var(--svc-muted); margin-top: 6px;" data-i18n="movies.emptyDesc">Thử thay đổi từ khóa hoặc bộ lọc trạng thái khác.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="svc-movie-grid">
                    <c:forEach var="m" items="${movies}">
                        <article class="svc-movie-card">
                            <div class="svc-poster-wrap">
                                <img src="<c:out value='${m.posterUrl}'/>" alt="<c:out value='${m.title}'/>" loading="lazy">
                                <span class="svc-age-pill"><c:out value="${m.ageRating}"/></span>
                                <span class="svc-format-pill"><c:out value="${m.formats}"/></span>
                                <c:if test="${m.status == 'COMING_SOON'}">
                                    <div class="svc-countdown-band" data-release-date="<c:out value='${m.releaseDate}'/>">
                                        <div class="svc-countdown-digits">00 : 00 : 00 : 00</div>
                                        <div class="svc-countdown-units" data-i18n="home.countdownUnits">Ngày : Giờ : Phút : Giây</div>
                                    </div>
                                </c:if>
                            </div>
                            <div class="svc-movie-body">
                                <h3 class="svc-movie-title"
                                    data-title-vi="<c:out value='${m.title}'/>"
                                    data-title-en="<c:out value='${m.enTitle}'/>">
                                    <c:out value="${m.title}"/>
                                </h3>
                                <p class="svc-movie-genre"
                                   data-genre-vi="<c:out value='${m.genre}'/>"
                                   data-genre-en="<c:out value='${m.enGenre}'/>">
                                    <c:out value="${m.genre}"/>
                                </p>
                                <div class="svc-movie-meta">
                                    <span><i class="ti ti-clock"></i> <c:out value="${m.duration}"/> <span data-i18n="home.minutes">phút</span></span>
                                    <span style="color: var(--svc-gold);"><c:out value="${m.releaseDate}"/></span>
                                </div>
                                <c:choose>
                                    <c:when test="${m.status == 'NOW_SHOWING'}">
                                        <div class="svc-card-actions svc-card-actions--two">
                                            <a href="${pageContext.request.contextPath}/movie-detail?id=${m.movieId}" class="svc-card-box-btn" data-i18n="home.viewDetail">Xem Chi Tiết</a>
                                            <a href="javascript:void(0)" class="svc-card-box-btn svc-card-box-btn--primary" data-i18n="home.buyTicketShort">Mua Vé</a>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="svc-card-actions">
                                            <a href="${pageContext.request.contextPath}/movie-detail?id=${m.movieId}" class="svc-card-box-btn" data-i18n="home.viewDetail">Xem Chi Tiết</a>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
