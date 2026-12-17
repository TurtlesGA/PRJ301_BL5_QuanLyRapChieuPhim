<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container">
        <div class="svc-booking-movie-bar">
            <img src="<c:out value='${movie.posterUrl}'/>" alt="<c:out value='${movie.title}'/>" class="svc-booking-poster">
            <div class="svc-booking-movie-info">
                <div class="svc-hero-badges" style="margin-bottom: 8px;">
                    <span class="svc-badge svc-badge-gold"><c:out value="${movie.ageRating}"/></span>
                    <span class="svc-badge"><c:out value="${movie.formats}"/></span>
                    <span class="svc-badge"><c:out value="${movie.duration}"/> <span data-i18n="home.minutes">phút</span></span>
                </div>
                <h1 class="svc-booking-movie-title svc-movie-title"
                    data-title-vi="<c:out value='${movie.title}'/>"
                    data-title-en="<c:out value='${movie.enTitle}'/>">
                    <c:out value="${movie.title}"/>
                </h1>
                <p class="svc-movie-genre"
                   data-genre-vi="<c:out value='${movie.genre}'/>"
                   data-genre-en="<c:out value='${movie.enGenre}'/>"
                   style="color: var(--svc-muted);">
                    <c:out value="${movie.genre}"/>
                </p>
                <a href="${pageContext.request.contextPath}/movie-detail?id=${movie.movieId}" class="svc-detail-back-link">
                    <i class="ti ti-arrow-left"></i>
                    <span data-i18n="booking.viewMovieDetailLink">Xem chi tiết nội dung</span>
                </a>
            </div>
        </div>

        <div class="svc-marquee-heading" style="margin-top: 28px;">
            <span class="svc-marquee-lines"></span>
            <h2 class="svc-marquee-title" data-i18n="booking.selectShowtimeTitle">CHỌN SUẤT CHIẾU</h2>
            <span class="svc-marquee-lines"></span>
        </div>

        <c:choose>
            <c:when test="${empty showtimesByDate}">
                <div class="svc-tx-empty">
                    <i class="ti ti-calendar-off" style="font-size: 2.2rem; color: var(--svc-muted);"></i>
                    <h3 data-i18n="booking.noShowtimesTitle">Chưa có suất chiếu mở bán</h3>
                    <p data-i18n="booking.noShowtimesDesc">Vui lòng chọn phim đang chiếu khác hoặc quay lại sau.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="svc-date-tabs" id="svcDateTabs">
                    <c:forEach var="entry" items="${showtimesByDate}" varStatus="loop">
                        <button type="button"
                                class="svc-date-tab ${loop.first ? 'active' : ''}"
                                data-date-idx="${loop.index}">
                            <fmt:formatDate value="${entry.key}" pattern="dd/MM/yyyy"/>
                        </button>
                    </c:forEach>
                </div>

                <c:forEach var="entry" items="${showtimesByDate}" varStatus="loop">
                    <div class="svc-showtime-day-panel ${loop.first ? 'active' : ''}" data-date-panel="${loop.index}">
                        <div class="svc-showtime-grid">
                            <c:forEach var="st" items="${entry.value}">
                                <c:choose>
                                    <c:when test="${st.bookable}">
                                        <a href="${pageContext.request.contextPath}/booking/seats?showtimeId=${st.showtimeId}"
                                           class="svc-showtime-card">
                                            <div class="svc-showtime-top">
                                                <span class="svc-showtime-time"><c:out value="${st.formattedStartTime}"/></span>
                                                <span class="svc-room-type"><c:out value="${st.roomType}"/></span>
                                            </div>
                                            <div class="svc-showtime-room svc-room-name"><c:out value="${st.roomName}"/></div>
                                            <div class="svc-showtime-foot">
                                                <span><c:out value="${st.availableSeats}"/>/<c:out value="${st.totalSeats}"/> <span data-i18n="home.seatsLabel">ghế</span></span>
                                                <strong style="color: var(--svc-gold);">
                                                    <fmt:formatNumber value="${st.basePrice}" type="number" groupingUsed="true"/>đ
                                                </strong>
                                            </div>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <button type="button"
                                                class="svc-showtime-card svc-showtime-card--paused"
                                                data-paused-reason="${st.expired ? 'expired' : (!st.roomActive ? 'room' : 'showtime')}">
                                            <div class="svc-showtime-top">
                                                <span class="svc-showtime-time"><c:out value="${st.formattedStartTime}"/></span>
                                                <c:choose>
                                                    <c:when test="${st.expired}">
                                                        <span class="svc-room-type svc-room-type--paused" data-i18n="booking.endedBadge">Hết giờ chiếu</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="svc-room-type svc-room-type--paused" data-i18n="booking.maintenanceBadge">Bảo trì</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="svc-showtime-room svc-room-name"><c:out value="${st.roomName}"/></div>
                                            <div class="svc-showtime-foot">
                                                <span><c:out value="${st.availableSeats}"/>/<c:out value="${st.totalSeats}"/> <span data-i18n="home.seatsLabel">ghế</span></span>
                                                <strong style="color: #9ca3af;">
                                                    <fmt:formatNumber value="${st.basePrice}" type="number" groupingUsed="true"/>đ
                                                </strong>
                                            </div>
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/booking.js?v=10"></script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
