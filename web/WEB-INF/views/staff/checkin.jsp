<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">STAFF CHECK-IN</span>
                <h1 class="svc-info-title">Soát Vé Tại Rạp</h1>
            </header>

            <!-- Form tìm vé -->
            <form method="post" action="${pageContext.request.contextPath}/staff/checkin"
                  class="svc-account-form" style="margin-bottom: 24px;">
                <div class="svc-field">
                    <label>Mã đặt vé</label>
                    <input type="text" name="bookingCode" required
                           placeholder="Nhập mã đặt vé (booking_code)"
                           value="${fn:escapeXml(bookingCode)}">
                </div>
                <button type="submit" name="action" value="search"
                        class="svc-acc-submit-btn" style="width: 100%;">Tìm Vé</button>
            </form>

            <!-- Thông báo -->
            <c:if test="${not empty message}">
                <p class="svc-auth-sub" style="margin-bottom: 16px;">
                    <strong><c:out value="${message}"/></strong>
                </p>
            </c:if>

            <!-- Thông tin vé -->
            <c:if test="${not empty info}">
                <div class="svc-account-form">
                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Mã vé</div>
                        <div class="svc-acc-value">
                            <span class="svc-acc-static"><c:out value="${info.bookingCode}"/></span>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Phim</div>
                        <div class="svc-acc-value">
                            <span class="svc-acc-static"><c:out value="${info.movieTitle}"/></span>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Phòng</div>
                        <div class="svc-acc-value">
                            <span class="svc-acc-static"><c:out value="${info.roomName}"/></span>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Ngày chiếu</div>
                        <div class="svc-acc-value">
                            <span class="svc-acc-static"><c:out value="${info.showDate}"/></span>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Giờ chiếu</div>
                        <div class="svc-acc-value">
                            <span class="svc-acc-static"><c:out value="${info.startTime}"/></span>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Ghế</div>
                        <div class="svc-acc-value">
                            <span class="svc-acc-static"><c:out value="${info.seatLabels}"/></span>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Thanh toán</div>
                        <div class="svc-acc-value">
                            <c:choose>
                                <c:when test="${info.paymentStatus == 'PAID'}">
                                    <span class="svc-tx-status svc-tx-status--paid">Đã thanh toán</span>
                                </c:when>
                                <c:when test="${info.paymentStatus == 'CANCELLED'}">
                                    <span class="svc-tx-status svc-tx-status--cancelled">Đã hủy</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--pending">Chưa thanh toán</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>

                    <div class="svc-acc-row">
                        <div class="svc-acc-label">Soát vé</div>
                        <div class="svc-acc-value">
                            <c:choose>
                                <c:when test="${info.checkedIn}">
                                    <span class="svc-tx-status svc-tx-status--paid">Đã vào rạp</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--pending">Chưa vào rạp</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="svc-acc-action"></div>
                    </div>
                </div>

                <!-- Nút xác nhận -->
                <div style="margin-top: 20px;">
                    <c:choose>
                        <c:when test="${info.checkedIn}">
                            <p class="svc-auth-sub">Vé này đã được soát trước đó, không thể soát lại.</p>
                        </c:when>
                        <c:when test="${info.canCheckIn}">
                            <form method="post" action="${pageContext.request.contextPath}/staff/checkin">
                                <input type="hidden" name="bookingCode"
                                       value="${fn:escapeXml(info.bookingCode)}">
                                <button type="submit" name="action" value="checkin"
                                        class="svc-acc-submit-btn" style="width: 100%;">
                                    Xác Nhận Vào Rạp
                                </button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <p class="svc-auth-sub">Vé chưa thanh toán, không thể vào rạp.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>