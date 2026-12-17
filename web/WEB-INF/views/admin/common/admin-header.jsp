<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${sessionScope.currentUser.role == 'STAFF' ? 'Staff Config' : 'Administrator Config'} - <c:out value="${empty siteTitle ? 'Starlight View Cinema (SVC)' : siteTitle}"/></title>
    <link rel="icon" href="${empty siteFaviconUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : siteFaviconUrl}">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&family=Oswald:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/dist/tabler-icons.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/themes/dark.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/svc-theme.css?v=85">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css?v=22">
    <script>
        window.SVC_CONTEXT_PATH = '${pageContext.request.contextPath}';
        (function () {
            try {
                var lang = localStorage.getItem('svc_lang') === 'en' ? 'en' : 'vi';
                document.documentElement.setAttribute('data-svc-lang', lang);
                document.documentElement.setAttribute('lang', lang);
                document.cookie = 'svc_lang=' + lang + ';path=/;max-age=31536000;SameSite=Lax';
            } catch (e) {}
        })();
    </script>
</head>
<body class="svc-admin-body"
      data-svc-theme="${empty siteThemePreset ? 'DEFAULT' : siteThemePreset}"
      data-svc-effect="${empty siteThemeEffect ? 'NONE' : siteThemeEffect}"
      <c:if test="${not empty siteThemeBgUrl}">data-svc-has-bg="1" style="--svc-custom-bg: url('<c:out value="${siteThemeBgUrl}"/>'); --svc-bg-overlay: ${empty siteThemeBgOpacity ? '0.72' : siteThemeBgOpacity};"</c:if>>
<header class="svc-admin-topbar">
    <div class="svc-admin-topbar-left">
        <button type="button" class="svc-admin-menu-btn" id="svcAdminSidebarToggle" aria-label="Toggle Menu">
            <i class="ti ti-menu-2"></i>
        </button>
        <a href="${pageContext.request.contextPath}${sessionScope.currentUser.role == 'ADMIN' ? '/admin/dashboard' : '/staff/checkin'}"
           class="svc-logo svc-admin-brand">
            <img src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg" alt="SVCinema" class="svc-logo-img">
            <span class="svc-logo-wordmark"><c:out value="${empty siteBrandName ? 'SVCinema' : siteBrandName}"/></span>
        </a>
        <span class="svc-admin-role-pill">
            <c:out value="${sessionScope.currentUser.role}"/>
        </span>
    </div>

    <div class="svc-admin-topbar-right">
        <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-admin-site-btn">
            <i class="ti ti-external-link"></i>
            <span data-i18n="admin.viewWebsite">Xem Website</span>
        </a>

        <div class="svc-lang-toggle" role="group" aria-label="Language">
            <button type="button" class="svc-lang-btn" data-lang="vi">VI</button>
            <button type="button" class="svc-lang-btn" data-lang="en">EN</button>
        </div>

        <div class="svc-user-menu" id="svcAdminUserMenu">
            <button type="button" class="svc-member-btn svc-admin-user-btn" id="svcAdminUserTrigger">
                <i class="ti ti-user-check"></i>
                <span class="svc-admin-user-name"><c:out value="${sessionScope.currentUser.fullName}"/></span>
                <i class="ti ti-chevron-down" style="font-size: 0.9rem;"></i>
            </button>
            <div class="svc-user-dropdown">
                <div class="svc-user-meta">
                    <strong><c:out value="${sessionScope.currentUser.fullName}"/></strong>
                    <span><c:out value="${sessionScope.currentUser.role}"/></span>
                </div>
                <a href="${pageContext.request.contextPath}/account?tab=profile" class="svc-user-nav-link">
                    <i class="ti ti-id"></i>
                    <span data-i18n="nav.accountInfo">Thông Tin Tài Khoản</span>
                </a>
                <button type="button" class="svc-logout-btn" id="svcAdminLogoutBtn">
                    <i class="ti ti-logout"></i>
                    <span data-i18n="nav.logout">Đăng xuất</span>
                </button>
                <div class="svc-user-fx-row">
                    <span class="svc-user-fx-label">
                        <i class="ti ti-sparkles"></i>
                        <span data-i18n="nav.effectsToggle">Hiệu ứng</span>
                    </span>
                    <label class="svc-fx-switch" aria-label="Toggle effects">
                        <input type="checkbox" class="svc-fx-toggle-input" checked>
                        <span class="svc-fx-slider"></span>
                    </label>
                </div>
            </div>
        </div>
    </div>
