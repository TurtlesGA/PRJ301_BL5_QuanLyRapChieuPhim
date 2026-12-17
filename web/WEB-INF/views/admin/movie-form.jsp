<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title"
        data-i18n="${empty movie.movieId ? 'admin.addMovieBtn' : 'admin.editMovieTitle'}">
        <c:out value="${empty movie.movieId ? 'Thêm Phim Mới' : 'Chỉnh Sửa Phim'}"/>
    </h1>
    <div class="svc-admin-head-actions">
        <a href="${pageContext.request.contextPath}/admin/movies" class="svc-admin-btn-ghost">
            <i class="ti ti-arrow-left"></i>
            <span data-i18n="admin.backBtn">Quay lại</span>
        </a>
    </div>
</div>

<c:if test="${not empty errorVi}">
    <div class="svc-admin-alert svc-admin-alert--err">
        <i class="ti ti-alert-circle"></i>
        <span class="svc-bilingual-msg"
              data-msg-vi="<c:out value='${errorVi}'/>"
              data-msg-en="<c:out value='${errorEn}'/>"><c:out value="${errorVi}"/></span>
    </div>
</c:if>

<div id="svcMovieClientAlert" class="svc-admin-alert svc-admin-alert--err" style="display: none;">
    <i class="ti ti-alert-circle"></i>
    <span id="svcMovieClientAlertText"></span>
</div>

