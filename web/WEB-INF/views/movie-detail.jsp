<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-detail-page">
    <!-- TOP BACKDROP HERO -->
    <section class="svc-detail-hero">
        <div class="svc-detail-backdrop" style="background-image: url('${movie.backdropUrl}');"></div>
        <div class="svc-detail-scrim"></div>

        <div class="svc-container svc-detail-grid">
            <!-- LEFT COLUMN: POSTER + HOVER MAGNIFIER ZOOM + DESCRIPTION -->
            <aside class="svc-detail-left">
                <div class="svc-poster-zoom-stage" id="svcPosterZoomStage">
                    <img id="svcDetailPosterImg"
                         src="<c:out value='${movie.posterUrl}'/>"
                         alt="<c:out value='${movie.title}'/>">
                    <div class="svc-zoom-lens" id="svcZoomLens"></div>
                    <div class="svc-zoom-result" id="svcZoomResult"
                         style="background-image: url('<c:out value='${movie.posterUrl}'/>');"></div>
                    <span class="svc-zoom-hint">
                        <i class="ti ti-zoom-in"></i>
                        <span data-i18n="detail.hoverZoom">Rê chuột để phóng to</span>
                    </span>
                </div>

                <div class="svc-detail-synopsis">
                    <h2 class="svc-synopsis-heading" data-i18n="detail.synopsisTitle">Nội dung phim</h2>
                    <p class="svc-movie-desc"
                       data-desc-vi="<c:out value='${movie.description}'/>"
                       data-desc-en="<c:out value='${movie.enDescription}'/>">
                        <c:out value="${movie.description}"/>
                    </p>
                </div>
            </aside>

            <!-- RIGHT COLUMN: TITLE, METADATA & ACTION BUTTONS -->
            <div class="svc-detail-right">
                <h1 class="svc-detail-title svc-movie-title"
                    data-title-vi="<c:out value='${movie.title}'/>"
                    data-title-en="<c:out value='${movie.enTitle}'/>">
                    <c:out value="${movie.title}"/>
                </h1>
                <p class="svc-detail-subtitle"><c:out value="${movie.englishTitle}"/></p>

                <div class="svc-hero-badges" style="margin-bottom: 22px;">
                    <span class="svc-badge svc-badge-gold"><c:out value="${movie.ageRating}"/></span>
                    <span class="svc-badge"><c:out value="${movie.formats}"/></span>
                    <span class="svc-badge">
                        <c:choose>
                            <c:when test="${movie.status == 'NOW_SHOWING'}">
                                <span data-i18n="nav.nowShowing">Phim Đang Chiếu</span>
                            </c:when>
                            <c:otherwise>
                                <span data-i18n="nav.comingSoon">Phim Sắp Chiếu</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>

                <div class="svc-meta-table">
                    <div class="svc-meta-row">
                        <span class="svc-meta-label" data-i18n="detail.director">Đạo diễn:</span>
                        <span class="svc-meta-value"><c:out value="${movie.director}"/></span>
                    </div>
                    <div class="svc-meta-row">
                        <span class="svc-meta-label" data-i18n="detail.genre">Thể loại:</span>
                        <span class="svc-meta-value svc-movie-genre"
                              data-genre-vi="<c:out value='${movie.genre}'/>"
                              data-genre-en="<c:out value='${movie.enGenre}'/>">
                            <c:out value="${movie.genre}"/>
                        </span>
                    </div>
                    <div class="svc-meta-row">
                        <span class="svc-meta-label" data-i18n="detail.releaseDate">Khởi chiếu:</span>
                        <span class="svc-meta-value"><fmt:formatDate value="${movie.releaseDate}" pattern="dd/MM/yyyy"/></span>
                    </div>
                    <div class="svc-meta-row">
                        <span class="svc-meta-label" data-i18n="detail.duration">Thời lượng:</span>
                        <span class="svc-meta-value"><c:out value="${movie.duration}"/> <span data-i18n="home.minutes">phút</span></span>
                    </div>
                    <div class="svc-meta-row">
                        <span class="svc-meta-label" data-i18n="detail.language">Ngôn ngữ:</span>
                        <span class="svc-meta-value"><c:out value="${movie.language}"/></span>
                    </div>
                    <div class="svc-meta-row">
                        <span class="svc-meta-label" data-i18n="detail.country">Quốc gia:</span>
                        <span class="svc-meta-value"><c:out value="${movie.country}"/></span>
                    </div>
                </div>

                <div class="svc-detail-actions">
                    <button type="button" class="svc-btn-primary" id="svcWatchTrailerBtn">
                        <i class="ti ti-player-play-filled"></i>
                        <span data-i18n="detail.watchTrailer">Xem Trailer</span>
                    </button>
                    <c:if test="${movie.status == 'NOW_SHOWING'}">
                        <a href="${pageContext.request.contextPath}/booking/showtimes?movieId=${movie.movieId}" class="svc-btn-ghost">
                            <i class="ti ti-ticket"></i>
                            <span data-i18n="nav.buyTicket">Mua Vé Ngay</span>
                        </a>
                    </c:if>
                </div>

                <!-- NAVIGATION TABS: TRAILER | GALLERY | DIỄN VIÊN -->
                <div class="svc-detail-tabs" id="svcDetailTabs">
                    <div class="svc-tab-bar" role="tablist">
                        <button type="button" class="svc-tab-btn active" data-tab="trailer" role="tab">
                            <i class="ti ti-brand-youtube"></i>
                            <span data-i18n="detail.tabTrailer">Trailer</span>
                        </button>
                        <button type="button" class="svc-tab-btn" data-tab="gallery" role="tab">
                            <i class="ti ti-photo"></i>
                            <span data-i18n="detail.tabGallery">Gallery</span>
                        </button>
                        <button type="button" class="svc-tab-btn" data-tab="cast" role="tab">
                            <i class="ti ti-users"></i>
                            <span data-i18n="detail.tabCast">Diễn viên</span>
                        </button>
                    </div>

                    <!-- TAB 1: TRAILER -->
                    <div class="svc-tab-panel active" data-panel="trailer">
                        <div class="svc-trailer-box">
                            <iframe id="svcTrailerIframe"
                                    src="<c:out value='${movie.trailerEmbedUrl}'/>"
                                    title="<c:out value='${movie.title}'/> Trailer"
                                    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                                    allowfullscreen></iframe>
                        </div>
                    </div>

                    <!-- TAB 2: GALLERY (Click to enlarge & zoom) -->
                    <div class="svc-tab-panel" data-panel="gallery">
                        <div class="svc-gallery-grid">
                            <c:forEach var="g" items="${galleryList}" varStatus="loop">
                                <button type="button" class="svc-gallery-item"
                                        data-gallery-idx="${loop.index}"
                                        data-img="<c:out value='${g.imageUrl}'/>"
                                        data-caption="<c:out value='${g.caption}'/>">
                                    <img src="<c:out value='${g.imageUrl}'/>" alt="<c:out value='${g.caption}'/>" loading="lazy">
                                    <span class="svc-gallery-zoom-badge"><i class="ti ti-arrows-maximize"></i></span>
                                    <span class="svc-gallery-caption"><c:out value="${g.caption}"/></span>
                                </button>
                            </c:forEach>
                        </div>
                    </div>

                    <!-- TAB 3: DIỄN VIÊN (Image 4 Circular Portraits) -->
                    <div class="svc-tab-panel" data-panel="cast">
                        <div class="svc-cast-grid">
                            <c:forEach var="actor" items="${castList}">
                                <div class="svc-cast-card">
                                    <div class="svc-cast-avatar">
                                        <img src="<c:out value='${actor.avatarUrl}'/>" alt="<c:out value='${actor.actorName}'/>" loading="lazy">
                                    </div>
                                    <h3 class="svc-cast-name"><c:out value="${actor.actorName}"/></h3>
                                    <p class="svc-cast-role"><c:out value="${actor.roleName}"/></p>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<!-- GALLERY LIGHTBOX MODAL (Click to enlarge & 2x zoom) -->
<div class="svc-lightbox" id="svcGalleryLightbox" aria-hidden="true">
    <div class="svc-lightbox-toolbar">
        <span id="svcLightboxCaption" class="svc-lightbox-caption"></span>
        <div class="svc-lightbox-controls">
            <button type="button" class="svc-modal-close" id="svcLightboxZoomBtn" title="Zoom 1x / 2x">
                <i class="ti ti-zoom-in"></i>
            </button>
            <button type="button" class="svc-modal-close" id="svcLightboxCloseBtn" aria-label="Close">
                <i class="ti ti-x"></i>
            </button>
        </div>
    </div>

    <button type="button" class="svc-hero-arrow svc-hero-prev" id="svcLightboxPrev" aria-label="Previous image">
        <i class="ti ti-chevron-left"></i>
    </button>
    <div class="svc-lightbox-stage" id="svcLightboxStage">
        <img id="svcLightboxImg" src="" alt="">
    </div>
    <button type="button" class="svc-hero-arrow svc-hero-next" id="svcLightboxNext" aria-label="Next image">
        <i class="ti ti-chevron-right"></i>
    </button>
</div>

<script src="${pageContext.request.contextPath}/assets/js/movie-detail.js"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
