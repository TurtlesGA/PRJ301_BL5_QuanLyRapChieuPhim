<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <div class="svc-info-layout">
            <!-- LEFT SIDEBAR -->
            <aside class="svc-info-sidebar" aria-label="Member Account Navigation">
                <div class="svc-info-sidebar-header">
                    <div data-i18n="account.memberPortal">THÀNH VIÊN SVC</div>
                    <div class="svc-account-role-tag"><c:out value="${accountUser.role}"/></div>
                </div>
                <nav class="svc-info-nav">
                    <a href="${pageContext.request.contextPath}/account?tab=profile"
                       class="svc-info-nav-link ${activeAccountTab == 'profile' ? 'active' : ''}"
                       data-i18n="nav.accountInfo">Thông Tin Tài Khoản</a>
                    <a href="${pageContext.request.contextPath}/account?tab=tickets"
                       class="svc-info-nav-link ${activeAccountTab == 'tickets' ? 'active' : ''}"
                       data-i18n="nav.myTickets">Vé Của Tôi</a>
                    <a href="${pageContext.request.contextPath}/account?tab=watchlist"
                       class="svc-info-nav-link ${activeAccountTab == 'watchlist' ? 'active' : ''}"
                       data-i18n="nav.watchlist">Phim Quan Tâm</a>
                    <a href="${pageContext.request.contextPath}/account?tab=transactions"
                       class="svc-info-nav-link ${activeAccountTab == 'transactions' ? 'active' : ''}"
                       data-i18n="nav.transactionHistory">Lịch Sử Giao Dịch</a>
                </nav>
            </aside>

            <!-- RIGHT CONTENT -->
            <section class="svc-info-article">
                <c:choose>
                    <c:when test="${activeAccountTab == 'tickets'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">MY TICKETS</span>
                            <h1 class="svc-info-title" data-i18n="tickets.pageTitle">Lịch Sử Đặt Vé Của Bạn</h1>
                        </header>

                        <div class="svc-tx-filters">
                            <a href="${pageContext.request.contextPath}/account?tab=tickets&status=ALL&page=1"
                               class="svc-tx-filter-btn ${ticketStatus == 'ALL' ? 'active' : ''}"
                               style="text-decoration: none;" data-i18n="tickets.filterAll">Tất cả</a>
                            <a href="${pageContext.request.contextPath}/account?tab=tickets&status=PENDING&page=1"
                               class="svc-tx-filter-btn ${ticketStatus == 'PENDING' ? 'active' : ''}"
                               style="text-decoration: none;">
                                <span data-i18n="tickets.filterPending">Chờ thanh toán</span>
                                <c:if test="${pendingTicketCount > 0}">
                                    <span class="svc-pending-pill">${pendingTicketCount}</span>
                                </c:if>
                            </a>
                            <a href="${pageContext.request.contextPath}/account?tab=tickets&status=PAID&page=1"
                               class="svc-tx-filter-btn ${ticketStatus == 'PAID' ? 'active' : ''}"
                               style="text-decoration: none;" data-i18n="tickets.filterPaid">Đã thanh toán</a>
                            <a href="${pageContext.request.contextPath}/account?tab=tickets&status=CANCELLED&page=1"
                               class="svc-tx-filter-btn ${ticketStatus == 'CANCELLED' ? 'active' : ''}"
                               style="text-decoration: none;" data-i18n="tickets.filterCancelled">Đã hủy</a>
                        </div>

                        <c:choose>
                            <c:when test="${empty myBookings and empty myComboOrders}">
                                <div class="svc-tx-empty">
                                    <i class="ti ti-ticket-off" style="font-size: 2.2rem; color: var(--svc-muted);"></i>
                                    <h3 data-i18n="tickets.emptyTitle">Bạn chưa có vé nào</h3>
                                    <p data-i18n="tickets.emptyDesc">Các vé bạn đặt hoặc đang chờ thanh toán sẽ hiển thị tại đây.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:if test="${not empty myBookings}">
                                <div class="svc-ticket-grid">
                                    <c:forEach var="bk" items="${myBookings}">
                                        <article class="svc-ticket-card">
                                            <div class="svc-ticket-card-head">
                                                <span class="svc-ticket-code">#<c:out value="${bk.bookingCode}"/></span>
                                                <div class="svc-ticket-head-actions">
                                                    <c:choose>
                                                        <c:when test="${bk.paymentStatus == 'PENDING'}">
                                                            <span class="svc-tx-status svc-tx-status--pending">
                                                                <span data-i18n="tickets.statusPending">Chờ thanh toán</span>
                                                                <span class="svc-ticket-timer" data-pending-expires="${bk.expiresAtMs}">--:--</span>
                                                            </span>
                                                            <a href="${pageContext.request.contextPath}/booking/qr?code=${bk.bookingCode}"
                                                               class="svc-ticket-pay-btn" data-i18n="tickets.payBtn">Thanh Toán</a>
                                                            <form action="${pageContext.request.contextPath}/booking/cancel" method="post"
                                                                  class="svc-cancel-ticket-form" data-booking-code="<c:out value='${bk.bookingCode}'/>">
                                                                <input type="hidden" name="bookingCode" value="<c:out value='${bk.bookingCode}'/>">
                                                                <input type="hidden" name="redirect" value="tickets">
                                                                <input type="hidden" name="page" value="${ticketPage}">
                                                                <button type="submit" class="svc-ticket-cancel-btn" data-i18n="tickets.cancelBtn">Hủy Vé</button>
                                                            </form>
                                                        </c:when>
                                                        <c:when test="${bk.paymentStatus == 'PAID'}">
                                                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="tickets.statusPaid">Đã thanh toán</span>
                                                            <a href="${pageContext.request.contextPath}/booking/ticket-pdf?code=${bk.bookingCode}"
                                                               target="_blank" class="svc-ticket-pdf-btn" data-i18n="booking.downloadPdfBtn">Tải vé PDF</a>
                                                            <c:if test="${bk.cancellable}">
                                                                <form action="${pageContext.request.contextPath}/booking/cancel" method="post"
                                                                      class="svc-cancel-ticket-form" data-booking-code="<c:out value='${bk.bookingCode}'/>">
                                                                    <input type="hidden" name="bookingCode" value="<c:out value='${bk.bookingCode}'/>">
                                                                    <input type="hidden" name="redirect" value="tickets">
                                                                    <input type="hidden" name="page" value="${ticketPage}">
                                                                    <button type="submit" class="svc-ticket-cancel-btn" data-i18n="tickets.cancelBtn">Hủy Vé</button>
                                                                </form>
                                                            </c:if>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="tickets.statusCancelled">Đã hủy</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>

                                            <div class="svc-ticket-card-body">
                                                <h3 class="svc-ticket-movie svc-movie-title"
                                                    data-title-vi="<c:out value='${bk.movieTitle}'/>"
                                                    data-title-en="<c:out value='${bk.movieEnTitle}'/>">
                                                    <c:out value="${bk.movieTitle}"/>
                                                </h3>

                                                <div class="svc-ticket-meta-row">
                                                    <i class="ti ti-door"></i>
                                                    <span class="svc-room-name"><c:out value="${bk.roomName}"/></span>
                                                </div>

                                                <div class="svc-ticket-meta-row">
                                                    <i class="ti ti-calendar-event"></i>
                                                    <span data-i18n="tickets.showtimePrefix">Suất chiếu:</span>
                                                    <strong><c:out value="${bk.formattedStartTime}"/> - <fmt:formatDate value="${bk.showDate}" pattern="dd/MM/yyyy"/></strong>
                                                </div>

                                                <div class="svc-ticket-meta-row svc-ticket-seats-row">
                                                    <i class="ti ti-armchair"></i>
                                                    <span data-i18n="${bk.ticketCount == 1 ? 'tickets.seatPrefix' : 'tickets.seatsPrefix'}">Ghế:</span>
                                                    <div class="svc-ticket-seat-chips">
                                                        <c:forEach var="seatCode" items="${bk.seatList}">
                                                            <span class="svc-seat-chip"><c:out value="${seatCode}"/></span>
                                                        </c:forEach>
                                                    </div>
                                                </div>

                                                <c:if test="${not empty bk.comboSummary}">
                                                    <div class="svc-ticket-meta-row">
                                                        <i class="ti ti-cup"></i>
                                                        <span><c:out value="${bk.comboSummary}"/></span>
                                                    </div>
                                                </c:if>

                                                <div class="svc-ticket-total-row">
                                                    <span data-i18n="tickets.totalLabel">Tổng tiền:</span>
                                                    <strong class="svc-ticket-price">
                                                        <fmt:formatNumber value="${bk.totalAmount}" type="number" groupingUsed="true"/>đ
                                                    </strong>
                                                </div>
                                            </div>

                                            <div class="svc-ticket-card-foot">
                                                <span data-i18n="tickets.bookedAtPrefix">Đặt lúc:</span>
                                                <span><fmt:formatDate value="${bk.bookingTime}" pattern="dd/MM/yyyy HH:mm"/></span>
                                            </div>
                                        </article>
                                    </c:forEach>
                                </div>

                                <c:if test="${ticketTotalPages > 1}">
                                    <nav class="svc-pagination" aria-label="Tickets pagination">
                                        <a href="${pageContext.request.contextPath}/account?tab=tickets&status=${ticketStatus}&page=1"
                                           class="svc-page-edge ${ticketPage <= 1 ? 'disabled' : ''}"
                                           data-i18n="tickets.pageFirst">Đầu</a>
                                        <c:if test="${ticketStartPage > 1}">
                                            <span class="svc-page-ellipsis">...</span>
                                        </c:if>
                                        <c:forEach var="p" begin="${ticketStartPage}" end="${ticketEndPage}">
                                            <a href="${pageContext.request.contextPath}/account?tab=tickets&status=${ticketStatus}&page=${p}"
                                               class="svc-page-num ${p == ticketPage ? 'active' : ''}">${p}</a>
                                        </c:forEach>
                                        <c:if test="${ticketEndPage < ticketTotalPages}">
                                            <span class="svc-page-ellipsis">...</span>
                                        </c:if>
                                        <a href="${pageContext.request.contextPath}/account?tab=tickets&status=${ticketStatus}&page=${ticketTotalPages}"
                                           class="svc-page-edge ${ticketPage >= ticketTotalPages ? 'disabled' : ''}"
                                           data-i18n="tickets.pageLast">Cuối</a>
                                    </nav>
                                </c:if>
                                </c:if>

                                <c:if test="${not empty myComboOrders}">
                                    <h2 class="svc-combo-orders-heading" data-i18n="combos.myComboOrdersTitle">Đơn Bắp Nước Riêng</h2>
                                    <div class="svc-ticket-grid">
                                        <c:forEach var="co" items="${myComboOrders}">
                                            <article class="svc-ticket-card">
                                                <div class="svc-ticket-card-head">
                                                    <span class="svc-ticket-code">#<c:out value="${co.orderCode}"/></span>
                                                    <div class="svc-ticket-head-actions">
                                                        <c:choose>
                                                            <c:when test="${co.paymentStatus == 'PENDING'}">
                                                                <span class="svc-tx-status svc-tx-status--pending">
                                                                    <span data-i18n="tickets.statusPending">Chờ thanh toán</span>
                                                                    <span class="svc-ticket-timer" data-pending-expires="${co.expiresAtMs}">--:--</span>
                                                                </span>
                                                                <a href="${pageContext.request.contextPath}/combos/qr?code=${co.orderCode}"
                                                                   class="svc-ticket-pay-btn" data-i18n="tickets.payBtn">Thanh Toán</a>
                                                                <form action="${pageContext.request.contextPath}/combos/cancel" method="post"
                                                                      class="svc-cancel-ticket-form" data-booking-code="<c:out value='${co.orderCode}'/>">
                                                                    <input type="hidden" name="orderCode" value="<c:out value='${co.orderCode}'/>">
                                                                    <input type="hidden" name="redirect" value="tickets">
                                                                    <button type="submit" class="svc-ticket-cancel-btn" data-i18n="combos.cancelOrderBtn">Hủy Đơn</button>
                                                                </form>
                                                            </c:when>
                                                            <c:when test="${co.paymentStatus == 'PAID'}">
                                                                <span class="svc-tx-status svc-tx-status--paid" data-i18n="tickets.statusPaid">Đã thanh toán</span>
                                                                <a href="${pageContext.request.contextPath}/combos/pdf?code=${co.orderCode}"
                                                                   target="_blank" class="svc-ticket-pdf-btn" data-i18n="combos.downloadPdfBtn">Tải phiếu PDF</a>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="tickets.statusCancelled">Đã hủy</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </div>
                                                <div class="svc-ticket-card-body">
                                                    <h3 class="svc-ticket-movie svc-movie-title"
                                                        data-title-vi="<c:out value='${co.itemSummary}'/>"
                                                        data-title-en="<c:out value='${co.itemSummaryEn}'/>">
                                                        <c:out value="${co.itemSummary}"/>
                                                    </h3>
                                                    <div class="svc-ticket-meta-row">
                                                        <i class="ti ti-building-store"></i>
                                                        <span class="svc-room-name">Quầy Bắp Nước SVC</span>
                                                    </div>
                                                    <div class="svc-ticket-total-row">
                                                        <span data-i18n="tickets.totalLabel">Tổng tiền:</span>
                                                        <strong class="svc-ticket-price">
                                                            <fmt:formatNumber value="${co.totalAmount}" type="number" groupingUsed="true"/>đ
                                                        </strong>
                                                    </div>
                                                </div>
                                                <div class="svc-ticket-card-foot">
                                                    <span data-i18n="tickets.bookedAtPrefix">Đặt lúc:</span>
                                                    <span><fmt:formatDate value="${co.createdAt}" pattern="dd/MM/yyyy HH:mm"/></span>
                                                </div>
                                            </article>
                                        </c:forEach>
                                    </div>
                                </c:if>
                            </c:otherwise>
                        </c:choose>
                    </c:when>

                    <c:when test="${activeAccountTab == 'watchlist'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">MY WATCHLIST</span>
                            <h1 class="svc-info-title" data-i18n="watchlist.pageTitle">Phim Quan Tâm &amp; Nhắc Lịch Chiếu</h1>
                        </header>

                        <c:choose>
                            <c:when test="${empty watchlistMovies}">
                                <div class="svc-tx-empty">
                                    <i class="ti ti-heart-off" style="font-size: 2.2rem; color: var(--svc-muted);"></i>
                                    <h3 data-i18n="watchlist.emptyTitle">Chưa có phim quan tâm</h3>
                                    <p data-i18n="watchlist.emptyDesc">Bấm biểu tượng trái tim ở các phim sắp chiếu hoặc đang chiếu để lưu vào danh sách nhắc lịch.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="svc-movie-grid svc-watchlist-grid">
                                    <c:forEach var="wm" items="${watchlistMovies}">
                                        <article class="svc-movie-card">
                                            <div class="svc-poster-wrap">
                                                <img src="<c:out value='${wm.posterUrl}'/>" alt="<c:out value='${wm.title}'/>" loading="lazy">
                                                <span class="svc-age-pill"><c:out value="${wm.ageRating}"/></span>
                                                <button type="button" class="svc-watchlist-btn is-saved"
                                                        data-movie-id="${wm.movieId}" data-remove-card="true" aria-pressed="true">
                                                    <span class="svc-heart-icon" aria-hidden="true">&#9829;</span>
                                                </button>
                                                <c:if test="${wm.status == 'COMING_SOON'}">
                                                    <div class="svc-countdown-band" data-release-date="<c:out value='${wm.releaseDate}'/>">
                                                        <div class="svc-countdown-digits">00 : 00 : 00 : 00</div>
                                                        <div class="svc-countdown-units" data-i18n="home.countdownUnits">Ngày : Giờ : Phút : Giây</div>
                                                    </div>
                                                </c:if>
                                            </div>
                                            <div class="svc-movie-body">
                                                <h3 class="svc-movie-title"
                                                    data-title-vi="<c:out value='${wm.title}'/>"
                                                    data-title-en="<c:out value='${wm.enTitle}'/>"><c:out value="${wm.title}"/></h3>
                                                <div class="svc-movie-meta">
                                                    <span data-i18n="home.releaseLabel">Khởi chiếu:</span>
                                                    <strong style="color: var(--svc-gold);"><fmt:formatDate value="${wm.releaseDate}" pattern="dd/MM/yyyy"/></strong>
                                                </div>
                                                <div class="svc-card-actions">
                                                    <a href="${pageContext.request.contextPath}/movie-detail?id=${wm.movieId}" class="svc-card-box-btn" data-i18n="home.viewDetail">Xem Chi Tiết</a>
                                                </div>
                                            </div>
                                        </article>
                                    </c:forEach>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </c:when>

                    <c:when test="${activeAccountTab == 'transactions'}">
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">SVC TRANSACTIONS</span>
                            <h1 class="svc-info-title" data-i18n="nav.transactionHistory">Lịch Sử Giao Dịch</h1>
                        </header>

                        <div class="svc-tx-filters">
                            <a href="${pageContext.request.contextPath}/account?tab=transactions&cat=ALL&page=1"
                               class="svc-tx-filter-btn ${txCategory == 'ALL' ? 'active' : ''}"
                               style="text-decoration: none;" data-i18n="account.filterAll">Tất cả</a>
                            <a href="${pageContext.request.contextPath}/account?tab=transactions&cat=TICKET&page=1"
                               class="svc-tx-filter-btn ${txCategory == 'TICKET' ? 'active' : ''}"
                               style="text-decoration: none;" data-i18n="account.filterTicket">Vé Xem Phim</a>
                            <a href="${pageContext.request.contextPath}/account?tab=transactions&cat=FNB&page=1"
                               class="svc-tx-filter-btn ${txCategory == 'FNB' ? 'active' : ''}"
                               style="text-decoration: none;" data-i18n="account.filterFnb">F&amp;B / Combo</a>
                        </div>

                        <c:choose>
                            <c:when test="${empty transactions}">
                                <div class="svc-tx-empty">
                                    <i class="ti ti-receipt-off" style="font-size: 2.2rem; color: var(--svc-muted);"></i>
                                    <h3 data-i18n="account.txEmptyTitle">Chưa có giao dịch nào</h3>
                                    <p data-i18n="account.txEmptyDesc">Lịch sử mua vé xem phim và bắp nước F&amp;B của bạn sẽ hiển thị tại đây.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="svc-tx-table-wrap">
                                    <table class="svc-tx-table">
                                        <thead>
                                            <tr>
                                                <th data-i18n="account.colCode">Mã GD</th>
                                                <th data-i18n="account.colCategory">Loại</th>
                                                <th data-i18n="account.colItem">Nội dung</th>
                                                <th data-i18n="account.colDate">Thời gian</th>
                                                <th data-i18n="account.colTotal">Tổng tiền</th>
                                                <th data-i18n="account.colStatus">Trạng thái</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="tx" items="${transactions}">
                                                <tr data-tx-cat="${tx.category}">
                                                    <td><strong><c:out value="${tx.bookingCode}"/></strong></td>
                                                    <td><span class="svc-tx-cat-badge"><c:out value="${tx.category}"/></span></td>
                                                    <td>
                                                        <strong class="svc-movie-title"
                                                                data-title-vi="<c:out value='${tx.itemTitle}'/>"
                                                                data-title-en="<c:out value='${tx.itemEnTitle}'/>"><c:out value="${tx.itemTitle}"/></strong>
                                                        <c:if test="${not empty tx.roomName}">
                                                            <div style="color: var(--svc-muted); font-size: 0.78rem;">
                                                                <span class="svc-room-name"><c:out value="${tx.roomName}"/></span>
                                                                <c:if test="${not empty tx.showDate}">
                                                                    · <c:out value="${tx.formattedStartTime}"/> - <fmt:formatDate value="${tx.showDate}" pattern="dd/MM/yyyy"/>
                                                                </c:if>
                                                            </div>
                                                        </c:if>
                                                        <c:if test="${not empty tx.seatLabels}">
                                                            <div style="color: #e5e7eb; font-size: 0.78rem;">
                                                                <span data-i18n="${tx.seatLabels.contains(',') ? 'tickets.seatsPrefix' : 'tickets.seatPrefix'}">Ghế:</span>
                                                                <strong><c:out value="${tx.seatLabels}"/></strong>
                                                                <c:if test="${not empty tx.paymentMethod}"> · <c:out value="${tx.paymentMethod}"/></c:if>
                                                            </div>
                                                        </c:if>
                                                    </td>
                                                    <td><fmt:formatDate value="${tx.bookingTime}" pattern="HH:mm - dd/MM/yyyy"/></td>
                                                    <td style="color: var(--svc-gold); font-weight: 700;">
                                                        <fmt:formatNumber value="${tx.totalAmount}" type="number" groupingUsed="true"/>đ
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${tx.paymentStatus == 'PAID'}">
                                                                <span class="svc-tx-status svc-tx-status--paid" data-i18n="account.statusPaid">Thành công</span>
                                                                <c:if test="${tx.bookingCode.startsWith('FNB')}">
                                                                    <div style="margin-top: 6px;">
                                                                        <a href="${pageContext.request.contextPath}/combos/pdf?code=${tx.bookingCode}"
                                                                           target="_blank" class="svc-tx-pdf-link" data-i18n="combos.pdfLinkShort">Tải phiếu PDF</a>
                                                                    </div>
                                                                </c:if>
                                                            </c:when>
                                                            <c:when test="${tx.paymentStatus == 'CANCELLED'}">
                                                                <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="account.statusCancelled">Đã hủy</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="svc-tx-status svc-tx-status--pending">
                                                                    <span data-i18n="account.statusPending">Chờ thanh toán</span>
                                                                    <span class="svc-ticket-timer" data-pending-expires="${tx.expiresAtMs}">--:--</span>
                                                                </span>
                                                                <div class="svc-tx-pending-actions">
                                                                    <c:choose>
                                                                        <c:when test="${tx.bookingCode.startsWith('FNB')}">
                                                                            <a href="${pageContext.request.contextPath}/combos/qr?code=${tx.bookingCode}"
                                                                               class="svc-tx-pay-link" data-i18n="tickets.payNowLink">Thanh toán ngay</a>
                                                                            <form action="${pageContext.request.contextPath}/combos/cancel" method="post"
                                                                                  class="svc-cancel-ticket-form" data-booking-code="<c:out value='${tx.bookingCode}'/>" style="display:inline;">
                                                                                <input type="hidden" name="orderCode" value="<c:out value='${tx.bookingCode}'/>">
                                                                                <input type="hidden" name="redirect" value="transactions">
                                                                                <button type="submit" class="svc-tx-cancel-link" data-i18n="combos.cancelOrderBtn">Hủy Đơn</button>
                                                                            </form>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <a href="${pageContext.request.contextPath}/booking/qr?code=${tx.bookingCode}"
                                                                               class="svc-tx-pay-link" data-i18n="tickets.payNowLink">Thanh toán ngay</a>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>

                                <div class="svc-tx-mobile-list">
                                    <c:forEach var="tx" items="${transactions}">
                                        <article class="svc-tx-card" data-tx-cat="${tx.category}">
                                            <div class="svc-tx-card-head">
                                                <div class="svc-tx-card-id">
                                                    <i class="ti ${tx.category == 'FNB' ? 'ti-cup' : 'ti-ticket'}"></i>
                                                    <strong>#<c:out value="${tx.bookingCode}"/></strong>
                                                    <span class="svc-tx-cat-badge"><c:out value="${tx.category}"/></span>
                                                </div>
                                                <div class="svc-tx-card-status">
                                                    <c:choose>
                                                        <c:when test="${tx.paymentStatus == 'PAID'}">
                                                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="account.statusPaid">Thành công</span>
                                                        </c:when>
                                                        <c:when test="${tx.paymentStatus == 'CANCELLED'}">
                                                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="account.statusCancelled">Đã hủy</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="svc-tx-status svc-tx-status--pending">
                                                                <span data-i18n="account.statusPending">Chờ thanh toán</span>
                                                                <span class="svc-ticket-timer" data-pending-expires="${tx.expiresAtMs}">--:--</span>
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>

                                            <div class="svc-tx-card-body">
                                                <h3 class="svc-tx-card-title svc-movie-title"
                                                    data-title-vi="<c:out value='${tx.itemTitle}'/>"
                                                    data-title-en="<c:out value='${tx.itemEnTitle}'/>"><c:out value="${tx.itemTitle}"/></h3>
                                                <c:if test="${not empty tx.roomName}">
                                                    <div class="svc-tx-card-meta">
                                                        <span class="svc-room-name"><c:out value="${tx.roomName}"/></span>
                                                        <c:if test="${not empty tx.showDate}">
                                                            · <c:out value="${tx.formattedStartTime}"/> - <fmt:formatDate value="${tx.showDate}" pattern="dd/MM/yyyy"/>
                                                        </c:if>
                                                    </div>
                                                </c:if>
                                                <c:if test="${not empty tx.seatLabels}">
                                                    <div class="svc-tx-card-meta svc-tx-card-seats">
                                                        <span data-i18n="${tx.seatLabels.contains(',') ? 'tickets.seatsPrefix' : 'tickets.seatPrefix'}">Ghế:</span>
                                                        <strong><c:out value="${tx.seatLabels}"/></strong>
                                                        <c:if test="${not empty tx.paymentMethod}"> · <c:out value="${tx.paymentMethod}"/></c:if>
                                                    </div>
                                                </c:if>
                                            </div>

                                            <div class="svc-tx-card-foot">
                                                <span class="svc-tx-card-date"><fmt:formatDate value="${tx.bookingTime}" pattern="HH:mm - dd/MM/yyyy"/></span>
                                                <strong class="svc-tx-card-price">
                                                    <fmt:formatNumber value="${tx.totalAmount}" type="number" groupingUsed="true"/>đ
                                                </strong>
                                            </div>

                                            <c:if test="${(tx.paymentStatus == 'PAID' and tx.bookingCode.startsWith('FNB')) or tx.paymentStatus == 'PENDING'}">
                                                <div class="svc-tx-card-actions">
                                                    <c:choose>
                                                        <c:when test="${tx.paymentStatus == 'PAID' and tx.bookingCode.startsWith('FNB')}">
                                                            <a href="${pageContext.request.contextPath}/combos/pdf?code=${tx.bookingCode}"
                                                               target="_blank" class="svc-tx-pdf-link" data-i18n="combos.pdfLinkShort">Tải phiếu PDF</a>
                                                        </c:when>
                                                        <c:when test="${tx.paymentStatus == 'PENDING'}">
                                                            <c:choose>
                                                                <c:when test="${tx.bookingCode.startsWith('FNB')}">
                                                                    <form action="${pageContext.request.contextPath}/combos/cancel" method="post"
                                                                          class="svc-cancel-ticket-form" data-booking-code="<c:out value='${tx.bookingCode}'/>">
                                                                        <input type="hidden" name="orderCode" value="<c:out value='${tx.bookingCode}'/>">
                                                                        <input type="hidden" name="redirect" value="transactions">
                                                                        <button type="submit" class="svc-tx-cancel-link" data-i18n="combos.cancelOrderBtn">Hủy Đơn</button>
                                                                    </form>
                                                                    <a href="${pageContext.request.contextPath}/combos/qr?code=${tx.bookingCode}"
                                                                       class="svc-tx-pay-link" data-i18n="tickets.payNowLink">Thanh toán ngay</a>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <a href="${pageContext.request.contextPath}/booking/qr?code=${tx.bookingCode}"
                                                                       class="svc-tx-pay-link" data-i18n="tickets.payNowLink">Thanh toán ngay</a>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </c:when>
                                                    </c:choose>
                                                </div>
                                            </c:if>
                                        </article>
                                    </c:forEach>
                                </div>

                                <c:if test="${txTotalPages > 1}">
                                    <nav class="svc-pagination" aria-label="Transactions pagination">
                                        <a href="${pageContext.request.contextPath}/account?tab=transactions&cat=${txCategory}&page=1"
                                           class="svc-page-edge ${txPage <= 1 ? 'disabled' : ''}"
                                           data-i18n="tickets.pageFirst">Đầu</a>
                                        <c:if test="${txStartPage > 1}">
                                            <span class="svc-page-ellipsis">...</span>
                                        </c:if>
                                        <c:forEach var="p" begin="${txStartPage}" end="${txEndPage}">
                                            <a href="${pageContext.request.contextPath}/account?tab=transactions&cat=${txCategory}&page=${p}"
                                               class="svc-page-num ${p == txPage ? 'active' : ''}">${p}</a>
                                        </c:forEach>
                                        <c:if test="${txEndPage < txTotalPages}">
                                            <span class="svc-page-ellipsis">...</span>
                                        </c:if>
                                        <a href="${pageContext.request.contextPath}/account?tab=transactions&cat=${txCategory}&page=${txTotalPages}"
                                           class="svc-page-edge ${txPage >= txTotalPages ? 'disabled' : ''}"
                                           data-i18n="tickets.pageLast">Cuối</a>
                                    </nav>
                                </c:if>
                            </c:otherwise>
                        </c:choose>
                    </c:when>

                    <c:otherwise>
                        <header class="svc-info-header">
                            <span class="svc-info-kicker">ACCOUNT PROFILE</span>
                            <h1 class="svc-info-title" data-i18n="nav.accountInfo">Thông Tin Tài Khoản</h1>
                        </header>

                        <div class="svc-auth-alert" id="svcProfileAlert"></div>

                        <form id="svcProfileForm" class="svc-account-form" novalidate>
                            <!-- Read-only: Username -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.username">Tên đăng nhập</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-static"><c:out value="${accountUser.username}"/></span>
                                </div>
                                <div class="svc-acc-action"></div>
                            </div>

                            <!-- Read-only: Role -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.role">Vai trò</div>
                                <div class="svc-acc-value">
                                    <span class="svc-role-pill"><c:out value="${accountUser.role}"/></span>
                                </div>
                                <div class="svc-acc-action"></div>
                            </div>

                            <!-- Editable Inline: Full Name -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.fullName">Họ và tên</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-display" id="svcDisplayFullName"><c:out value="${accountUser.fullName}"/></span>
                                    <input type="text" class="svc-acc-input" id="svcInputFullName" name="fullName"
                                           value="<c:out value='${accountUser.fullName}'/>" style="display: none;">
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcEditFullNameBtn" title="Chỉnh sửa Họ và tên">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Email Row (masked display, opens Change Email Modal) -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.email">Email</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-display" id="svcDisplayEmail"><c:out value="${accountUser.maskedEmail}"/></span>
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcOpenEmailModalBtn" title="Đổi Email">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Phone Row (masked display, opens Change Phone Modal) -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.phone">Số điện thoại</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-display" id="svcDisplayPhone">
                                        <c:choose>
                                            <c:when test="${not empty accountUser.phone}">
                                                <c:out value="${accountUser.maskedPhone}"/>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: var(--svc-muted);" data-i18n="account.notUpdated">Chưa cập nhật</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcOpenPhoneModalBtn" title="Đổi Số điện thoại">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <!-- Password Row (opens Change Password Modal, auto-logout on success) -->
                            <div class="svc-acc-row">
                                <div class="svc-acc-label" data-i18n="account.password">Mật khẩu</div>
                                <div class="svc-acc-value">
                                    <span class="svc-acc-static">••••••••</span>
                                </div>
                                <div class="svc-acc-action">
                                    <button type="button" class="svc-icon-edit-btn" id="svcOpenPwdModalBtn" title="Đổi mật khẩu">
                                        <i class="ti ti-edit"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="svc-acc-footer-bar" id="svcProfileSaveBar" style="display: none;">
                                <button type="submit" class="svc-acc-submit-btn" data-i18n="account.saveChanges">Lưu Thay Đổi</button>
                                <button type="button" class="svc-acc-cancel-btn" id="svcCancelEditBtn" data-i18n="account.cancel">Hủy</button>
                            </div>
                        </form>
                    </c:otherwise>
                </c:choose>
            </section>
        </div>
    </div>
