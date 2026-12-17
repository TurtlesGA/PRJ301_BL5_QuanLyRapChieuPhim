<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">

<main class="svc-section" style="padding-top: 24px;">
    <div class="svc-container">
        <!-- SVC CINEMAS SELECTOR PANEL (Image 3 Style) -->
        <section class="svc-cinema-selector-box">
            <h1 class="svc-cinema-panel-title" data-i18n="theaters.panelTitle">SVC CINEMAS</h1>

            <div class="svc-city-grid" id="svcCityGrid">
                <button type="button" class="svc-city-btn active" data-city="Ha Noi" data-i18n="theaters.cityHanoi">Hà Nội</button>
                <button type="button" class="svc-city-btn" data-city="Ho Chi Minh" data-i18n="theaters.cityHcm">Hồ Chí Minh</button>
                <button type="button" class="svc-city-btn" data-city="Hai Phong" data-i18n="theaters.cityHaiphong">Hải Phòng</button>
            </div>

            <div class="svc-branch-list" id="svcBranchList"></div>
        </section>

        <!-- LOADING BANNER -->
        <div class="svc-loading-banner" id="svcTheaterLoading">
            <i class="ti ti-loader-2"></i>
            <span data-i18n="theaters.loading">Đang Tải Thông Tin...</span>
        </div>

        <!-- THEATER INFORMATION TITLE -->
        <div style="margin-top: 42px;">
            <div class="svc-marquee-heading" style="margin-bottom: 12px;">
                <span class="svc-marquee-lines"></span>
                <h2 class="svc-marquee-title" data-i18n="theaters.infoTitle">THEATER INFORMATION</h2>
                <span class="svc-marquee-lines"></span>
            </div>
            <p id="svcTheaterName" style="text-align: center; font-size: 1.35rem; color: #d1d5db; font-weight: 600; margin-bottom: 24px;">
                SVC Vincom Times City
            </p>
        </div>

        <!-- AUTO-ROTATING THEATER SLIDER + SHADOW INFO OVERLAY -->
        <section class="svc-theater-showcase">
            <div id="svcTheaterSlides"></div>

            <button type="button" class="svc-hero-arrow svc-hero-prev" id="svcTheaterPrev" aria-label="Previous photo">
                <i class="ti ti-chevron-left"></i>
            </button>
            <button type="button" class="svc-hero-arrow svc-hero-next" id="svcTheaterNext" aria-label="Next photo">
                <i class="ti ti-chevron-right"></i>
            </button>

            <div class="svc-theater-overlay">
                <div class="svc-theater-details">
                    <p id="svcTheaterAddress"></p>
                    <p><strong data-i18n="theaters.faxLabel">Fax:</strong> <span id="svcTheaterFax"></span></p>
                    <p><strong data-i18n="theaters.hotlineLabel">Hotline:</strong> <span id="svcTheaterHotline"></span></p>
                </div>
                <div class="svc-theater-actions">
                    <button type="button" class="svc-btn-red" id="svcViewMapBtn" data-i18n="theaters.viewMap">XEM BẢN ĐỒ</button>
                    <button type="button" class="svc-btn-red" id="svcContactBtn" data-i18n="theaters.contactSvc">LIÊN HỆ SVC</button>
                </div>
            </div>
        </section>
    </div>
</main>

<!-- IN-PAGE GOOGLE MAPS MODAL (Image 4 Style) -->
<div class="svc-modal-backdrop" id="svcMapModal" aria-hidden="true">
    <div class="svc-map-modal">
        <div class="svc-map-header">
            <strong id="svcMapModalTitle">SVC Theater Map</strong>
            <div style="display: flex; align-items: center; gap: 12px;">
                <a id="svcMapExternalLink" href="#" target="_blank" rel="noopener"
                   style="font-size: 0.85rem; color: var(--svc-gold); font-weight: 600;"
                   data-i18n="theaters.openGoogleMaps">Mở trên Google Maps</a>
                <button type="button" class="svc-modal-close" id="svcMapCloseBtn" aria-label="Close">
                    <i class="ti ti-x"></i>
                </button>
            </div>
        </div>
        <div id="svcMapCanvas" class="svc-map-canvas" role="region" aria-label="SVC Theater Map"></div>
    </div>
</div>

<!-- CONTACT SVC MODAL -->
<div class="svc-modal-backdrop" id="svcContactModal" aria-hidden="true">
    <div class="svc-map-modal" style="max-width: 480px; padding: 24px;">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px;">
            <h3 style="font-size: 1.2rem; color: var(--svc-gold);" data-i18n="theaters.contactTitle">Liên Hệ Starlight View Cinema</h3>
            <button type="button" class="svc-modal-close" id="svcContactCloseBtn"><i class="ti ti-x"></i></button>
        </div>
        <p style="color: var(--svc-muted); font-size: 0.9rem; margin-bottom: 14px;" data-i18n="theaters.contactSubtitle">
            Hỗ trợ đặt vé, sự kiện doanh nghiệp &amp; góp ý dịch vụ
        </p>
        <div style="display: flex; flex-direction: column; gap: 8px; font-size: 0.92rem;">
            <p><strong id="svcContactBranch">SVC Vincom Times City</strong></p>
            <p>Hotline: <strong id="svcContactHotline" style="color: var(--svc-gold);">1900 6017</strong></p>
            <p data-i18n="theaters.contactEmail">Email hỗ trợ: support@svc.vn</p>
            <p data-i18n="theaters.contactHours">Giờ làm việc: 08:00 - 23:00 hàng ngày</p>
        </div>
    </div>
</div>

<script type="application/json" id="svcTheatersJson">${theatersJson}</script>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script charset="UTF-8" src="${pageContext.request.contextPath}/assets/js/theaters.js?v=13"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
