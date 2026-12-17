<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.cinemasTitle">Quản Lý Cụm Rạp</h1>
    <div class="svc-admin-head-actions">
        <button type="button" id="svcOpenAddCinemaBtn" class="svc-admin-btn-primary">
            <i class="ti ti-plus"></i>
            <span data-i18n="admin.addCinemaBtn">Thêm Cụm Rạp Mới</span>
        </button>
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

<div class="svc-admin-filter-group" style="margin-bottom: 16px;">
    <a href="${pageContext.request.contextPath}/admin/cinemas?city=ALL&sort=${sort}&dir=${dir}"
       class="svc-admin-chip ${cityFilter == 'ALL' ? 'active' : ''}" data-i18n="admin.filterAll">Tất cả</a>
    <c:forEach var="cityItem" items="${cities}">
        <a href="${pageContext.request.contextPath}/admin/cinemas?city=${cityItem}&sort=${sort}&dir=${dir}"
           class="svc-admin-chip ${cityFilter == cityItem ? 'active' : ''}"><c:out value="${cityItem}"/></a>
    </c:forEach>
</div>

<section class="svc-admin-card">
    <c:choose>
        <c:when test="${empty cinemas}">
            <div class="svc-empty-state">
                <i class="ti ti-building-community"></i>
                <h3 data-i18n="admin.noCinemas">Chưa có cụm rạp nào</h3>
            </div>
        </c:when>
        <c:otherwise>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th>
                                <a class="svc-sort-link ${sort == 'id' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/cinemas?city=${cityFilter}&sort=id&dir=${sort == 'id' && dir == 'asc' ? 'desc' : 'asc'}">
                                    <span>ID</span>
                                    <i class="ti ${sort == 'id' && dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'}"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'name' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/cinemas?city=${cityFilter}&sort=name&dir=${sort == 'name' && dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colCinemaName">Cụm Rạp</span>
                                    <i class="ti ${sort == 'name' && dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'}"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${sort == 'city' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/cinemas?city=${cityFilter}&sort=city&dir=${sort == 'city' && dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colCity">Thành Phố</span>
                                    <i class="ti ${sort == 'city' && dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'}"></i>
                                </a>
                            </th>
                            <th data-i18n="admin.colContact">Liên Hệ &amp; Tọa Độ</th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${sort == 'status' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/cinemas?city=${cityFilter}&sort=status&dir=${sort == 'status' && dir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.colStatus">Trạng thái</span>
                                    <i class="ti ${sort == 'status' && dir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'}"></i>
                                </a>
                            </th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="cn" items="${cinemas}">
                            <tr>
                                <td><strong>#${cn.cinemaId}</strong></td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 10px;">
                                        <c:if test="${not empty cn.firstImageUrl}">
                                            <img src="<c:out value='${cn.firstImageUrl}'/>" alt=""
                                                 style="width: 56px; height: 38px; border-radius: 6px; object-fit: cover; border: 1px solid rgba(255,255,255,0.14); flex-shrink: 0;">
                                        </c:if>
                                        <div>
                                            <strong class="svc-movie-title"
                                                    data-title-vi="<c:out value='${cn.nameVi}'/>"
                                                    data-title-en="<c:out value='${cn.nameEn}'/>"><c:out value="${cn.nameVi}"/></strong>
                                            <div style="font-size: 0.78rem; color: #9ca3af; margin-top: 2px;" class="svc-movie-title"
                                                 data-title-vi="<c:out value='${cn.addressVi}'/>"
                                                 data-title-en="<c:out value='${cn.addressEn}'/>"><c:out value="${cn.addressVi}"/></div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="svc-badge-type svc-movie-title"
                                          data-title-vi="<c:out value='${cn.cityVi}'/>"
                                          data-title-en="<c:out value='${cn.cityEn}'/>"><c:out value="${cn.cityVi}"/></span>
                                </td>
                                <td>
                                    <div style="font-size: 0.84rem; color: #e5e7eb;">
                                        <i class="ti ti-phone" style="color: var(--svc-gold);"></i> <c:out value="${cn.hotline}"/>
                                    </div>
                                    <c:if test="${not empty cn.fax}">
                                        <div style="font-size: 0.76rem; color: #9ca3af;">Fax: <c:out value="${cn.fax}"/></div>
                                    </c:if>
                                    <div style="font-size: 0.74rem; color: #9ca3af;">(${cn.latitude}, ${cn.longitude})</div>
                                </td>
                                <td class="svc-col-center">
                                    <span class="svc-tx-status ${cn.active ? 'svc-tx-status--paid' : 'svc-tx-status--cancelled'}"
                                          data-i18n="${cn.active ? 'admin.activeStatus' : 'admin.disabledStatus'}">
                                        ${cn.active ? 'Hoạt động' : 'Tạm ẩn'}
                                    </span>
                                </td>
                                <td class="svc-col-center">
                                    <div class="svc-action-group">
                                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-cinema-btn"
                                                title="Chỉnh sửa"
                                                data-cinema-id="${cn.cinemaId}"
                                                data-city-vi="<c:out value='${cn.cityVi}'/>"
                                                data-city-en="<c:out value='${cn.cityEn}'/>"
                                                data-name-vi="<c:out value='${cn.nameVi}'/>"
                                                data-name-en="<c:out value='${cn.nameEn}'/>"
                                                data-address-vi="<c:out value='${cn.addressVi}'/>"
                                                data-address-en="<c:out value='${cn.addressEn}'/>"
                                                data-fax="<c:out value='${cn.fax}'/>"
                                                data-hotline="<c:out value='${cn.hotline}'/>"
                                                data-lat="${cn.latitude}"
                                                data-lng="${cn.longitude}"
                                                data-map-query="<c:out value='${cn.mapQuery}'/>"
                                                data-image-urls="<c:out value='${cn.imageUrls}'/>">
                                            <i class="ti ti-pencil"></i>
                                        </button>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/cinemas"
                                              class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                              data-target-name="<c:out value='${cn.nameVi}'/>">
                                            <input type="hidden" name="action" value="toggle">
                                            <input type="hidden" name="cinemaId" value="${cn.cinemaId}">
                                            <input type="hidden" name="filterCity" value="<c:out value='${cityFilter}'/>">
                                            <input type="hidden" name="sort" value="${sort}">
                                            <input type="hidden" name="dir" value="${dir}">
                                            <button type="submit" class="svc-icon-btn svc-icon-btn--lock" title="Bật / Tắt">
                                                <i class="ti ${cn.active ? 'ti-eye-off' : 'ti-eye'}"></i>
                                            </button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/cinemas"
                                              class="svc-admin-confirm-form" data-confirm-type="delete"
                                              data-target-name="<c:out value='${cn.nameVi}'/>">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="cinemaId" value="${cn.cinemaId}">
                                            <input type="hidden" name="filterCity" value="<c:out value='${cityFilter}'/>">
                                            <input type="hidden" name="sort" value="${sort}">
                                            <input type="hidden" name="dir" value="${dir}">
                                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete" title="Xóa">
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
                <c:forEach var="cn" items="${cinemas}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <strong>#<c:out value="${cn.cinemaId}"/> · <c:out value="${cn.cityVi}"/></strong>
                            <span class="svc-tx-status ${cn.active ? 'svc-tx-status--paid' : 'svc-tx-status--cancelled'}"
                                  data-i18n="${cn.active ? 'admin.activeStatus' : 'admin.disabledStatus'}">
                                ${cn.active ? 'Hoạt động' : 'Tạm ẩn'}
                            </span>
                        </div>
                        <div style="font-weight: 700; color: #fff;"><c:out value="${cn.nameVi}"/></div>
                        <div style="font-size: 0.82rem; color: #9ca3af;"><c:out value="${cn.addressVi}"/></div>
                        <div class="svc-admin-mcard-foot">
                            <span style="font-size: 0.82rem; color: var(--svc-gold);"><c:out value="${cn.hotline}"/></span>
                            <div class="svc-action-group">
                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-cinema-btn"
                                        data-cinema-id="${cn.cinemaId}"
                                        data-city-vi="<c:out value='${cn.cityVi}'/>"
                                        data-city-en="<c:out value='${cn.cityEn}'/>"
                                        data-name-vi="<c:out value='${cn.nameVi}'/>"
                                        data-name-en="<c:out value='${cn.nameEn}'/>"
                                        data-address-vi="<c:out value='${cn.addressVi}'/>"
                                        data-address-en="<c:out value='${cn.addressEn}'/>"
                                        data-fax="<c:out value='${cn.fax}'/>"
                                        data-hotline="<c:out value='${cn.hotline}'/>"
                                        data-lat="${cn.latitude}"
                                        data-lng="${cn.longitude}"
                                        data-map-query="<c:out value='${cn.mapQuery}'/>"
                                        data-image-urls="<c:out value='${cn.imageUrls}'/>">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/cinemas"
                                      class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                      data-target-name="<c:out value='${cn.nameVi}'/>">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="cinemaId" value="${cn.cinemaId}">
                                    <input type="hidden" name="filterCity" value="<c:out value='${cityFilter}'/>">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--lock"><i class="ti ${cn.active ? 'ti-eye-off' : 'ti-eye'}"></i></button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/cinemas"
                                      class="svc-admin-confirm-form" data-confirm-type="delete"
                                      data-target-name="<c:out value='${cn.nameVi}'/>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="cinemaId" value="${cn.cinemaId}">
                                    <input type="hidden" name="filterCity" value="<c:out value='${cityFilter}'/>">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete"><i class="ti ti-trash"></i></button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<!-- CINEMA ADD/EDIT MODAL -->
<div class="svc-admin-modal-backdrop" id="svcCinemaModal">
    <div class="svc-admin-modal svc-admin-modal--xl">
        <div class="svc-admin-modal-head">
            <h3 id="svcCinemaModalTitle" data-i18n="admin.addCinemaBtn">Thêm Cụm Rạp Mới</h3>
            <button type="button" class="svc-actor-close-btn" id="svcCloseCinemaModalBtn" aria-label="Close">
                <i class="ti ti-x"></i>
            </button>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/admin/cinemas" id="svcCinemaForm">
            <input type="hidden" name="action" id="svcCinemaAction" value="add">
            <input type="hidden" name="cinemaId" id="svcCinemaId" value="">
            <input type="hidden" name="filterCity" value="<c:out value='${cityFilter}'/>">
            <input type="hidden" name="sort" value="${sort}">
            <input type="hidden" name="dir" value="${dir}">

            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldCityVi">Thành phố (VI) *</label>
                    <input type="text" name="cityVi" id="svcCinemaCityVi" maxlength="100" required placeholder="VD: Hà Nội">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldCityEn">Thành phố (EN)</label>
                    <input type="text" name="cityEn" id="svcCinemaCityEn" maxlength="100" placeholder="VD: Hanoi">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldCinemaNameVi">Tên cụm rạp (VI) *</label>
                    <input type="text" name="nameVi" id="svcCinemaNameVi" maxlength="150" required placeholder="VD: SVC Vincom Times City">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldCinemaNameEn">Tên cụm rạp (EN)</label>
                    <input type="text" name="nameEn" id="svcCinemaNameEn" maxlength="150" placeholder="VD: SVC Vincom Times City">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldAddressVi">Địa chỉ (VI) *</label>
                    <input type="text" name="addressVi" id="svcCinemaAddressVi" maxlength="300" required>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldAddressEn">Địa chỉ (EN)</label>
                    <input type="text" name="addressEn" id="svcCinemaAddressEn" maxlength="300">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldHotline">Hotline liên hệ</label>
                    <input type="text" name="hotline" id="svcCinemaHotline" maxlength="50" required placeholder="1900 6017">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldFax">Số Fax</label>
                    <input type="text" name="fax" id="svcCinemaFax" maxlength="50" placeholder="+84 24 3974 9999">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldLat">Vĩ độ (Latitude)</label>
                    <input type="number" step="0.000001" min="-90" max="90" name="latitude" id="svcCinemaLat" placeholder="20.995100">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldLng">Kinh độ (Longitude)</label>
                    <input type="number" step="0.000001" min="-180" max="180" name="longitude" id="svcCinemaLng" placeholder="105.867900">
                </div>
                <div class="svc-admin-field" style="grid-column: 1 / -1;">
                    <label data-i18n="admin.fieldMapQuery">Từ khóa Google Maps</label>
                    <div style="display: flex; gap: 10px; flex-wrap: wrap; align-items: center;">
                        <input type="text" name="mapQuery" id="svcCinemaMapQuery" maxlength="255" style="flex: 1; min-width: 240px;"
                               placeholder="VD: Vincom Times City Hà Nội hoặc dán link Google Maps / 20.9951, 105.8679">
                        <button type="button" class="svc-admin-btn-ghost" id="svcFindCoordsBtn">
                            <i class="ti ti-map-pin-search"></i>
                            <span data-i18n="admin.findCoordsBtn">Tìm tọa độ</span>
                        </button>
                    </div>
                    <span class="svc-field-hint" data-i18n="admin.mapQueryHint">Nhập địa chỉ/tên TTTM rồi bấm Tìm tọa độ, hoặc dán trực tiếp link Google Maps / cặp số (vĩ độ, kinh độ).</span>
                    <span id="svcGeoStatus" class="svc-field-hint" style="margin-top: 4px;"></span>
                </div>
                <div class="svc-admin-field" style="grid-column: 1 / -1;">
                    <label data-i18n="admin.fieldCinemaImages">Danh sách URL ảnh rạp (mỗi dòng 1 link)</label>
                    <textarea name="imageUrls" id="svcCinemaImages" rows="4"
                              placeholder="https://images.unsplash.com/..."></textarea>
                    <span class="svc-field-hint" data-i18n="admin.cinemaImagesHint">Mỗi dòng một URL https://... (không dùng link YouTube).</span>
                    <div style="display: flex; align-items: center; gap: 12px; margin-top: 8px;">
                        <img id="svcCinemaImgPreview" src="" alt="Preview"
                             style="display: none; width: 120px; height: 64px; object-fit: cover; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16);">
                        <span id="svcCinemaImgStatus" style="font-size: 0.8rem; color: #9ca3af;"></span>
                    </div>
                </div>
            </div>

            <div class="svc-admin-form-actions">
                <button type="button" class="svc-admin-btn-ghost" id="svcCancelCinemaModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