</main>

<!-- CHANGE EMAIL MODAL (No logout) -->
<div class="svc-modal-backdrop" id="svcEmailModal" aria-hidden="true">
    <div class="svc-pwd-dialog" role="dialog" aria-modal="true">
        <button type="button" class="svc-modal-close svc-auth-close" id="svcEmailCloseBtn" aria-label="Close">
            <i class="ti ti-x"></i>
        </button>
        <h2 class="svc-auth-title" data-i18n="account.changeEmailTitle">Đổi Email</h2>
        <p class="svc-auth-sub" data-i18n="account.changeEmailSub">Nhập email hiện tại và email mới để cập nhật</p>

        <div class="svc-auth-alert" id="svcChangeEmailAlert"></div>

        <form id="svcChangeEmailForm" novalidate>
            <div class="svc-field">
                <label data-i18n="account.currentEmail">Email hiện tại</label>
                <input type="email" name="currentEmail" required
                       placeholder="Nhập email hiện tại" data-i18n-placeholder="account.currentEmailPh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.newEmail">Email mới</label>
                <input type="email" name="newEmail" required
                       placeholder="Nhập email mới" data-i18n-placeholder="account.newEmailPh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.confirmEmail">Xác nhận Email mới</label>
                <input type="email" name="confirmEmail" required
                       placeholder="Nhập lại email mới" data-i18n-placeholder="account.confirmEmailPh">
            </div>
            <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="account.confirmBtn">Xác nhận</button>
        </form>
    </div>
