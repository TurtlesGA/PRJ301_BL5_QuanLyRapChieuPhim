<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Starlight View Cinema (SVC)</title>
        <link rel="icon" type="image/jpeg" href="${pageContext.request.contextPath}/assets/images/svc-logo.jpg">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&family=Oswald:wght@600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/dist/tabler-icons.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/svc-theme.css?v=64">
        <script>
        window.SVC_CONTEXT_PATH = '${pageContext.request.contextPath}';
        (function () {
            try {
                var lang = localStorage.getItem('svc_lang') === 'en' ? 'en' : 'vi';
                document.documentElement.setAttribute('data-svc-lang', lang);
                document.documentElement.setAttribute('lang', lang);
            } catch (e) {
                document.documentElement.setAttribute('data-svc-lang', 'vi');
            }
        })();
        </script>
    </head>
    <body>
        <header class="svc-header">
            <div class="svc-container svc-header-inner">
                <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-logo" title="Starlight View Cinema">
                    <img src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg"
                         alt="SVCinema" class="svc-logo-img">
                    <span class="svc-logo-wordmark">SVCinema</span>
                </a>

                <form class="svc-search-form" action="${pageContext.request.contextPath}/movies" method="get">
                    <input type="text" name="q" maxlength="100" value="<c:out value='${param.q}'/>"
                           placeholder="Tìm kiếm tên phim..."
                           data-i18n-placeholder="nav.searchPlaceholder">
                    <button type="submit" aria-label="Search">
                        <i class="ti ti-search"></i>
                    </button>
                </form>

                <nav class="svc-nav">
                    <div class="svc-nav-item">
                        <a href="javascript:void(0)" class="svc-nav-trigger">
                            <span data-i18n="nav.movies">Phim</span>
                            <i class="ti ti-chevron-down" style="font-size: 0.85rem;"></i>
                        </a>
                        <div class="svc-dropdown-box">
                            <a href="${pageContext.request.contextPath}/movies" class="svc-dropdown-link">
                                <i class="ti ti-list-details"></i>
                                <span data-i18n="nav.allMovies">Danh Sách Phim</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING" class="svc-dropdown-link">
                                <i class="ti ti-movie"></i>
                                <span data-i18n="nav.nowShowing">Phim Đang Chiếu</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/movies?status=COMING_SOON" class="svc-dropdown-link">
                                <i class="ti ti-calendar-star"></i>
                                <span data-i18n="nav.comingSoon">Phim Sắp Chiếu</span>
                            </a>
                        </div>
                    </div>

                    <div class="svc-nav-item">
                        <a href="javascript:void(0)" class="svc-nav-trigger">
                            <span data-i18n="nav.theaters">Rạp SVC</span>
                            <i class="ti ti-chevron-down" style="font-size: 0.85rem;"></i>
                        </a>
                        <div class="svc-dropdown-box">
                            <a href="${pageContext.request.contextPath}/theaters" class="svc-dropdown-link">
                                <i class="ti ti-building-store"></i>
                                <span data-i18n="nav.allTheaters">Tất Cả Các Rạp</span>
                            </a>
                        </div>
                    </div>

                    <div class="svc-nav-item">
                        <a href="${pageContext.request.contextPath}/combos" class="svc-nav-trigger">
                            <span data-i18n="nav.combos">Bắp Nước</span>
                        </a>
                    </div>

                    <div class="svc-nav-item">
                        <a href="javascript:void(0)" class="svc-nav-trigger">
                            <span data-i18n="nav.more">Xem Thêm</span>
                            <i class="ti ti-chevron-down" style="font-size: 0.85rem;"></i>
                        </a>
                        <div class="svc-dropdown-box">
                            <a href="${pageContext.request.contextPath}/info?page=about" class="svc-dropdown-link">
                                <i class="ti ti-info-circle"></i>
                                <span data-i18n="nav.aboutSvc">Giới Thiệu SVC</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/info?page=theater-rules" class="svc-dropdown-link">
                                <i class="ti ti-shield-check"></i>
                                <span data-i18n="nav.svcRule">SVC Rule</span>
                            </a>
                        </div>
                    </div>
                </nav>

                <div class="svc-header-actions">
                    <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING" class="svc-buy-ticket-btn">
                        <i class="ti ti-ticket" style="font-size: 1.1rem;"></i>
                        <span data-i18n="nav.buyTicket">Mua Vé Ngay</span>
                    </a>

                    <div class="svc-lang-toggle" role="group" aria-label="Language">
                        <button type="button" class="svc-lang-btn" data-lang="vi">VI</button>
                        <button type="button" class="svc-lang-btn" data-lang="en">EN</button>
                    </div>

                    <c:choose>
                        <c:when test="${not empty sessionScope.currentUser}">
                            <div class="svc-user-menu" id="svcUserMenu">
                                <button type="button" class="svc-member-btn" id="svcUserMenuTrigger">
                                    <i class="ti ti-user-check"></i>
                                    <span><c:out value="${sessionScope.currentUser.fullName}"/></span>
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
                                    <a href="${pageContext.request.contextPath}/account?tab=tickets" class="svc-user-nav-link">
                                        <i class="ti ti-ticket"></i>
                                        <span data-i18n="nav.myTickets">Vé Của Tôi</span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/account?tab=watchlist" class="svc-user-nav-link">
                                        <i class="ti ti-heart"></i>
                                        <span data-i18n="nav.watchlist">Phim Quan Tâm</span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/account?tab=transactions" class="svc-user-nav-link">
                                        <i class="ti ti-receipt"></i>
                                        <span data-i18n="nav.transactionHistory">Lịch Sử Giao Dịch</span>
                                    </a>
                                    <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
                                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="svc-user-nav-link">
                                            <i class="ti ti-layout-dashboard"></i>
                                            <span>Tổng Quan</span>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/users" class="svc-user-nav-link">
                                            <i class="ti ti-users"></i>
                                            <span>Quản Lý Người Dùng</span>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/bookings" class="svc-user-nav-link">
                                            <i class="ti ti-ticket"></i>
                                            <span>Quản Lý Đơn Vé</span>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/rooms" class="svc-user-nav-link">
                                            <i class="ti ti-armchair"></i>
                                            <span>Quản Lý Phòng Chiếu</span>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/showtimes" class="svc-user-nav-link">
                                            <i class="ti ti-calendar-event"></i>
                                            <span>Quản Lý Suất Chiếu</span>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/settings" class="svc-user-nav-link">
                                            <i class="ti ti-settings"></i>
                                            <span>Cài Đặt Hệ Thống</span>
                                        </a>
                                    </c:if>
                                    <button type="button" class="svc-logout-btn" id="svcLogoutBtn">
                                        <i class="ti ti-logout"></i>
                                        <span data-i18n="nav.logout">Đăng xuất</span>
                                    </button>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <button type="button" class="svc-member-btn" data-open-auth="login">
                                <i class="ti ti-user"></i>
                                <span data-i18n="nav.member">Thành viên</span>
                            </button>
                        </c:otherwise>
                    </c:choose>

                    <button type="button" class="svc-mobile-menu-btn" id="svcMobileMenuBtn"
                            aria-label="Open menu" aria-expanded="false" aria-controls="svcMobileDrawer">
                        <i class="ti ti-menu-2"></i>
                    </button>
                </div>
            </div>
        </header>

        <div class="svc-mobile-backdrop" id="svcMobileBackdrop" aria-hidden="true"></div>
        <aside class="svc-mobile-drawer" id="svcMobileDrawer" aria-hidden="true" aria-label="Mobile Navigation">
            <div class="svc-mobile-drawer-head">
                <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-logo" title="Starlight View Cinema">
                    <img src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg" alt="SVCinema" class="svc-logo-img">
                    <span class="svc-logo-wordmark">SVCinema</span>
                </a>
                <button type="button" class="svc-mobile-close-btn" id="svcMobileCloseBtn" aria-label="Close menu">
                    <i class="ti ti-x"></i>
                </button>
            </div>

            <form class="svc-mobile-search" action="${pageContext.request.contextPath}/movies" method="get">
                <input type="text" name="q" maxlength="100" value="<c:out value='${param.q}'/>"
                       placeholder="Tìm kiếm tên phim..."
                       data-i18n-placeholder="nav.searchPlaceholder">
                <button type="submit" aria-label="Search">
                    <i class="ti ti-search"></i>
                </button>
            </form>

            <nav class="svc-mobile-nav">
                <div class="svc-mobile-acc open">
                    <button type="button" class="svc-mobile-acc-trigger">
                        <span data-i18n="nav.movies">Phim</span>
                        <i class="ti ti-chevron-down"></i>
                    </button>
                    <div class="svc-mobile-acc-body">
                        <a href="${pageContext.request.contextPath}/movies" class="svc-mobile-link">
                            <i class="ti ti-list-details"></i>
                            <span data-i18n="nav.allMovies">Danh Sách Phim</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING" class="svc-mobile-link">
                            <i class="ti ti-movie"></i>
                            <span data-i18n="nav.nowShowing">Phim Đang Chiếu</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/movies?status=COMING_SOON" class="svc-mobile-link">
                            <i class="ti ti-calendar-star"></i>
                            <span data-i18n="nav.comingSoon">Phim Sắp Chiếu</span>
                        </a>
                    </div>
                </div>

                <div class="svc-mobile-acc">
                    <button type="button" class="svc-mobile-acc-trigger">
                        <span data-i18n="nav.theaters">Rạp SVC</span>
                        <i class="ti ti-chevron-down"></i>
                    </button>
                    <div class="svc-mobile-acc-body">
                        <a href="${pageContext.request.contextPath}/theaters" class="svc-mobile-link">
                            <i class="ti ti-building-store"></i>
                            <span data-i18n="nav.allTheaters">Tất Cả Các Rạp</span>
                        </a>
                    </div>
                </div>

                <div class="svc-mobile-acc">
                    <a href="${pageContext.request.contextPath}/combos" class="svc-mobile-acc-trigger svc-mobile-direct-link">
                        <span data-i18n="nav.combos">Bắp Nước</span>
                        <i class="ti ti-cup"></i>
                    </a>
                </div>

                <div class="svc-mobile-acc">
                    <button type="button" class="svc-mobile-acc-trigger">
                        <span data-i18n="nav.more">Xem Thêm</span>
                        <i class="ti ti-chevron-down"></i>
                    </button>
                    <div class="svc-mobile-acc-body">
                        <a href="${pageContext.request.contextPath}/info?page=about" class="svc-mobile-link">
                            <i class="ti ti-info-circle"></i>
                            <span data-i18n="nav.aboutSvc">Giới Thiệu SVC</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/info?page=theater-rules" class="svc-mobile-link">
                            <i class="ti ti-shield-check"></i>
                            <span data-i18n="nav.svcRule">SVC Rule</span>
                        </a>
                    </div>
                </div>
            </nav>

            <div class="svc-mobile-drawer-foot">
                <a href="${pageContext.request.contextPath}/movies?status=NOW_SHOWING" class="svc-buy-ticket-btn svc-mobile-cta">
                    <i class="ti ti-ticket"></i>
                    <span data-i18n="nav.buyTicket">Mua Vé Ngay</span>
                </a>

                <div class="svc-mobile-lang-row">
                    <div class="svc-lang-toggle" role="group" aria-label="Language">
                        <button type="button" class="svc-lang-btn" data-lang="vi">VI</button>
                        <button type="button" class="svc-lang-btn" data-lang="en">EN</button>
                    </div>
                </div>

                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <div class="svc-mobile-user-card">
                            <div class="svc-mobile-user-head">
                                <strong><c:out value="${sessionScope.currentUser.fullName}"/></strong>
                                <span class="svc-mobile-role-badge"><c:out value="${sessionScope.currentUser.role}"/></span>
                            </div>
                            <a href="${pageContext.request.contextPath}/account?tab=profile" class="svc-mobile-link">
                                <i class="ti ti-id"></i>
                                <span data-i18n="nav.accountInfo">Thông Tin Tài Khoản</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/account?tab=tickets" class="svc-mobile-link">
                                <i class="ti ti-ticket"></i>
                                <span data-i18n="nav.myTickets">Vé Của Tôi</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/account?tab=watchlist" class="svc-mobile-link">
                                <i class="ti ti-heart"></i>
                                <span data-i18n="nav.watchlist">Phim Quan Tâm</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/account?tab=transactions" class="svc-mobile-link">
                                <i class="ti ti-receipt"></i>
                                <span data-i18n="nav.transactionHistory">Lịch Sử Giao Dịch</span>
                            </a>
                            <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
                                <a href="${pageContext.request.contextPath}/admin/dashboard" class="svc-mobile-link">
                                    <i class="ti ti-layout-dashboard"></i>
                                    <span>Tổng Quan</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/users" class="svc-mobile-link">
                                    <i class="ti ti-users"></i>
                                    <span>Quản Lý Người Dùng</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/bookings" class="svc-mobile-link">
                                    <i class="ti ti-ticket"></i>
                                    <span>Quản Lý Đơn Vé</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/rooms" class="svc-mobile-link">
                                    <i class="ti ti-armchair"></i>
                                    <span>Quản Lý Phòng Chiếu</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/showtimes" class="svc-mobile-link">
                                    <i class="ti ti-calendar-event"></i>
                                    <span>Quản Lý Suất Chiếu</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/settings" class="svc-mobile-link">
                                    <i class="ti ti-settings"></i>
                                    <span>Cài Đặt Hệ Thống</span>
                                </a>
                            </c:if>
                            <button type="button" class="svc-logout-btn svc-mobile-logout-btn" id="svcMobileLogoutBtn">
                                <i class="ti ti-logout"></i>
                                <span data-i18n="nav.logout">Đăng xuất</span>
                            </button>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <button type="button" class="svc-member-btn svc-mobile-login-btn" data-open-auth="login">
                            <i class="ti ti-user"></i>
                            <span data-i18n="nav.member">Thành viên</span>
                        </button>
                    </c:otherwise>
                </c:choose>
            </div>
        </aside>