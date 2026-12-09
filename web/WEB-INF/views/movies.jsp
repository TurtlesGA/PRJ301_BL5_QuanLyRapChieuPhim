<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-section">
    <div class="svc-container">
        <div class="svc-marquee-heading">
            <span class="svc-marquee-lines"></span>
            <h1 class="svc-marquee-title" data-i18n="movies.pageTitle">DANH SÁCH PHIM SVC</h1>
            <span class="svc-marquee-lines"></span>
        </div>

        <div class="svc-movies-toolbar">
            <form class="svc-movies-toolbar-left" id="svcMoviesFilterForm" action="${pageContext.request.contextPath}/movies" method="get">
                <input type="hidden" name="status" value="<c:out value='${selectedStatus}'/>">
                <input type="hidden" name="genre" id="svcGenreInput" value="<c:out value='${selectedGenre}'/>">
                <input type="hidden" name="ageRating" id="svcAgeRatingInput" value="<c:out value='${selectedAgeRating}'/>">
                <input type="hidden" name="lang" value="">

                <div class="svc-movies-search">
                    <input type="text" name="q" maxlength="100" value="<c:out value='${searchQuery}'/>"
                           placeholder="Tìm kiếm nội dung tên phim"
                           data-i18n-placeholder="movies.titleSearchPlaceholder">
                    <button type="submit" aria-label="Search">
                        <i class="ti ti-search"></i>
                    </button>
                </div>

                <div class="svc-genre-dropdown" id="svcGenreDropdown">
                    <button type="button" class="svc-genre-trigger ${not empty selectedGenre ? 'active' : ''}"
                            id="svcGenreTrigger" aria-expanded="false" aria-haspopup="listbox">
                        <i class="ti ti-category"></i>
                        <c:choose>
                            <c:when test="${not empty selectedGenre}">
                                <span data-i18n="movies.genres.${selectedGenre}"><c:out value="${selectedGenre}"/></span>
                            </c:when>
                            <c:otherwise>
                                <span data-i18n="movies.genreLabel">Thể loại</span>
                            </c:otherwise>
                        </c:choose>
                        <i class="ti ti-chevron-down svc-genre-chevron"></i>
                    </button>

                    <div class="svc-genre-menu" role="listbox">
                        <button type="button" class="svc-genre-option svc-genre-option--all ${empty selectedGenre ? 'selected' : ''}" data-genre="">
                            <span data-i18n="movies.genreAll">Tất cả thể loại</span>
                        </button>
                        <div class="svc-genre-grid">
                            <button type="button" class="svc-genre-option ${selectedGenre == 'action' ? 'selected' : ''}" data-genre="action" data-i18n="movies.genres.action">Hành Động</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'comedy' ? 'selected' : ''}" data-genre="comedy" data-i18n="movies.genres.comedy">Hài Hước</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'romance' ? 'selected' : ''}" data-genre="romance" data-i18n="movies.genres.romance">Tình Cảm</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'drama' ? 'selected' : ''}" data-genre="drama" data-i18n="movies.genres.drama">Tâm Lý</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'horror' ? 'selected' : ''}" data-genre="horror" data-i18n="movies.genres.horror">Kinh Dị</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'thriller' ? 'selected' : ''}" data-genre="thriller" data-i18n="movies.genres.thriller">Giật Gân</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'science-fiction' ? 'selected' : ''}" data-genre="science-fiction" data-i18n="movies.genres.science-fiction">Khoa Học Viễn Tưởng</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'fantasy' ? 'selected' : ''}" data-genre="fantasy" data-i18n="movies.genres.fantasy">Giả Tưởng</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'animation' ? 'selected' : ''}" data-genre="animation" data-i18n="movies.genres.animation">Hoạt Hình</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'documentary' ? 'selected' : ''}" data-genre="documentary" data-i18n="movies.genres.documentary">Tài Liệu</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'musical' ? 'selected' : ''}" data-genre="musical" data-i18n="movies.genres.musical">Âm Nhạc</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'mystery' ? 'selected' : ''}" data-genre="mystery" data-i18n="movies.genres.mystery">Bí Ẩn</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'adventure' ? 'selected' : ''}" data-genre="adventure" data-i18n="movies.genres.adventure">Phiêu Lưu</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'crime' ? 'selected' : ''}" data-genre="crime" data-i18n="movies.genres.crime">Tội Phạm</button>
                            <button type="button" class="svc-genre-option ${selectedGenre == 'historical' ? 'selected' : ''}" data-genre="historical" data-i18n="movies.genres.historical">Lịch Sử</button>
                        </div>
                    </div>
                </div>

                <div class="svc-genre-dropdown" id="svcAgeRatingDropdown">
                    <button type="button" class="svc-genre-trigger ${not empty selectedAgeRating ? 'active' : ''}"
                            id="svcAgeRatingTrigger" aria-expanded="false" aria-haspopup="listbox">
                        <i class="ti ti-shield-check"></i>
                        <c:choose>
                            <c:when test="${not empty selectedAgeRating}">
                                <span><c:out value="${selectedAgeRating}"/></span>
                            </c:when>
                            <c:otherwise>
                                <span data-i18n="movies.ageRatingLabel">Phân loại</span>
                            </c:otherwise>
                        </c:choose>
                        <i class="ti ti-chevron-down svc-genre-chevron"></i>
                    </button>

                    <div class="svc-genre-menu svc-age-menu" role="listbox">
                        <button type="button" class="svc-genre-option svc-age-option svc-genre-option--all ${empty selectedAgeRating ? 'selected' : ''}" data-age-rating="">
                            <span data-i18n="movies.ageRatingAll">Tất cả phân loại</span>
                        </button>
                        <div class="svc-age-grid">
                            <button type="button" class="svc-genre-option svc-age-option ${selectedAgeRating == 'P' ? 'selected' : ''}" data-age-rating="P">P</button>
                            <button type="button" class="svc-genre-option svc-age-option ${selectedAgeRating == 'K' ? 'selected' : ''}" data-age-rating="K">K</button>
                            <button type="button" class="svc-genre-option svc-age-option ${selectedAgeRating == 'T13' ? 'selected' : ''}" data-age-rating="T13">T13</button>
                            <button type="button" class="svc-genre-option svc-age-option ${selectedAgeRating == 'T16' ? 'selected' : ''}" data-age-rating="T16">T16</button>
                            <button type="button" class="svc-genre-option svc-age-option ${selectedAgeRating == 'T18' ? 'selected' : ''}" data-age-rating="T18">T18</button>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty searchQuery or not empty selectedGenre or not empty selectedAgeRating}">
                    <a href="${pageContext.request.contextPath}/movies?status=${selectedStatus}" class="svc-clear-filter" data-i18n="movies.clearFilter">Xóa bộ lọc</a>
                </c:if>
            </form>

            <div class="svc-movies-status-tabs">
                <c:url var="urlAll" value="/movies">
                    <c:param name="status" value="ALL"/>
                    <c:if test="${not empty searchQuery}"><c:param name="q" value="${searchQuery}"/></c:if>
                    <c:if test="${not empty selectedGenre}"><c:param name="genre" value="${selectedGenre}"/></c:if>
                    <c:if test="${not empty selectedAgeRating}"><c:param name="ageRating" value="${selectedAgeRating}"/></c:if>
                </c:url>
                <c:url var="urlNow" value="/movies">
                    <c:param name="status" value="NOW_SHOWING"/>
                    <c:if test="${not empty searchQuery}"><c:param name="q" value="${searchQuery}"/></c:if>
                    <c:if test="${not empty selectedGenre}"><c:param name="genre" value="${selectedGenre}"/></c:if>
                    <c:if test="${not empty selectedAgeRating}"><c:param name="ageRating" value="${selectedAgeRating}"/></c:if>
                </c:url>
                <c:url var="urlSoon" value="/movies">
                    <c:param name="status" value="COMING_SOON"/>
                    <c:if test="${not empty searchQuery}"><c:param name="q" value="${searchQuery}"/></c:if>
                    <c:if test="${not empty selectedGenre}"><c:param name="genre" value="${selectedGenre}"/></c:if>
                    <c:if test="${not empty selectedAgeRating}"><c:param name="ageRating" value="${selectedAgeRating}"/></c:if>
                </c:url>

                <a href="${urlAll}"
                   class="svc-city-btn ${selectedStatus == 'ALL' ? 'active' : ''}"
                   data-i18n="movies.filterAll">Tất Cả</a>
                <a href="${urlNow}"
                   class="svc-city-btn ${selectedStatus == 'NOW_SHOWING' ? 'active' : ''}"
                   data-i18n="movies.filterNow">Phim Đang Chiếu</a>
                <a href="${urlSoon}"
                   class="svc-city-btn ${selectedStatus == 'COMING_SOON' ? 'active' : ''}"
                   data-i18n="movies.filterSoon">Phim Sắp Chiếu</a>
            </div>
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
                <div class="svc-movie-grid svc-list-movie-grid" id="svcMoviesListGrid">
                    <c:forEach var="m" items="${movies}">
                        <article class="svc-movie-card">
                            <div class="svc-poster-wrap">
                                <img src="<c:out value='${m.posterUrl}'/>" alt="<c:out value='${m.title}'/>" loading="lazy">
                                <span class="svc-age-pill"><c:out value="${m.ageRating}"/></span>
                                <c:set var="inWl" value="${not empty watchlistIds and watchlistIds.contains(m.movieId)}"/>
                                <button type="button" class="svc-watchlist-btn ${inWl ? 'is-saved' : ''}"
                                        data-movie-id="${m.movieId}" aria-pressed="${inWl}" title="Quan tâm / Nhắc lịch">
                                    <span class="svc-heart-icon" aria-hidden="true">${inWl ? '&#9829;' : '&#9825;'}</span>
                                </button>
                                <span class="svc-card-rating-badge"><span class="svc-star-icon" aria-hidden="true">&#9733;</span> ${m.formattedAvgRating}/5 (${m.reviewCount})</span>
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
                                    <span style="color: var(--svc-gold);"><fmt:formatDate value="${m.releaseDate}" pattern="dd/MM/yyyy"/></span>
                                </div>
                                <c:choose>
                                    <c:when test="${m.status == 'NOW_SHOWING'}">
                                        <div class="svc-card-actions svc-card-actions--two">
                                            <a href="${pageContext.request.contextPath}/booking/showtimes?movieId=${m.movieId}"
                                               class="svc-card-box-btn svc-card-box-btn--primary" data-age-rating="${m.ageRating}" data-i18n="home.buyTicketShort">Mua Vé</a>
                                            <a href="${pageContext.request.contextPath}/movie-detail?id=${m.movieId}" class="svc-card-box-btn" data-i18n="home.viewDetail">Xem Chi Tiết</a>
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

<script src="${pageContext.request.contextPath}/assets/js/movies-filter.js?v=5"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