</div>

<!-- CHANGE PHONE MODAL (No logout) -->
<div class="svc-modal-backdrop" id="svcPhoneModal" aria-hidden="true">
    <div class="svc-pwd-dialog" role="dialog" aria-modal="true">
        <button type="button" class="svc-modal-close svc-auth-close" id="svcPhoneCloseBtn" aria-label="Close">
            <i class="ti ti-x"></i>
        </button>
        <h2 class="svc-auth-title" data-i18n="account.changePhoneTitle">Đổi Số Điện Thoại</h2>
        <p class="svc-auth-sub" data-i18n="account.changePhoneSub">Nhập số điện thoại hiện tại và số mới để cập nhật</p>

        <div class="svc-auth-alert" id="svcChangePhoneAlert"></div>

        <form id="svcChangePhoneForm" novalidate>
            <div class="svc-field">
                <label data-i18n="account.currentPhone">Số điện thoại hiện tại</label>
                <input type="text" name="currentPhone" required
                       placeholder="Nhập số điện thoại hiện tại" data-i18n-placeholder="account.currentPhonePh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.newPhone">Số điện thoại mới</label>
                <input type="text" name="newPhone" required
                       placeholder="Nhập số điện thoại mới (9-15 số)" data-i18n-placeholder="account.newPhonePh">
            </div>
            <div class="svc-field">
                <label data-i18n="account.confirmPhone">Xác nhận số điện thoại mới</label>
                <input type="text" name="confirmPhone" required
                       placeholder="Nhập lại số điện thoại mới" data-i18n-placeholder="account.confirmPhonePh">
            </div>
            <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="account.confirmBtn">Xác nhận</button>
        </form>
    </div>