</header>

<div class="svc-admin-backdrop" id="svcAdminBackdrop"></div>

<div class="svc-admin-shell">
    <aside class="svc-admin-sidebar" id="svcAdminSidebar" aria-label="Administrator Navigation">
        <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
            <c:set var="grpGeneralActive" value="${activeAdminPage == 'dashboard' || activeAdminPage == 'users' || activeAdminPage == 'bookings' || activeAdminPage == 'settings'}"/>
            <c:set var="grpTheatersActive" value="${activeAdminPage == 'cinemas' || activeAdminPage == 'rooms'}"/>
            <c:set var="grpMoviesActive" value="${activeAdminPage == 'movies' || activeAdminPage == 'showtimes'}"/>
            <c:set var="grpServicesActive" value="${activeAdminPage == 'combos' || activeAdminPage == 'pricing' || activeAdminPage == 'reviews'}"/>

            <div class="svc-admin-nav-label" data-i18n="admin.sidebarTitle">HỆ THỐNG QUẢN TRỊ</div>
            <nav class="svc-admin-nav">
                <div class="svc-admin-nav-group ${grpGeneralActive ? 'open has-active' : ''}">
                    <button type="button" class="svc-admin-nav-group-btn" aria-expanded="${grpGeneralActive ? 'true' : 'false'}">
                        <span>
                            <i class="ti ti-layout-dashboard"></i>
                            <span data-i18n="admin.navGroupGeneral">Quản Trị Chung</span>
                        </span>
                        <i class="ti ti-chevron-down svc-nav-chevron"></i>
                    </button>
                    <div class="svc-admin-nav-sub">
                        <a href="${pageContext.request.contextPath}/admin/dashboard"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'dashboard' ? 'active' : ''}">
                            <i class="ti ti-layout-dashboard"></i>
                            <span data-i18n="admin.navDashboard">Tổng Quan</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/users"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'users' ? 'active' : ''}">
                            <i class="ti ti-users"></i>
                            <span data-i18n="admin.navUsers">Người Dùng</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/bookings"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'bookings' ? 'active' : ''}">
                            <i class="ti ti-receipt"></i>
                            <span data-i18n="admin.navBookings">Lịch Sử Đặt Vé / Combo</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/settings"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'settings' ? 'active' : ''}">
                            <i class="ti ti-settings"></i>
                            <span data-i18n="admin.navSettings">Cài Đặt Hệ Thống</span>
                        </a>
                    </div>
                </div>

                <div class="svc-admin-nav-group ${grpTheatersActive ? 'open has-active' : ''}">
                    <button type="button" class="svc-admin-nav-group-btn" aria-expanded="${grpTheatersActive ? 'true' : 'false'}">
                        <span>
                            <i class="ti ti-building-community"></i>
                            <span data-i18n="admin.navGroupTheaters">Rạp Chiếu</span>
                        </span>
                        <i class="ti ti-chevron-down svc-nav-chevron"></i>
                    </button>
                    <div class="svc-admin-nav-sub">
                        <a href="${pageContext.request.contextPath}/admin/cinemas"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'cinemas' ? 'active' : ''}">
                            <i class="ti ti-building-community"></i>
                            <span data-i18n="admin.navCinemas">Quản Lý Cụm Rạp</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/rooms"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'rooms' ? 'active' : ''}">
                            <i class="ti ti-armchair"></i>
                            <span data-i18n="admin.navRooms">Quản Lý Phòng Chiếu</span>
                        </a>
                    </div>
                </div>

                <div class="svc-admin-nav-group ${grpMoviesActive ? 'open has-active' : ''}">
                    <button type="button" class="svc-admin-nav-group-btn" aria-expanded="${grpMoviesActive ? 'true' : 'false'}">
                        <span>
                            <i class="ti ti-movie"></i>
                            <span data-i18n="admin.navGroupMovies">Phim</span>
                        </span>
                        <i class="ti ti-chevron-down svc-nav-chevron"></i>
                    </button>
                    <div class="svc-admin-nav-sub">
                        <a href="${pageContext.request.contextPath}/admin/movies"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'movies' ? 'active' : ''}">
                            <i class="ti ti-movie"></i>
                            <span data-i18n="admin.navMovies">Quản Lý Phim</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/showtimes"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'showtimes' ? 'active' : ''}">
                            <i class="ti ti-calendar-event"></i>
                            <span data-i18n="admin.navShowtimes">Quản Lý Suất Chiếu</span>
                        </a>
                    </div>
                </div>

                <div class="svc-admin-nav-group ${grpServicesActive ? 'open has-active' : ''}">
                    <button type="button" class="svc-admin-nav-group-btn" aria-expanded="${grpServicesActive ? 'true' : 'false'}">
                        <span>
                            <i class="ti ti-sparkles"></i>
                            <span data-i18n="admin.navGroupServices">Dịch Vụ</span>
                        </span>
                        <i class="ti ti-chevron-down svc-nav-chevron"></i>
                    </button>
                    <div class="svc-admin-nav-sub">
                        <a href="${pageContext.request.contextPath}/admin/combos"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'combos' ? 'active' : ''}">
                            <i class="ti ti-cup"></i>
                            <span data-i18n="admin.navCombos">Combo Bắp Nước</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/pricing"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'pricing' ? 'active' : ''}">
                            <i class="ti ti-discount-2"></i>
                            <span data-i18n="admin.navPricing">Giá Vé Động</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/reviews"
                           class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'reviews' ? 'active' : ''}">
                            <i class="ti ti-message-star"></i>
                            <span data-i18n="admin.navReviews">Đánh Giá và Từ Cấm</span>
                        </a>
                    </div>
                </div>
            </nav>
        </c:if>

        <c:set var="grpOpsActive" value="${activeAdminPage == 'checkin' || activeAdminPage == 'pos' || activeAdminPage == 'staff_combos' || sessionScope.currentUser.role == 'STAFF'}"/>
        <div class="svc-admin-nav-label" style="margin-top: 14px;" data-i18n="admin.sidebarOpsTitle">VẬN HÀNH RẠP</div>
        <nav class="svc-admin-nav">
            <div class="svc-admin-nav-group ${grpOpsActive ? 'open has-active' : ''}">
                <button type="button" class="svc-admin-nav-group-btn" aria-expanded="${grpOpsActive ? 'true' : 'false'}">
                    <span>
                        <i class="ti ti-qrcode"></i>
                        <span data-i18n="admin.navGroupOps">Vận Hành Rạp</span>
                    </span>
                    <i class="ti ti-chevron-down svc-nav-chevron"></i>
                </button>
                <div class="svc-admin-nav-sub">
                    <a href="${pageContext.request.contextPath}/staff/checkin"
                       class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'checkin' ? 'active' : ''}">
                        <i class="ti ti-qrcode"></i>
                        <span data-i18n="admin.navCheckin">Soát Vé Tại Rạp</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/staff/pos"
                       class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'pos' ? 'active' : ''}">
                        <i class="ti ti-cash-register"></i>
                        <span data-i18n="admin.navPos">Bán Vé Tại Quầy</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/staff/combos"
                       class="svc-admin-nav-link svc-admin-nav-sublink ${activeAdminPage == 'staff_combos' ? 'active' : ''}">
                        <i class="ti ti-cup"></i>
                        <span data-i18n="admin.navStaffCombos">Bán Bắp Nước / Combo</span>
                    </a>
                </div>
            </div>
        </nav>
    </aside>

    <main class="svc-admin-main">