<form id="svcMovieForm" method="post" action="${pageContext.request.contextPath}/admin/movie-form" novalidate>
    <input type="hidden" name="movieId" value="${movie.movieId}">

    <!-- SECTION 1: TECHNICAL & PUBLISHING INFO -->
    <section class="svc-admin-card" style="margin-bottom: 22px;">
        <h2 class="svc-admin-sec-title" style="margin-bottom: 14px;" data-i18n="admin.movieTechTitle">
            Thông Tin Kỹ Thuật &amp; Xuất Bản
        </h2>

        <div class="svc-admin-form-grid-4">
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldDurationMin">Thời lượng (phút) *</label>
                <input type="number" id="svcMovieDuration" name="duration"
                       min="1" max="1440" step="1" required
                       value="<c:out value='${movie.duration}'/>"
                       title="1 - 1440 phút (tối đa 24 giờ)">
                <small class="svc-field-hint" data-i18n="admin.durationHint">1 - 1440 phút (tối đa 24 giờ, hỗ trợ lăn chuột)</small>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldReleaseDate">Ngày khởi chiếu *</label>
                <input type="text" id="svcMovieReleaseDate" name="releaseDate"
                       class="svc-dmy-picker" inputmode="numeric" maxlength="10"
                       placeholder="dd/mm/yyyy" required
                       value="<c:out value='${movie.releaseDate}'/>">
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldEndDate">Ngày kết thúc</label>
                <input type="text" id="svcMovieEndDate" name="endDate"
                       class="svc-dmy-picker" inputmode="numeric" maxlength="10"
                       placeholder="dd/mm/yyyy"
                       value="<c:out value='${movie.endDate}'/>">
                <small class="svc-field-hint" data-i18n="admin.endDateHint">Phải sau hoặc bằng ngày khởi chiếu</small>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldAgeRating">Giới hạn tuổi</label>
                <select name="ageRating">
                    <option value="P" ${movie.ageRating == 'P' ? 'selected' : ''}>P - Mọi lứa tuổi</option>
                    <option value="K" ${movie.ageRating == 'K' ? 'selected' : ''}>K - Dưới 13 tuổi (có người lớn)</option>
                    <option value="T13" ${movie.ageRating == 'T13' ? 'selected' : ''}>T13 - Từ 13 tuổi trở lên</option>
                    <option value="T16" ${movie.ageRating == 'T16' ? 'selected' : ''}>T16 - Từ 16 tuổi trở lên</option>
                    <option value="T18" ${movie.ageRating == 'T18' ? 'selected' : ''}>T18 - Từ 18 tuổi trở lên</option>
                </select>
            </div>
        </div>

        <div class="svc-admin-form-grid-3" style="margin-top: 14px;">
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldMovieStatus">Trạng thái phim</label>
                <select name="status">
                    <option value="NOW_SHOWING" ${movie.status == 'NOW_SHOWING' ? 'selected' : ''} data-i18n="admin.movieStatusNow">Đang chiếu</option>
                    <option value="COMING_SOON" ${movie.status == 'COMING_SOON' ? 'selected' : ''} data-i18n="admin.movieStatusSoon">Sắp chiếu</option>
                    <option value="ENDED" ${movie.status == 'ENDED' ? 'selected' : ''} data-i18n="admin.movieStatusEnded">Đã kết thúc</option>
                </select>
                <label data-i18n="admin.fieldFormats" style="margin-top: 12px;">Công nghệ chiếu</label>
                <div style="display: flex; flex-wrap: wrap; gap: 8px; margin-top: 4px;">
                    <c:forEach var="fmtCode" items="${['2D', '3D', 'IMAX', '4DX']}">
                        <label style="display: inline-flex; align-items: center; gap: 6px; padding: 6px 12px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16); background: #0d1018; color: #f8fafc; font-size: 0.84rem; font-weight: 600; cursor: pointer;">
                            <input type="checkbox" name="formats" value="${fmtCode}"
                                   ${empty movie.formats ? (fmtCode == '2D' ? 'checked' : '') : (movie.formats.contains(fmtCode) ? 'checked' : '')}
                                   style="width: 15px; height: 15px; accent-color: #e11d48; margin: 0;">
                            <span>${fmtCode}</span>
                        </label>
                    </c:forEach>
                </div>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldPosterUrl">Poster URL (Link ảnh)</label>
                <input type="url" id="svcMoviePosterUrl" name="posterUrl"
                       placeholder="https://..."
                       value="<c:out value='${movie.posterUrl}'/>">
                <div class="svc-img-preview-row">
                    <img id="svcPosterPreviewImg" class="svc-img-preview-thumb svc-img-preview-thumb--poster"
                         src="${empty movie.posterUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : movie.posterUrl}"
                         alt="Poster preview">
                    <span id="svcPosterPreviewStatus" class="svc-actor-preview-status"></span>
                </div>
            </div>
            <div class="svc-admin-field">
                <label data-i18n="admin.fieldTrailerUrl">Trailer URL (YouTube link)</label>
                <input type="url" id="svcMovieTrailerUrl" name="trailerUrl"
                       placeholder="https://www.youtube.com/watch?v=..."
                       value="<c:out value='${movie.trailerUrl}'/>">
                <small id="svcTrailerError" class="svc-field-error" style="display: none;"></small>
            </div>
        </div>
    </section>

    <!-- SECTION 2: MULTILINGUAL CONTENT, GENRE SELECT & ACTOR CRUD -->
    <section class="svc-admin-card" style="margin-bottom: 22px;">
        <h2 class="svc-admin-sec-title" style="margin-bottom: 6px;" data-i18n="admin.movieMultiLangTitle">
            Nội Dung Phim Đa Ngôn Ngữ (Database)
        </h2>
        <p class="svc-field-hint" style="margin-bottom: 14px;" data-i18n="admin.movieMultiLangSub">
            Chọn các ngôn ngữ bộ phim này sẽ hỗ trợ. Dữ liệu dịch chi tiết sẽ được lưu trực tiếp vào cơ sở dữ liệu.
        </p>

        <div class="svc-lang-bar">
            <span class="svc-lang-bar-label" data-i18n="admin.enabledLangsLabel">NGÔN NGỮ KÍCH HOẠT CHO BỘ PHIM NÀY:</span>
            <div class="svc-lang-checks">
                <label class="svc-lang-check">
                    <input type="checkbox" checked disabled>
                    <span>Việt Nam (VI)</span>
                </label>
                <label class="svc-lang-check">
                    <input type="checkbox" id="svcEnableEnCheck" name="enableEn" value="1" ${movie.hasEn ? 'checked' : ''}>
                    <span>United States (EN)</span>
                </label>
            </div>
        </div>

        <div class="svc-lang-tabs">
            <button type="button" class="svc-lang-tab active" data-lang-tab="vi">Việt Nam (VI)</button>
            <button type="button" class="svc-lang-tab" data-lang-tab="en" id="svcEnTabBtn">United States (EN)</button>
        </div>

        <div class="svc-lang-panel active" data-lang-panel="vi">
            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldTitleVi">Tên phim (VI) *</label>
                    <input type="text" id="svcTitleVi" name="titleVi" required
                           placeholder="VD: Vũ Trụ Vô Tận: Điểm Kỳ Dị"
                           value="<c:out value='${movie.titleVi}'/>">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldGenreVi">Thể loại (VI) *</label>
                    <select id="svcGenreViSelect" name="genreVi" required>
                        <c:forEach var="gp" items="${genrePairs}">
                            <option value="<c:out value='${gp.vi}'/>"
                                    data-en="<c:out value='${gp.en}'/>"
                                    ${movie.genreVi == gp.vi ? 'selected' : ''}>
                                <c:out value="${gp.vi}"/>
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 14px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldDirectorVi">Đạo diễn (VI)</label>
                    <input type="text" name="directorVi" placeholder="Tên đạo diễn..."
                           data-i18n-placeholder="admin.phDirector"
                           value="<c:out value='${movie.directorVi}'/>">
                </div>
            </div>
            <div class="svc-admin-field" style="margin-top: 14px;">
                <label data-i18n="admin.fieldDescVi">Mô tả tóm tắt nội dung (VI)</label>
                <textarea name="descVi" rows="3" placeholder="Nội dung tóm tắt của bộ phim bằng Tiếng Việt..."
                          data-i18n-placeholder="admin.phDescVi"><c:out value="${movie.descVi}"/></textarea>
            </div>
        </div>

        <div class="svc-lang-panel" data-lang-panel="en">
            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldTitleEn">Movie Title (EN)</label>
                    <input type="text" id="svcTitleEn" name="titleEn"
                           placeholder="e.g. Infinite Universe: Singularity"
                           value="<c:out value='${movie.titleEn}'/>">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldGenreEn">Genre (EN)</label>
                    <select id="svcGenreEnSelect" name="genreEn">
                        <c:forEach var="gp" items="${genrePairs}">
                            <option value="<c:out value='${gp.en}'/>"
                                    data-vi="<c:out value='${gp.vi}'/>"
                                    ${movie.genreEn == gp.en ? 'selected' : ''}>
                                <c:out value="${gp.en}"/>
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 14px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldDirectorEn">Director (EN)</label>
                    <input type="text" name="directorEn" placeholder="Director name..."
                           value="<c:out value='${movie.directorEn}'/>">
                </div>
            </div>
            <div class="svc-admin-field" style="margin-top: 14px;">
                <label data-i18n="admin.fieldDescEn">Synopsis (EN)</label>
                <textarea name="descEn" rows="3" placeholder="Movie synopsis in English..."><c:out value="${movie.descEn}"/></textarea>
            </div>
        </div>

        <!-- ACTOR CRUD + MOVIE CAST PICKER -->
        <div class="svc-actor-section">
            <div class="svc-actor-head">
                <label data-i18n="admin.fieldCastCrud">Diễn viên (Chọn từ DB / Thêm - Sửa - Xóa)</label>
            </div>

            <div class="svc-actor-toolbar">
                <select id="svcActorSelect" class="svc-actor-select">
                    <c:forEach var="a" items="${actors}">
                        <option value="${a.actorId}"
                                data-name="<c:out value='${a.actorName}'/>"
                                data-avatar="<c:out value='${a.avatarUrl}'/>">
                            <c:out value="${a.actorName}"/>
                        </option>
                    </c:forEach>
                </select>
                <input type="text" id="svcActorRoleInput" class="svc-actor-role-input"
                       placeholder="Vai diễn (VD: Cơ trưởng Minh)"
                       data-i18n-placeholder="admin.phActorRole">
                <button type="button" id="svcAttachActorBtn" class="svc-admin-btn-gold">
                    <i class="ti ti-user-plus"></i>
                    <span data-i18n="admin.attachActorBtn">Thêm vào phim</span>
                </button>
                <div class="svc-actor-crud-btns">
                    <button type="button" id="svcNewActorBtn" class="svc-admin-btn-ghost" title="Add Actor">
                        <i class="ti ti-plus"></i>
                        <span data-i18n="admin.newActorBtn">Diễn viên mới</span>
                    </button>
                    <button type="button" id="svcEditActorBtn" class="svc-icon-btn svc-icon-btn--edit" title="Edit Selected Actor">
                        <i class="ti ti-pencil"></i>
                    </button>
                    <button type="button" id="svcDeleteActorBtn" class="svc-icon-btn svc-icon-btn--delete" title="Delete Selected Actor">
                        <i class="ti ti-trash"></i>
                    </button>
                </div>
            </div>

            <!-- INLINE COLLAPSIBLE ACTOR CRUD DRAWER WITH LIVE PREVIEW -->
            <div class="svc-actor-drawer" id="svcActorModal" aria-hidden="true">
                <div class="svc-actor-drawer-inner">
                    <div class="svc-actor-drawer-head">
                        <h3 id="svcActorModalTitle" data-i18n="admin.newActorBtn">Thêm Diễn Viên Mới</h3>
                        <button type="button" class="svc-icon-btn svc-actor-close-btn" id="svcCloseActorModalBtn" title="Close">
                            <i class="ti ti-x"></i>
                        </button>
                    </div>
                    <div class="svc-actor-drawer-grid">
                        <div>
                            <input type="hidden" id="svcActorModalAction" value="add">
                            <input type="hidden" id="svcActorModalId" value="">
                            <div class="svc-admin-field" style="margin-bottom: 12px;">
                                <label data-i18n="admin.fieldActorName">Tên diễn viên *</label>
                                <input type="text" id="svcActorModalName" placeholder="VD: Trần Bảo Sơn">
                            </div>
                            <div class="svc-admin-field">
                                <label data-i18n="admin.fieldActorAvatar">Avatar URL (https://...)</label>
                                <input type="url" id="svcActorModalAvatar" placeholder="https://... (không dùng link YouTube)">
                            </div>
                            <div id="svcActorModalError" class="svc-field-error" style="display: none; margin-top: 8px;"></div>
                        </div>
                        <div class="svc-actor-preview-card">
                            <span class="svc-actor-preview-label" data-i18n="admin.actorPreviewLabel">Xem trước diễn viên</span>
                            <img id="svcActorPreviewImg" class="svc-actor-preview-img"
                                 src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg" alt="Preview">
                            <strong id="svcActorPreviewName" class="svc-actor-preview-name">--</strong>
                            <span id="svcActorPreviewStatus" class="svc-actor-preview-status"></span>
                        </div>
                    </div>
                    <div class="svc-actor-drawer-foot">
                        <button type="button" class="svc-admin-btn-ghost" id="svcCancelActorModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                        <button type="button" class="svc-admin-btn-primary" id="svcSaveActorModalBtn">
                            <i class="ti ti-check"></i>
                            <span data-i18n="admin.saveActorBtn">Lưu Diễn Viên</span>
                        </button>
                    </div>
                </div>
            </div>

            <div id="svcMovieCastList" class="svc-cast-chip-list">
                <c:forEach var="c" items="${movie.castList}">
                    <div class="svc-cast-chip" data-actor-id="${c.actorId}">
                        <input type="hidden" name="castActorIds" value="${c.actorId}">
                        <img class="svc-cast-chip-avatar"
                             src="${empty c.avatarUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : c.avatarUrl}"
                             alt="<c:out value='${c.actorName}'/>">
                        <div class="svc-cast-chip-info">
                            <strong><c:out value="${c.actorName}"/></strong>
                            <input type="text" name="castRoleNames" value="<c:out value='${c.roleName}'/>"
                                   placeholder="Vai diễn..." data-i18n-placeholder="admin.phActorRoleShort">
                        </div>
                        <button type="button" class="svc-cast-chip-remove" title="Remove">
                            <i class="ti ti-x"></i>
                        </button>
                    </div>
                </c:forEach>
            </div>
        </div>

        <div class="svc-admin-divider"></div>

        <div class="svc-movie-gallery-block">
            <div class="svc-admin-section-head">
                <div>
                    <h4 data-i18n="admin.movieGalleryTitle">Bộ Sưu Tập Ảnh Phim</h4>
                    <p class="svc-admin-muted" data-i18n="admin.movieGallerySub">Thêm ảnh qua đường dẫn URL (http/https) hoặc kéo thả / chọn ảnh trực tiếp từ máy.</p>
                </div>
            </div>

            <div class="svc-gallery-url-row">
                <input type="url" id="svcGalleryUrlInput" class="svc-admin-input" placeholder="https://example.com/scene.jpg" data-i18n-placeholder="admin.phGalleryUrl">
                <input type="text" id="svcGalleryCaptionInput" class="svc-admin-input" placeholder="Chú thích ảnh (tùy chọn)" data-i18n-placeholder="admin.phGalleryCaption">
                <button type="button" id="svcAddGalleryUrlBtn" class="svc-admin-btn-secondary">
                    <i class="ti ti-link-plus"></i>
                    <span data-i18n="admin.addGalleryUrlBtn">Thêm Ảnh Link</span>
                </button>
            </div>

            <div id="svcGalleryDropZone" class="svc-gallery-dropzone" tabindex="0">
                <input type="file" id="svcGalleryFileInput" accept="image/*" multiple hidden>
                <div class="svc-gallery-dropzone-inner">
                    <i class="ti ti-cloud-upload"></i>
                    <p class="svc-gallery-drop-title" data-i18n="admin.galleryDropText">Kéo &amp; thả ảnh vào đây hoặc bấm để chọn từ máy</p>
                    <small class="svc-admin-muted" data-i18n="admin.galleryDropHint">Hỗ trợ PNG, JPG, WEBP, GIF (tối đa 10MB / ảnh)</small>
                </div>
            </div>

            <div id="svcMovieGalleryList" class="svc-gallery-admin-grid">
                <c:forEach var="gal" items="${movie.galleryList}">
                    <div class="svc-gallery-admin-card">
                        <input type="hidden" name="galleryImageUrls" value="${fn:escapeXml(gal.imageUrl)}">
                        <input type="hidden" name="galleryCaptions" value="${fn:escapeXml(gal.caption)}">
                        <div class="svc-gallery-card-thumb">
                            <img src="${fn:escapeXml(gal.imageUrl)}" alt="${fn:escapeXml(gal.caption)}" loading="lazy">
                            <button type="button" class="svc-gallery-card-remove" title="Xóa">
                                <i class="ti ti-x"></i>
                            </button>
                        </div>
                        <div class="svc-gallery-card-caption">
                            <span>${empty gal.caption ? '-' : fn:escapeXml(gal.caption)}</span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <div class="svc-admin-form-actions">
            <a href="${pageContext.request.contextPath}/admin/movies" class="svc-admin-btn-ghost" data-i18n="admin.cancelBtn">Hủy bỏ</a>
            <button type="submit" class="svc-admin-btn-primary">
                <i class="ti ti-device-floppy"></i>
                <span data-i18n="admin.saveMovieBtn">Lưu Phim</span>
            </button>
        </div>
    </section>
</form>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