</div>

<!-- PASSWORD CHANGE & FORGOT PASSWORD SUB-VIEW MODAL (Auto-logout on success, NO Back to Sign In) -->
<div class="svc-modal-backdrop" id="svcPasswordModal" aria-hidden="true">
    <div class="svc-pwd-dialog" role="dialog" aria-modal="true">
        <button type="button" class="svc-modal-close svc-auth-close" id="svcPwdCloseBtn" aria-label="Close">
            <i class="ti ti-x"></i>
        </button>

        <!-- PANE 1: CHANGE PASSWORD -->
        <div class="svc-pwd-pane" data-pwd-pane="change">
            <h2 class="svc-auth-title" data-i18n="account.changePassTitle">Đổi Mật Khẩu</h2>
            <p class="svc-auth-sub" data-i18n="account.changePassSub">Nhập mật khẩu hiện tại và mật khẩu mới để cập nhật</p>

            <div class="svc-auth-alert" id="svcChangePwdAlert"></div>

            <form id="svcChangePwdForm" novalidate>
                <div class="svc-field">
                    <label data-i18n="account.currentPass">Mật khẩu hiện tại</label>
                    <input type="password" name="currentPassword" required
                           placeholder="Nhập mật khẩu hiện tại" data-i18n-placeholder="account.currentPassPh">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.newPassLabel">Mật khẩu mới</label>
                    <input type="password" name="newPassword" required
                           placeholder="Tối thiểu 6 ký tự" data-i18n-placeholder="auth.newPassPlaceholder">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.confirmNewPassLabel">Xác nhận mật khẩu mới</label>
                    <input type="password" name="confirmPassword" required
                           placeholder="Nhập lại mật khẩu mới" data-i18n-placeholder="auth.confirmNewPassPlaceholder">
                </div>

                <div class="svc-pwd-dual-actions">
                    <button type="submit" class="svc-acc-submit-btn" data-i18n="account.confirmBtn">Xác nhận</button>
                    <button type="button" class="svc-acc-cancel-btn" id="svcGoForgotFromPwdBtn" data-i18n="auth.forgotLink">Quên mật khẩu?</button>
                </div>
            </form>
        </div>

        <!-- PANE 2: FORGOT PASSWORD STEP 1 -->
        <div class="svc-pwd-pane" data-pwd-pane="forgot-1" style="display: none;">
            <h2 class="svc-auth-title" data-i18n="auth.forgotTitle">QUÊN MẬT KHẨU</h2>
            <p class="svc-auth-sub" data-i18n="auth.forgotSub">Khôi phục mật khẩu tài khoản Starlight View Cinema</p>

            <div class="svc-auth-alert" id="svcAccForgotAlert1"></div>

            <form id="svcAccForgotStep1Form" novalidate>
                <input type="hidden" name="step" value="1">
                <div class="svc-field">
                    <label data-i18n="account.email">Email</label>
                    <input type="email" name="email" required
                           placeholder="Nhập email đã đăng ký" data-i18n-placeholder="account.registeredEmailPh">
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="auth.sendOtpBtn">Nhận Mã OTP</button>
            </form>

            <div class="svc-pwd-back-links">
                <button type="button" class="svc-auth-link" data-pwd-switch="change" data-i18n="account.backToChangePass">Quay lại Đổi mật khẩu</button>
            </div>
        </div>

        <!-- PANE 3: FORGOT PASSWORD STEP 2 (OTP 123456 + NEW PASSWORD) -->
        <div class="svc-pwd-pane" data-pwd-pane="forgot-2" style="display: none;">
            <h2 class="svc-auth-title" data-i18n="auth.forgotTitle">QUÊN MẬT KHẨU</h2>

            <div class="svc-otp-notice">
                <i class="ti ti-shield-lock"></i>
                <span data-i18n="auth.otpNoticePrefix">Mã xác thực OTP của bạn là:</span>
                <strong id="svcAccOtpCode">123456</strong>
                <span data-i18n="auth.otpNoticeSuffix">(Mã có hiệu lực để đổi mật khẩu)</span>
            </div>

            <div class="svc-email-chip">
                <span>Email: <strong id="svcAccResetEmail" style="color: var(--svc-gold);"></strong></span>
                <button type="button" class="svc-auth-link" id="svcAccChangeEmailBtn" data-i18n="auth.changeEmail">Đổi email</button>
            </div>

            <div class="svc-auth-alert" id="svcAccForgotAlert2"></div>

            <form id="svcAccForgotStep2Form" novalidate>
                <input type="hidden" name="step" value="2">
                <div class="svc-field">
                    <label data-i18n="auth.otpLabel">Mã xác thực OTP</label>
                    <input type="text" name="otp" maxlength="6" required
                           placeholder="Nhập mã OTP 6 số" data-i18n-placeholder="auth.otpPlaceholder">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.newPassLabel">Mật khẩu mới</label>
                    <input type="password" name="newPassword" required
                           placeholder="Tối thiểu 6 ký tự" data-i18n-placeholder="auth.newPassPlaceholder">
                </div>
                <div class="svc-field">
                    <label data-i18n="auth.confirmNewPassLabel">Xác nhận mật khẩu mới</label>
                    <input type="password" name="confirmPassword" required
                           placeholder="Nhập lại mật khẩu mới" data-i18n-placeholder="auth.confirmNewPassPlaceholder">
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width: 100%;" data-i18n="auth.resetPassBtn">Đặt Lại Mật Khẩu</button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="${pageContext.request.contextPath}/assets/js/account.js?v=9"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        if (window.innerWidth <= 768) {
            document.querySelectorAll('.svc-info-nav-link.active, .svc-tx-filter-btn.active').forEach(function (el) {
                el.scrollIntoView({ behavior: 'auto', inline: 'center', block: 'nearest' });
            });
        }
    });
</script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
