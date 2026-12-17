<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main>
    <!-- HERO CAROUSEL (Framed White Border + Progress Bar + Vertical Poster Dock) -->
    <div class="svc-hero-shell" id="svcHeroShell">
        <section class="svc-hero" id="svcHeroCarousel">
            <c:forEach var="movie" items="${heroMovies}" varStatus="loop">
                <c:set var="heroBg" value="${not empty movie.backdropUrl ? movie.backdropUrl : movie.posterUrl}"/>
                <div class="svc-hero-slide ${loop.first ? 'active' : ''}">
                    <div class="svc-hero-bg" style="background-image: url('${heroBg}');"></div>
                    <div class="svc-hero-scrim"></div>
                    <div class="svc-container svc-hero-content">
                    <div class="svc-hero-eyebrow" data-i18n="home.heroEyebrow">STARLIGHT VIEW CINEMA</div>
                    <h1 class="svc-hero-title svc-movie-title"
                        data-title-vi="<c:out value='${movie.title}'/>"
                        data-title-en="<c:out value='${movie.enTitle}'/>">
                        <c:out value="${movie.title}"/>
                    </h1>
                    <div class="svc-hero-sub"><c:out value="${movie.englishTitle}"/></div>
                    <div class="svc-hero-badges">
                        <span class="svc-badge svc-badge-gold"><c:out value="${movie.ageRating}"/></span>
                        <span class="svc-badge"><c:out value="${movie.formats}"/></span>
                        <span class="svc-badge">
                            <c:out value="${movie.duration}"/> <span data-i18n="home.minutes">phút</span>
                        </span>
                        <span class="svc-badge svc-movie-genre"
                              data-genre-vi="<c:out value='${movie.genre}'/>"
                              data-genre-en="<c:out value='${movie.enGenre}'/>">
                            <c:out value="${movie.genre}"/>
                        </span>
                        <span class="svc-badge svc-badge-rating">
                            <span class="svc-star-icon" aria-hidden="true">&#9733;</span>
                            <span>${movie.formattedAvgRating}/5 (${movie.reviewCount})</span>
                        </span>
                    </div>
                    <p class="svc-hero-desc svc-movie-desc"
                       data-desc-vi="<c:out value='${movie.description}'/>"
                       data-desc-en="<c:out value='${movie.enDescription}'/>">
                        <c:out value="${movie.description}"/>
                    </p>
                    <div class="svc-hero-ctas">
                        <a href="${pageContext.request.contextPath}/booking/showtimes?movieId=${movie.movieId}"
                           class="svc-btn-primary" data-age-rating="${movie.ageRating}">
                            <i class="ti ti-ticket"></i>
                            <span data-i18n="home.bookNow">Mua Vé Ngay</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/movie-detail?id=${movie.movieId}" class="svc-btn-ghost">
                            <i class="ti ti-info-circle"></i>
                            <span data-i18n="home.watchTrailer">Xem Chi Tiết</span>
                        </a>
                        <c:set var="heroInWl" value="${not empty watchlistIds and watchlistIds.contains(movie.movieId)}"/>
                        <button type="button" class="svc-watchlist-btn svc-watchlist-btn--hero ${heroInWl ? 'is-saved' : ''}"
                                data-movie-id="${movie.movieId}" aria-pressed="${heroInWl}"
                                aria-label="Quan tâm / Nhắc lịch" title="Quan tâm / Nhắc lịch">
                            <span class="svc-heart-icon" aria-hidden="true">${heroInWl ? '&#9829;' : '&#9825;'}</span>
                        </button>
                    </div>
                </div>
            </div>
        </c:forEach>

        <button type="button" class="svc-hero-arrow svc-hero-prev" id="svcHeroPrev" aria-label="Previous slide">
            <i class="ti ti-chevron-left"></i>
        </button>
        <button type="button" class="svc-hero-arrow svc-hero-next" id="svcHeroNext" aria-label="Next slide">
            <i class="ti ti-chevron-right"></i>
        </button>

        <div class="svc-hero-progress" aria-hidden="true">
            <div class="svc-hero-progress-bar" id="svcHeroProgressBar"></div>
        </div>
    </section>

    <c:if test="${not empty heroMovies}">
        <div class="svc-hero-thumb-dock" id="svcHeroThumbDock">
            <div class="svc-hero-thumbs" id="svcHeroThumbs">
                <c:forEach var="movie" items="${heroMovies}" varStatus="loop">
                    <button type="button"
                            class="svc-hero-thumb ${loop.first ? 'active' : ''}"
                            data-slide-index="${loop.index}"
                            aria-label="<c:out value='${movie.title}'/>">
                        <img src="<c:out value='${not empty movie.posterUrl ? movie.posterUrl : movie.backdropUrl}'/>"
                             alt="<c:out value='${movie.title}'/>"
                             loading="lazy"
                             draggable="false">
                    </button>
                </c:forEach>
            </div>
        </div>
    </c:if>
    </div>

    <!-- MOBILE COVERFLOW POSTER HERO (<= 768px) -->
    <section class="svc-mobile-hero" id="svcMobileHero" aria-label="Featured Movies">
        <div class="svc-mhero-pills">
            <span class="svc-mhero-pill active">
                <span class="svc-lang-vi">Đề xuất</span>
                <span class="svc-lang-en">Featured</span>
            </span>
            <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING" class="svc-mhero-pill" data-i18n="nav.nowShowing">Phim Đang Chiếu</a>
            <a href="${pageContext.request.contextPath}/movies?status=COMING_SOON" class="svc-mhero-pill" data-i18n="nav.comingSoon">Phim Sắp Chiếu</a>
        </div>

        <div class="svc-mhero-stage" id="svcMobileHeroStage">
            <c:forEach var="movie" items="${heroMovies}" varStatus="loop">
                <div class="svc-mhero-poster-card ${loop.first ? 'is-active' : ''}"
                     data-index="${loop.index}"
                     data-detail-url="${pageContext.request.contextPath}/movie-detail?id=${movie.movieId}">
                    <img src="<c:out value='${movie.posterUrl}'/>"
                         alt="<c:out value='${movie.title}'/>"
                         draggable="false">
                </div>
            </c:forEach>
        </div>

        <div class="svc-mhero-info-list">
            <c:forEach var="movie" items="${heroMovies}" varStatus="loop">
                <div class="svc-mhero-info-slide ${loop.first ? 'active' : ''}">
                    <h2 class="svc-mhero-title svc-movie-title"
                        data-title-vi="<c:out value='${movie.title}'/>"
                        data-title-en="<c:out value='${movie.enTitle}'/>">
                        <c:out value="${movie.title}"/>
                    </h2>
                    <div class="svc-mhero-sub"><c:out value="${movie.englishTitle}"/></div>

                    <div class="svc-mhero-ctas">
                        <a href="${pageContext.request.contextPath}/booking/showtimes?movieId=${movie.movieId}"
                           class="svc-mhero-btn svc-mhero-btn-primary" data-age-rating="${movie.ageRating}">
                            <i class="ti ti-ticket"></i>
                            <span data-i18n="home.bookNow">Mua Vé Ngay</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/movie-detail?id=${movie.movieId}" class="svc-mhero-btn svc-mhero-btn-light">
                            <i class="ti ti-info-circle"></i>
                            <span data-i18n="home.watchTrailer">Xem Chi Tiết</span>
                        </a>
                        <c:set var="mHeroInWl" value="${not empty watchlistIds and watchlistIds.contains(movie.movieId)}"/>
                        <button type="button" class="svc-watchlist-btn svc-watchlist-btn--hero ${mHeroInWl ? 'is-saved' : ''}"
                                data-movie-id="${movie.movieId}" aria-pressed="${mHeroInWl}"
                                aria-label="Quan tâm / Nhắc lịch" title="Quan tâm / Nhắc lịch">
                            <span class="svc-heart-icon" aria-hidden="true">${mHeroInWl ? '&#9829;' : '&#9825;'}</span>
                        </button>
                    </div>

                    <div class="svc-mhero-badges">
                        <span class="svc-badge svc-badge-gold"><c:out value="${movie.ageRating}"/></span>
                        <span class="svc-badge"><c:out value="${movie.formats}"/></span>
                        <span class="svc-badge"><c:out value="${movie.duration}"/> <span data-i18n="home.minutes">phút</span></span>
                        <span class="svc-badge svc-movie-genre"
                              data-genre-vi="<c:out value='${movie.genre}'/>"
                              data-genre-en="<c:out value='${movie.enGenre}'/>">
                            <c:out value="${movie.genre}"/>
                        </span>
                        <span class="svc-badge svc-badge-rating">
                            <span class="svc-star-icon" aria-hidden="true">&#9733;</span>
                            <span>${movie.formattedAvgRating}/5 (${movie.reviewCount})</span>
                        </span>
                    </div>

                    <p class="svc-mhero-desc svc-movie-desc"
                       data-desc-vi="<c:out value='${movie.description}'/>"
                       data-desc-en="<c:out value='${movie.enDescription}'/>">
                        <c:out value="${movie.description}"/>
                    </p>
                </div>
            </c:forEach>
        </div>

        <div class="svc-mhero-dots">
            <c:forEach var="movie" items="${heroMovies}" varStatus="loop">
                <button type="button" class="svc-mhero-dot ${loop.first ? 'active' : ''}" data-index="${loop.index}" aria-label="Slide ${loop.index + 1}"></button>
            </c:forEach>
        </div>
    </section>

    <!-- NOW SHOWING (Image 3 Marquee Header) -->
    <section class="svc-section">
        <div class="svc-container">
            <div class="svc-marquee-heading">
                <span class="svc-marquee-lines"></span>
                <h2 class="svc-marquee-title" data-i18n="home.nowShowingTitle">PHIM ĐANG CHIẾU</h2>
                <span class="svc-marquee-lines"></span>
            </div>

            <div class="svc-movie-grid svc-home-movie-grid">
                <c:forEach var="m" items="${nowShowingMovies}">
                    <article class="svc-movie-card">
                        <div class="svc-poster-wrap">
                            <img src="<c:out value='${m.posterUrl}'/>" alt="<c:out value='${m.title}'/>" loading="lazy">
                            <span class="svc-age-pill"><c:out value="${m.ageRating}"/></span>
                            <c:set var="nowInWl" value="${not empty watchlistIds and watchlistIds.contains(m.movieId)}"/>
                            <button type="button" class="svc-watchlist-btn ${nowInWl ? 'is-saved' : ''}"
                                    data-movie-id="${m.movieId}" aria-pressed="${nowInWl}" title="Quan tâm / Nhắc lịch">
                                <span class="svc-heart-icon" aria-hidden="true">${nowInWl ? '&#9829;' : '&#9825;'}</span>
                            </button>
                            <span class="svc-card-rating-badge"><span class="svc-star-icon" aria-hidden="true">&#9733;</span> ${m.formattedAvgRating}/5 (${m.reviewCount})</span>
                            <span class="svc-format-pill"><c:out value="${m.formats}"/></span>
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
                                <span><fmt:formatDate value="${m.releaseDate}" pattern="dd/MM/yyyy"/></span>
                            </div>
                            <div class="svc-card-actions svc-card-actions--two">
                                <a href="${pageContext.request.contextPath}/booking/showtimes?movieId=${m.movieId}"
                                   class="svc-card-box-btn svc-card-box-btn--primary" data-age-rating="${m.ageRating}" data-i18n="home.buyTicketShort">Mua Vé</a>
                                <a href="${pageContext.request.contextPath}/movie-detail?id=${m.movieId}" class="svc-card-box-btn" data-i18n="home.viewDetail">Xem Chi Tiết</a>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>

            <div class="svc-home-view-all-wrap">
                <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING" class="svc-home-view-all-btn">
                    <span data-i18n="home.viewAllNowShowing">Xem tất cả phim đang chiếu</span>
                    <i class="ti ti-arrow-right"></i>
                </a>
            </div>
        </div>
    </section>

    <!-- COMING SOON -->
    <section class="svc-section" style="padding-top: 12px;">
        <div class="svc-container">
            <div class="svc-marquee-heading">
                <span class="svc-marquee-lines"></span>
                <h2 class="svc-marquee-title" data-i18n="home.comingSoonTitle">PHIM SẮP CHIẾU</h2>
                <span class="svc-marquee-lines"></span>
            </div>

            <div class="svc-movie-grid svc-home-movie-grid">
                <c:forEach var="m" items="${comingSoonMovies}">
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
                            <span class="svc-format-pill" data-i18n="home.comingSoonBadge">Sắp Chiếu</span>
                            <div class="svc-countdown-band" data-release-date="<c:out value='${m.releaseDate}'/>">
                                <div class="svc-countdown-digits">00 : 00 : 00 : 00</div>
                                <div class="svc-countdown-units" data-i18n="home.countdownUnits">Ngày : Giờ : Phút : Giây</div>
                            </div>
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
                                <span data-i18n="home.releaseLabel">Khởi chiếu:</span>
                                <strong style="color: var(--svc-gold);"><fmt:formatDate value="${m.releaseDate}" pattern="dd/MM/yyyy"/></strong>
                            </div>
                            <div class="svc-card-actions">
                                <a href="${pageContext.request.contextPath}/movie-detail?id=${m.movieId}" class="svc-card-box-btn" data-i18n="home.viewDetail">Xem Chi Tiết</a>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>

            <div class="svc-home-view-all-wrap">
                <a href="${pageContext.request.contextPath}/movies?status=COMING_SOON" class="svc-home-view-all-btn">
                    <span data-i18n="home.viewAllComingSoon">Xem tất cả phim sắp chiếu</span>
                    <i class="ti ti-arrow-right"></i>
                </a>
            </div>
        </div>
    </section>

</main>

<script src="${pageContext.request.contextPath}/assets/js/home.js?v=4"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
