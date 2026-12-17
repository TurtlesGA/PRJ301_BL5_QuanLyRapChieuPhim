<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <div>
        <h1 class="svc-admin-page-title">
            <span data-i18n="admin.roomSeatsTitle">Sơ Đồ Ghế Phòng Chiếu</span>
            — <span class="svc-room-name"><c:out value="${room.roomName}"/></span>
        </h1>
        <p class="svc-admin-muted" style="margin: 4px 0 0;">
            <span class="svc-badge-type"><c:out value="${room.roomType}"/></span>
            · ${room.totalRows} x ${room.totalCols} (${room.seatCount} <span data-i18n="admin.seatsUnit">ghế</span>)
        </p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/rooms" class="svc-admin-btn-ghost">
        <i class="ti ti-arrow-left"></i>
        <span data-i18n="admin.backToRoomsBtn">Quay Lại Phòng Chiếu</span>
    </a>
</div>

<c:if test="${not empty messageVi}">
    <div class="svc-admin-alert ${msgIsError ? 'svc-admin-alert--err' : 'svc-admin-alert--ok'}">
        <i class="ti ${msgIsError ? 'ti-alert-circle' : 'ti-circle-check'}"></i>
        <span class="svc-bilingual-msg"
              data-msg-vi="<c:out value='${messageVi}'/>"
              data-msg-en="<c:out value='${messageEn}'/>"><c:out value="${messageVi}"/></span>
    </div>
</c:if>

<section class="svc-admin-card">
    <p class="svc-admin-muted" style="margin: 0 0 16px;" data-i18n="admin.roomSeatsHint">
        Kéo giữ chuột qua nhiều ghế, bấm từng ghế, hoặc bấm chữ cái đầu hàng (A, B, C...) để chọn cả hàng, sau đó chọn thao tác bên dưới.
    </p>

    <div class="svc-screen-stage">
        <div class="svc-screen-visual">
            <div class="svc-screen-bar"></div>
            <div class="svc-screen-light"></div>
        </div>
        <div class="svc-screen-room-name">
            <span class="svc-room-name"><c:out value="${room.roomName}"/></span>
        </div>
    </div>

    <div class="svc-seat-map-scroll">
        <div class="svc-seat-matrix" id="svcRoomSeatMatrix">
            <c:forEach var="entry" items="${seatsByRow}">
                <div class="svc-seat-row" data-row="${entry.key}">
                    <button type="button" class="svc-row-select-btn" data-row="${entry.key}" title="Select row ${entry.key}">
                        ${entry.key}
                    </button>
                    <c:forEach var="seat" items="${entry.value}">
                        <c:set var="adminSeatCls" value="${seat.hidden ? 'is-admin-hidden' : (not seat.active ? 'is-admin-locked' : 'svc-seat--'.concat(seat.seatTypeLower))}"/>
                        <button type="button"
                                class="svc-seat-btn svc-admin-seat-btn ${adminSeatCls}"
                                data-seat-id="${seat.seatId}"
                                data-row="${seat.seatRow}"
                                data-label="${seat.label}"
                                title="${seat.label} (${seat.seatType})">
                            <c:choose>
                                <c:when test="${seat.hidden}">
                                    <span class="svc-seat-hidden-label">${seat.label}</span>
                                </c:when>
                                <c:when test="${not seat.active}">
                                    <i class="ti ti-tool"></i>
                                </c:when>
                                <c:otherwise>
                                    <c:out value="${seat.label}"/>
                                </c:otherwise>
                            </c:choose>
                        </button>
                    </c:forEach>
                </div>
            </c:forEach>
        </div>
    </div>

    <div class="svc-seat-legend" style="margin-bottom: 18px;">
        <div class="svc-legend-item">
            <span class="svc-legend-swatch svc-swatch-selected"></span>
            <span data-i18n="admin.legendAdminSelected">Đang chọn</span>
        </div>
        <div class="svc-legend-item">
            <span class="svc-legend-swatch svc-swatch-standard"></span>
            <span data-i18n="booking.legendStandard">Ghế thường</span>
        </div>
        <div class="svc-legend-item">
            <span class="svc-legend-swatch svc-swatch-vip"></span>
            <span data-i18n="booking.legendVip">Ghế VIP</span>
        </div>
        <div class="svc-legend-item">
            <span class="svc-legend-swatch svc-swatch-couple"></span>
            <span data-i18n="booking.legendCouple">Ghế đôi</span>
        </div>
        <div class="svc-legend-item">
            <span class="svc-legend-swatch svc-swatch-disabled"><i class="ti ti-tool"></i></span>
            <span data-i18n="admin.legendLockedSeat">Khóa hỏng</span>
        </div>
        <div class="svc-legend-item">
            <span class="svc-legend-swatch svc-swatch-hidden"></span>
            <span data-i18n="admin.legendHiddenSeat">Đã ẩn (Lối đi)</span>
        </div>
    </div>

    <form method="post" action="${pageContext.request.contextPath}/admin/room-seats" id="svcRoomSeatForm" class="svc-room-seat-toolbar">
        <input type="hidden" name="roomId" value="${room.roomId}">
        <div id="svcRoomSeatHiddenInputs"></div>

        <div class="svc-room-seat-selection-info">
            <div>
                <span data-i18n="booking.selectedSeatsLabel">Ghế đã chọn:</span>
                <strong id="svcAdminSelectedSeatsText" style="color: var(--svc-gold);">--</strong>
            </div>
            <button type="button" id="svcClearSeatSelectionBtn" class="svc-admin-btn-ghost svc-btn-sm" disabled>
                <i class="ti ti-eraser"></i>
                <span data-i18n="admin.clearSelectionBtn">Bỏ chọn</span>
            </button>
        </div>

        <div class="svc-room-seat-actions">
            <button type="submit" name="seatAction" value="STANDARD" class="svc-seat-action-btn svc-btn-standard" disabled>
                <span data-i18n="admin.setSeatStandardBtn">Ghế Thường (+0đ)</span>
            </button>
            <button type="submit" name="seatAction" value="VIP" class="svc-seat-action-btn svc-btn-vip" disabled>
                <span data-i18n="admin.setSeatVipBtn">Ghế VIP (+15k)</span>
            </button>
            <button type="submit" name="seatAction" value="COUPLE" class="svc-seat-action-btn svc-btn-couple" disabled>
                <span data-i18n="admin.setSeatCoupleBtn">Ghế Đôi (+30k)</span>
            </button>
            <button type="submit" name="seatAction" value="LOCKED" class="svc-seat-action-btn svc-btn-lock" disabled>
                <i class="ti ti-tool"></i>
                <span data-i18n="admin.setSeatLockedBtn">Khóa Ghế Hỏng</span>
            </button>
            <button type="submit" name="seatAction" value="HIDDEN" class="svc-seat-action-btn svc-btn-hide" disabled>
                <i class="ti ti-eye-off"></i>
                <span data-i18n="admin.setSeatHiddenBtn">Ẩn Ghế (Lối Đi)</span>
            </button>
        </div>
    </form>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
