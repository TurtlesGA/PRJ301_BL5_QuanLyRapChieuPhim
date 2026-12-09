<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">COUNTER SALES</span>
                <h1 class="svc-info-title">Bán Vé Tại Quầy</h1>
            </header>

            <c:if test="${not empty message}">
                <p class="svc-auth-sub"><strong><c:out value="${message}"/></strong></p>
            </c:if>

            <!-- Chọn ngày -->
            <form method="get" action="${pageContext.request.contextPath}/staff/pos" class="svc-account-form">
                <div class="svc-field">
                    <label>Ngày chiếu</label>
                    <input type="date" name="date" value="${showDate}">
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width:100%;">Xem suất chiếu</button>
            </form>

            <!-- Chọn suất -->
            <c:if test="${not empty showtimes}">
                <div class="svc-account-form" style="margin-top:16px;">
                    <c:forEach var="st" items="${showtimes}">
                        <div class="svc-acc-row">
                            <div class="svc-acc-value">
                                <a href="${pageContext.request.contextPath}/staff/pos?date=${showDate}&showtimeId=${st.showtimeId}"
                                   class="svc-acc-static">
                                    <c:out value="${st.startTime}"/> - <c:out value="${st.movieTitle}"/>
                                    (<c:out value="${st.roomName}"/>)
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:if>

            <!-- Chọn ghế và bán -->
            <c:if test="${not empty seats}">
                <form method="post" action="${pageContext.request.contextPath}/staff/pos"
                      class="svc-account-form" style="margin-top:16px;">
                    <input type="hidden" name="showtimeId" value="${selectedShowtime}">
                    <div class="svc-field">
                        <label>Chọn ghế (ghế đã bán không chọn được)</label>
                        <div>
                            <c:forEach var="s" items="${seats}">
                                <label style="display:inline-block;margin:4px;">
                                    <input type="checkbox" name="seatIds" value="${s.seatId}"
                                           ${s.booked ? 'disabled' : ''}>
                                    <c:out value="${s.label}"/>
                                    <c:if test="${s.booked}"><span style="color:#888;">(đã bán)</span></c:if>
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                    <button type="submit" class="svc-acc-submit-btn" style="width:100%;">Bán Vé</button>
                </form>
            </c:if>

            
            <c:if test="${not empty bookingCode}">
                <div class="svc-account-form" style="margin-top:16px;">
                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Mã đơn</div>
                        <div class="svc-acc-value">
                            <strong><c:out value="${bookingCode}"/></strong>
                        </div>
                    </div>
                    <div style="margin-top:12px;">
                        <a href="${pageContext.request.contextPath}/staff/receipt?code=${bookingCode}"
                           class="svc-acc-submit-btn" style="display:inline-block;">
                            Xem &amp; In Hóa Đơn
                        </a>
                    </div>
                </div>
            </c:if>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>