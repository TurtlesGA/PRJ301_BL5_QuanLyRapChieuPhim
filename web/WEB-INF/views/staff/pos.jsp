<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.posTitle">Bán Vé Tại Quầy</h1>
</div>

<c:if test="${not empty messageVi}">
    <div class="svc-admin-alert ${msgIsError ? 'svc-admin-alert--err' : 'svc-admin-alert--ok'}">
        <i class="ti ${msgIsError ? 'ti-alert-circle' : 'ti-circle-check'}"></i>
        <span class="svc-bilingual-msg"
              data-msg-vi="<c:out value='${messageVi}'/>"
              data-msg-en="<c:out value='${messageEn}'/>"><c:out value="${messageVi}"/></span>
    </div>
</c:if>

<section class="svc-admin-card" style="margin-bottom: 20px;">
    <form method="get" action="${pageContext.request.contextPath}/staff/pos" class="svc-admin-form-grid" style="align-items: end;">
        <div class="svc-admin-field">
            <label data-i18n="admin.fieldShowDate">Ngày chiếu</label>
            <input type="text" name="date" value="${showDateDmy}"
                   class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                   pattern="^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$" required>
        </div>
        <div>
            <button type="submit" class="svc-admin-btn-primary" style="height: 42px; width: 100%;">
                <i class="ti ti-calendar-search"></i>
                <span data-i18n="admin.viewShowtimesBtn">Xem Suất Chiếu</span>
            </button>
        </div>
    </form>
</section>

<c:choose>
    <c:when test="${not empty showtimes}">
        <section class="svc-admin-card" style="margin-bottom: 20px;">
            <h2 class="svc-admin-sec-title" style="margin-bottom: 12px;" data-i18n="admin.chooseShowtime">Chọn suất chiếu</h2>
            <div class="svc-pos-showtime-grid">
                <c:forEach var="st" items="${showtimes}">
                    <a href="${pageContext.request.contextPath}/staff/pos?date=${showDate}&showtimeId=${st.showtimeId}"
                       class="svc-pos-showtime-card ${selectedShowtime == st.showtimeId ? 'active' : ''}"
                       title="<c:out value='${st.startTime}'/> · <c:out value='${st.movieTitle}'/> · <c:out value='${st.roomName}'/>">
                        <strong><c:out value="${st.startTime}"/></strong>
                        <span class="svc-pos-dot">·</span>
                        <span class="svc-pos-movie"><c:out value="${st.movieTitle}"/></span>
                        <span class="svc-pos-dot">·</span>
                        <span class="svc-room-name svc-pos-room"><c:out value="${st.roomName}"/></span>
                    </a>
                </c:forEach>
            </div>
        </section>
    </c:when>
    <c:otherwise>
        <section class="svc-admin-card" style="margin-bottom: 20px;">
            <p class="svc-admin-muted" style="margin: 0;" data-i18n="admin.noOpenShowtimesToday">
                Không còn suất chiếu đang mở bán trong ngày này.
            </p>
        </section>
    </c:otherwise>
</c:choose>

<c:if test="${not empty seatsByRow and not empty selectedShowtimeInfo}">
    <section class="svc-admin-card" style="margin-bottom: 20px;">
        <div class="svc-seat-header-bar" style="margin-bottom: 18px;">
            <div class="svc-seat-show-info">
                <span data-i18n="booking.showtimeLabel">Giờ chiếu:</span>
                <strong><c:out value="${selectedShowtimeInfo.startTime}"/></strong>
                <span style="color: var(--svc-muted);">· <fmt:formatDate value="${selectedShowtimeInfo.showDate}" pattern="dd/MM/yyyy"/></span>
                <span class="svc-badge"><c:out value="${selectedShowtimeInfo.movieTitle}"/></span>
            </div>
        </div>

        <div class="svc-screen-stage">
            <div class="svc-screen-visual">
                <div class="svc-screen-bar"></div>
                <div class="svc-screen-light"></div>
            </div>
            <div class="svc-screen-room-name">
                <span class="svc-room-name"><c:out value="${selectedShowtimeInfo.roomName}"/></span> · <span data-i18n="booking.maxSeatsNote">Tối đa 10 ghế / giao dịch</span>
            </div>
        </div>

        <div class="svc-seat-alert" id="svcPosSeatAlert">
            <i class="ti ti-alert-triangle"></i>
            <span id="svcPosSeatAlertText"></span>
        </div>

        <div class="svc-seat-map-scroll">
            <div class="svc-seat-matrix" id="svcPosSeatMatrix"
                 data-base-price="${selectedShowtimeInfo.basePrice}"
                 data-base-adj="${pricingBreakdown != null ? pricingBreakdown.perTicketAdjustment : 0}">
                <c:forEach var="entry" items="${seatsByRow}">
                    <div class="svc-seat-row" data-row="${entry.key}">
                        <c:forEach var="seat" items="${entry.value}">
                            <c:choose>
                                <c:when test="${seat.hidden}">
                                    <span class="svc-seat-btn svc-seat--hidden" aria-hidden="true"></span>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="seatUnavailable" value="${seat.booked or seat.locked or not seat.active}"/>
                                    <button type="button"
                                            class="svc-seat-btn svc-seat--${seat.seatTypeLower} ${seat.booked ? 'is-booked' : (seat.locked ? 'is-locked-other' : (not seat.active ? 'is-disabled' : ''))}"
                                            data-seat-id="${seat.seatId}"
                                            data-row="${seat.seatRow}"
                                            data-col="${seat.seatNumber}"
                                            data-label="${seat.label}"
                                            data-base-price="${seat.basePrice}"
                                            data-modifier="${seat.priceModifier}"
                                            data-price="${seat.price}"
                                            ${seatUnavailable ? 'disabled' : ''}>
                                        <c:choose>
                                            <c:when test="${seat.booked}">
                                                <i class="ti ti-x"></i>
                                            </c:when>
                                            <c:when test="${seat.locked}">
                                                <i class="ti ti-lock"></i>
                                            </c:when>
                                            <c:when test="${not seat.active}">
                                                <i class="ti ti-tool"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <c:out value="${seat.label}"/>
                                            </c:otherwise>
                                        </c:choose>
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </div>
                </c:forEach>
            </div>
        </div>

        <div class="svc-seat-legend" style="margin-bottom: 18px;">
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-booked"><i class="ti ti-x"></i></span>
                <span data-i18n="booking.legendBooked">Đã đặt</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-locked"><i class="ti ti-lock"></i></span>
                <span data-i18n="booking.legendLocked">Đang được giữ</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-disabled"><i class="ti ti-tool"></i></span>
                <span data-i18n="booking.legendMaintenance">Bảo trì / Hỏng</span>
            </div>
            <div class="svc-legend-item">
                <span class="svc-legend-swatch svc-swatch-selected"></span>
                <span data-i18n="booking.legendSelected">Ghế bạn chọn</span>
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
        </div>

        <!-- DYNAMIC PRICING & AUDIENCE -->
        <div class="svc-pricing-banner" style="margin-bottom: 18px;">
            <div class="svc-pricing-rules-list">
                <span class="svc-pricing-label" data-i18n="booking.pricingActiveLabel">Giá vé động:</span>
                <c:forEach var="rule" items="${pricingBreakdown.appliedRules}">
                    <span class="svc-pricing-pill">
                        <span class="svc-movie-title"
                              data-title-vi="<c:out value='${rule.ruleName}'/>"
                              data-title-en="<c:out value='${rule.ruleNameEn}'/>">
                            <c:out value="${rule.ruleName}"/>
                        </span>
                        <c:choose>
                            <c:when test="${rule.adjustmentType == 'PERCENT'}">
                                (${rule.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${rule.adjustmentValue}" maxFractionDigits="1"/>%)
                            </c:when>
                            <c:otherwise>
                                (${rule.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${rule.adjustmentValue}" type="number" groupingUsed="true"/>đ)
                            </c:otherwise>
                        </c:choose>
                    </span>
                </c:forEach>
                <c:if test="${empty pricingBreakdown.appliedRules}">
                    <span class="svc-admin-muted" style="font-size: 0.85rem;" data-i18n="admin.standardPricingLabel">Giá chuẩn theo suất</span>
                </c:if>
            </div>
            <label class="svc-audience-picker">
                <span data-i18n="booking.audienceLabel">Đối tượng:</span>
                <select id="svcPosAudienceSelect" class="svc-audience-select">
                    <option value="STANDARD" data-adj="0" data-i18n="booking.audienceStandard">Người lớn (Chuẩn)</option>
                    <c:forEach var="opt" items="${pricingBreakdown.audienceOptions}">
                        <option value="<c:out value='${opt.code}'/>"
                                data-adj="${opt.adjustmentAmount}"
                                class="svc-movie-title"
                                data-title-vi="<c:out value='${opt.nameVi}'/> (${opt.adjustmentAmount > 0 ? '+' : ''}<fmt:formatNumber value='${opt.adjustmentAmount}' type='number' groupingUsed='true'/>đ)"
                                data-title-en="<c:out value='${opt.nameEn}'/> (${opt.adjustmentAmount > 0 ? '+' : ''}<fmt:formatNumber value='${opt.adjustmentAmount}' type='number' groupingUsed='true'/>đ)">
                            <c:out value="${opt.nameVi}"/> (${opt.adjustmentAmount > 0 ? '+' : ''}<fmt:formatNumber value="${opt.adjustmentAmount}" type="number" groupingUsed="true"/>đ)
                        </option>
                    </c:forEach>
                </select>
            </label>
        </div>

        <!-- COMBO BẮP NƯỚC BÁN KÈM -->
        <c:if test="${not empty activeCombos}">
            <div class="svc-pos-combo-section">
                <h3 class="svc-admin-sec-title" style="margin: 0 0 10px; font-size: 1rem;">
                    <i class="ti ti-popcorn"></i>
                    <span data-i18n="admin.posAddComboTitle">Thêm Combo Bắp Nước (Tùy chọn)</span>
                </h3>
                <div class="svc-pos-combo-grid" id="svcPosComboGrid">
                    <c:forEach var="cb" items="${activeCombos}">
                        <div class="svc-pos-combo-item"
                             data-combo-id="${cb.comboId}"
                             data-price="${cb.price}"
                             data-combo-name="<c:out value='${cb.comboName}'/>"
                             data-combo-name-en="<c:out value='${not empty cb.comboNameEn ? cb.comboNameEn : cb.comboName}'/>">
                            <img class="svc-pos-combo-thumb"
                                 src="<c:out value='${not empty cb.imageUrl ? cb.imageUrl : pageContext.request.contextPath.concat("/assets/images/svc-logo.jpg")}'/>"
                                 alt="<c:out value='${cb.comboName}'/>"
                                 loading="lazy"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/images/svc-logo.jpg'">
                            <div class="svc-pos-combo-info">
                                <strong class="svc-movie-title"
                                        data-title-vi="<c:out value='${cb.comboName}'/>"
                                        data-title-en="<c:out value='${not empty cb.comboNameEn ? cb.comboNameEn : cb.comboName}'/>">
                                    <c:out value="${cb.comboName}"/>
                                </strong>
                                <span class="svc-pos-combo-price">
                                    <fmt:formatNumber value="${cb.price}" type="number" groupingUsed="true"/>đ
                                </span>
                            </div>
                            <div class="svc-pos-combo-stepper">
                                <button type="button" class="svc-combo-step-btn svc-combo-minus" aria-label="Decrease">-</button>
                                <span class="svc-combo-qty">0</span>
                                <button type="button" class="svc-combo-step-btn svc-combo-plus" aria-label="Increase">+</button>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/staff/pos" id="svcPosCheckoutForm" class="svc-seat-summary-bar" style="margin-top: 16px;">
            <input type="hidden" name="showtimeId" value="${selectedShowtime}">
            <input type="hidden" name="date" value="${showDate}">
            <input type="hidden" name="audienceType" id="svcPosAudienceInput" value="STANDARD">
            <input type="hidden" name="comboData" id="svcPosComboData" value="">
            <div id="svcPosHiddenSeats"></div>

            <div class="svc-seat-summary-left">
                <div>
                    <span data-i18n="booking.selectedSeatsLabel">Ghế đã chọn:</span>
                    <strong id="svcPosSelectedSeatsText" style="color: var(--svc-gold);">--</strong>
                </div>
                <div>
                    <span data-i18n="booking.totalLabel">Tổng tiền:</span>
                    <strong id="svcPosSelectedTotalText" style="color: var(--svc-gold);">0đ</strong>
                    <small id="svcPosTotalBreakdown" class="svc-admin-muted" style="margin-left: 6px;"></small>
                </div>
                <div id="svcPosMinPriceNote" style="display: none; font-size: 0.78rem; color: #fbbf24; margin-top: 2px;">
                    <i class="ti ti-info-circle"></i>
                    <span data-i18n="booking.minPriceApplied">Đã áp dụng giá vé tối thiểu 45.000đ/vé</span>
                </div>
            </div>

            <div class="svc-pos-checkout-right">
                <div class="svc-pos-payment-methods">
                    <label class="svc-pos-pm-pill">
                        <input type="radio" name="paymentMethod" value="COUNTER_CASH" checked>
                        <i class="ti ti-cash"></i>
                        <span data-i18n="admin.pmCash">Tiền mặt</span>
                    </label>
                    <label class="svc-pos-pm-pill">
                        <input type="radio" name="paymentMethod" value="COUNTER_QR">
                        <i class="ti ti-qrcode"></i>
                        <span data-i18n="admin.pmQr">QR Chuyển khoản</span>
                    </label>
                    <label class="svc-pos-pm-pill">
                        <input type="radio" name="paymentMethod" value="COUNTER_CARD">
                        <i class="ti ti-credit-card"></i>
                        <span data-i18n="admin.pmCard">Thẻ</span>
                    </label>
                </div>

                <div class="svc-seat-summary-actions">
                    <button type="submit" id="svcPosSubmitBtn" class="svc-admin-btn-gold" style="height: 42px; padding: 0 22px;" disabled>
                        <i class="ti ti-ticket"></i>
                        <span data-i18n="admin.sellTicketsBtn">Xuất Vé Tại Quầy</span>
                    </button>
                </div>
            </div>
        </form>
    </section>

    <!-- MODAL THANH TOÁN QR CHUYỂN KHOẢN TẠI QUẦY -->
    <div class="svc-admin-modal-backdrop" id="svcPosQrModal" aria-hidden="true"
         data-showtime-id="${selectedShowtime}">
        <div class="svc-admin-modal svc-pos-qr-modal" role="dialog" aria-modal="true">
            <div class="svc-admin-modal-head">
                <h2 class="svc-admin-modal-title" data-i18n="admin.posQrTitle">Thanh Toán QR Chuyển Khoản Tại Quầy</h2>
                <button type="button" class="svc-modal-close" id="svcPosQrCloseBtn" aria-label="Close">
                    <i class="ti ti-x"></i>
                </button>
            </div>

            <div class="svc-pos-qr-grid">
                <div class="svc-pos-qr-left">
                    <div class="svc-pos-qr-card">
                        <h3 class="svc-pos-qr-card-title" data-i18n="admin.posQrMovieInfo">Thông tin phim</h3>
                        <div class="svc-pos-qr-info-grid">
                            <div>
                                <span class="svc-admin-muted" data-i18n="admin.colMovie">Phim</span>
                                <strong><c:out value="${selectedShowtimeInfo.movieTitle}"/></strong>
                            </div>
                            <div>
                                <span class="svc-admin-muted" data-i18n="admin.colSlot">Ngày giờ chiếu</span>
                                <strong style="color: var(--svc-gold);">${selectedShowtimeInfo.startTime} - <fmt:formatDate value="${selectedShowtimeInfo.showDate}" pattern="dd/MM/yyyy"/></strong>
                            </div>
                            <div>
                                <span class="svc-admin-muted" data-i18n="admin.seatsLabel">Ghế</span>
                                <strong id="svcPosQrSeats">--</strong>
                            </div>
                            <div>
                                <span class="svc-admin-muted" data-i18n="admin.colRoom">Phòng chiếu</span>
                                <strong class="svc-room-name"><c:out value="${selectedShowtimeInfo.roomName}"/></strong>
                            </div>
                        </div>
                    </div>

                    <div class="svc-pos-qr-card">
                        <h3 class="svc-pos-qr-card-title" data-i18n="admin.posQrPayInfo">Thông tin thanh toán</h3>
                        <table class="svc-pos-qr-table">
                            <thead>
                                <tr>
                                    <th data-i18n="admin.posQrColItem">DANH MỤC</th>
                                    <th class="svc-col-center" data-i18n="admin.posQrColQty">SỐ LƯỢNG</th>
                                    <th class="svc-col-right" data-i18n="admin.posQrColAmount">TỔNG TIỀN</th>
                                </tr>
                            </thead>
                            <tbody id="svcPosQrTableBody"></tbody>
                        </table>
                    </div>
                </div>

                <div class="svc-pos-qr-right">
                    <div class="svc-pos-qr-card svc-pos-qr-box">
                        <div class="svc-pos-qr-ch-label" data-i18n="admin.posQrSelectChannel">Chọn cổng thanh toán QR</div>
                        <div class="svc-pos-qr-channels" id="svcPosQrChannels">
                            <button type="button" class="svc-pos-qr-ch-btn active"
                                    data-channel="VietQR"
                                    data-logo="${pageContext.request.contextPath}/assets/images/payment/vietqr.png">
                                <img src="${pageContext.request.contextPath}/assets/images/payment/vietqr.png" alt="VietQR">
                                <span>VietQR</span>
                            </button>
                            <button type="button" class="svc-pos-qr-ch-btn"
                                    data-channel="MoMo"
                                    data-logo="${pageContext.request.contextPath}/assets/images/payment/momo.webp">
                                <img src="${pageContext.request.contextPath}/assets/images/payment/momo.webp" alt="MoMo">
                                <span>MoMo</span>
                            </button>
                            <button type="button" class="svc-pos-qr-ch-btn"
                                    data-channel="VNPAY"
                                    data-logo="${pageContext.request.contextPath}/assets/images/payment/vnpay.png">
                                <img src="${pageContext.request.contextPath}/assets/images/payment/vnpay.png" alt="VNPAY">
                                <span>VNPAY</span>
                            </button>
                            <button type="button" class="svc-pos-qr-ch-btn"
                                    data-channel="Viettel Money"
                                    data-logo="${pageContext.request.contextPath}/assets/images/payment/viettel-money.png">
                                <img src="${pageContext.request.contextPath}/assets/images/payment/viettel-money.png" alt="Viettel Money">
                                <span>Viettel</span>
                            </button>
                        </div>

                        <div class="svc-pos-qr-badge" id="svcPosQrChannelBadge">
                            <i class="ti ti-qrcode"></i>
                            <span data-i18n="admin.posQrScanLabel">Quét mã thanh toán</span>
                            <img id="svcPosQrBadgeLogo" src="${pageContext.request.contextPath}/assets/images/payment/vietqr.png" alt="VietQR">
                            <strong id="svcPosQrBadgeName">VietQR</strong>
                        </div>

                        <div class="svc-pos-qr-img-wrap">
                            <img id="svcPosQrImg" src="" alt="QR Payment">
                        </div>

                        <div class="svc-pos-qr-timer">
                            <span data-i18n="admin.posQrTimerLabel">Thời gian thanh toán:</span>
                            <strong id="svcPosQrCountdown" style="color: var(--svc-gold);">10:00</strong>
                        </div>

                        <div class="svc-pos-qr-summary">
                            <div class="svc-pos-qr-summary-row">
                                <span class="svc-admin-muted" data-i18n="admin.colTotal">Số tiền thanh toán</span>
                                <strong id="svcPosQrAmount" style="color: var(--svc-gold); font-size: 1.05rem;">0đ</strong>
                            </div>
                            <div class="svc-pos-qr-summary-row">
                                <span class="svc-admin-muted" data-i18n="admin.posQrTransferNote">Nội dung chuyển khoản</span>
                                <span class="svc-pos-qr-note-pill" id="svcPosQrNote">SVC POS</span>
                            </div>
                        </div>

                        <div class="svc-pos-qr-actions">
                            <button type="button" id="svcPosQrConfirmBtn" class="svc-pos-qr-confirm-btn">
                                <i class="ti ti-circle-check"></i>
                                <span data-i18n="admin.posQrConfirmBtn">Xác Nhận Thanh Toán</span>
                            </button>
                            <button type="button" id="svcPosQrCancelBtn" class="svc-pos-qr-cancel-btn">
                                <i class="ti ti-x"></i>
                                <span data-i18n="admin.posQrCancelBtn">Hủy Thanh Toán</span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</c:if>

<c:if test="${not empty bookingCode}">
    <section class="svc-admin-card" style="margin-bottom: 20px;">
        <div class="svc-admin-sec-head" style="margin-bottom: 0;">
            <div>
                <span data-i18n="admin.colCode">Mã đơn</span>:
                <strong style="color: var(--svc-gold); font-size: 1.1rem;">#<c:out value="${bookingCode}"/></strong>
            </div>
            <a href="${pageContext.request.contextPath}/staff/receipt?code=${bookingCode}" class="svc-admin-btn-primary">
                <i class="ti ti-printer"></i>
                <span data-i18n="admin.printReceiptBtn">Xem &amp; In Hóa Đơn</span>
            </a>
        </div>
    </section>
</c:if>

<!-- ĐƠN VỪA BÁN TRONG CA (HÔM NAY) -->
<section class="svc-admin-card">
    <div class="svc-admin-sec-head">
        <div>
            <h2 class="svc-admin-sec-title" style="margin: 0;" data-i18n="admin.shiftSalesTitle">Đơn Vừa Bán Trong Ca (Hôm Nay)</h2>
            <p class="svc-admin-muted" style="margin: 4px 0 0;">
                <span data-i18n="admin.shiftDateLabel">Ngày:</span> <strong>${todayDmy}</strong>
            </p>
        </div>
        <span class="svc-badge-type">${shiftData.count} <span data-i18n="admin.ordersUnit">đơn</span></span>
    </div>

    <div class="svc-shift-summary-grid">
        <div class="svc-shift-kpi">
            <span data-i18n="admin.shiftTotalRevenue">Tổng thu trong ca</span>
            <strong style="color: var(--svc-gold);"><fmt:formatNumber value="${shiftData.totalRevenue}" type="number" groupingUsed="true"/>đ</strong>
        </div>
        <div class="svc-shift-kpi">
            <span data-i18n="admin.pmCash">Tiền mặt</span>
            <strong><fmt:formatNumber value="${shiftData.cashTotal}" type="number" groupingUsed="true"/>đ</strong>
        </div>
        <div class="svc-shift-kpi">
            <span data-i18n="admin.pmQr">QR Chuyển khoản</span>
            <strong><fmt:formatNumber value="${shiftData.qrTotal}" type="number" groupingUsed="true"/>đ</strong>
        </div>
        <div class="svc-shift-kpi">
            <span data-i18n="admin.pmCard">Thẻ</span>
            <strong><fmt:formatNumber value="${shiftData.cardTotal}" type="number" groupingUsed="true"/>đ</strong>
        </div>
    </div>

    <c:choose>
        <c:when test="${empty shiftData.sales}">
            <p class="svc-admin-muted" style="margin: 12px 0 0;" data-i18n="admin.noShiftSales">Chưa có đơn bán tại quầy nào trong ca hôm nay.</p>
        </c:when>
        <c:otherwise>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive" style="margin-top: 14px;">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th data-i18n="admin.colCode">Mã đơn</th>
                            <th data-i18n="admin.colMovie">Phim</th>
                            <th data-i18n="admin.seatsLabel">Ghế</th>
                            <th data-i18n="admin.comboItemsLabel">Bắp nước</th>
                            <th data-i18n="admin.colMethod">Hình thức</th>
                            <th class="svc-col-right" data-i18n="admin.colTotal">Tổng tiền</th>
                            <th data-i18n="admin.colTime">Thời gian</th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="sale" items="${shiftData.sales}">
                            <tr>
                                <td><strong>#<c:out value="${sale.bookingCode}"/></strong></td>
                                <td>
                                    <c:out value="${sale.movieTitle}"/>
                                    <small class="svc-admin-muted" style="display: block;">${sale.startTime} · <c:out value="${sale.roomName}"/></small>
                                </td>
                                <td><strong><c:out value="${sale.seatLabels}"/></strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty sale.comboSummary}">
                                            <span class="svc-movie-title"
                                                  data-title-vi="<c:out value='${sale.comboSummary}'/>"
                                                  data-title-en="<c:out value='${sale.comboSummaryEn}'/>"><c:out value="${sale.comboSummary}"/></span>
                                        </c:when>
                                        <c:otherwise><span class="svc-admin-muted">-</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${sale.paymentMethod == 'COUNTER_QR'}">
                                            <span class="svc-badge-type" data-i18n="admin.pmQr">QR Chuyển khoản</span>
                                        </c:when>
                                        <c:when test="${sale.paymentMethod == 'COUNTER_CARD'}">
                                            <span class="svc-badge-type" data-i18n="admin.pmCard">Thẻ</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-badge-type" data-i18n="admin.pmCash">Tiền mặt</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-right"><strong style="color: var(--svc-gold);"><fmt:formatNumber value="${sale.totalAmount}" type="number" groupingUsed="true"/>đ</strong></td>
                                <td><fmt:formatDate value="${sale.bookingTime}" pattern="HH:mm"/></td>
                                <td class="svc-col-center">
                                    <div class="svc-action-group" style="justify-content: center;">
                                        <a href="${pageContext.request.contextPath}/staff/receipt?code=${sale.bookingCode}"
                                           class="svc-icon-btn svc-icon-btn--edit"
                                           title="In lại hóa đơn">
                                            <i class="ti ti-printer"></i>
                                        </a>
                                        <form method="post" action="${pageContext.request.contextPath}/staff/pos"
                                              class="svc-admin-confirm-form"
                                              data-confirm-type="cancel-order"
                                              data-target-name="#${sale.bookingCode}"
                                              style="display: inline;">
                                            <input type="hidden" name="action" value="cancel">
                                            <input type="hidden" name="cancelBookingCode" value="${sale.bookingCode}">
                                            <input type="hidden" name="date" value="${showDate}">
                                            <button type="submit"
                                                    class="svc-icon-btn svc-icon-btn--delete"
                                                    ${sale.checkedIn ? 'disabled' : ''}
                                                    title="${sale.checkedIn ? 'Đã soát vé' : 'Hủy vé tại quầy'}">
                                                <i class="ti ti-x"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="svc-admin-mobile-cards" style="margin-top: 14px;">
                <c:forEach var="sale" items="${shiftData.sales}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <strong>#<c:out value="${sale.bookingCode}"/></strong>
                            <span class="svc-admin-muted"><fmt:formatDate value="${sale.bookingTime}" pattern="HH:mm"/></span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colMovie">Phim</span>
                            <strong><c:out value="${sale.movieTitle}"/></strong>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colSlot">Suất chiếu</span>
                            <span>${sale.startTime} · <c:out value="${sale.roomName}"/></span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.seatsLabel">Ghế</span>
                            <strong><c:out value="${sale.seatLabels}"/></strong>
                        </div>
                        <c:if test="${not empty sale.comboSummary}">
                            <div class="svc-admin-mcard-row">
                                <span data-i18n="admin.comboItemsLabel">Bắp nước</span>
                                <span class="svc-movie-title"
                                      data-title-vi="<c:out value='${sale.comboSummary}'/>"
                                      data-title-en="<c:out value='${sale.comboSummaryEn}'/>"><c:out value="${sale.comboSummary}"/></span>
                            </div>
                        </c:if>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.colMethod">Hình thức</span>
                            <span>
                                <c:choose>
                                    <c:when test="${sale.paymentMethod == 'COUNTER_QR'}">
                                        <span class="svc-badge-type" data-i18n="admin.pmQr">QR Chuyển khoản</span>
                                    </c:when>
                                    <c:when test="${sale.paymentMethod == 'COUNTER_CARD'}">
                                        <span class="svc-badge-type" data-i18n="admin.pmCard">Thẻ</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="svc-badge-type" data-i18n="admin.pmCash">Tiền mặt</span>
                                    </c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="svc-admin-mcard-foot">
                            <strong style="color: var(--svc-gold);"><fmt:formatNumber value="${sale.totalAmount}" type="number" groupingUsed="true"/>đ</strong>
                            <div class="svc-action-group">
                                <a href="${pageContext.request.contextPath}/staff/receipt?code=${sale.bookingCode}"
                                   class="svc-icon-btn svc-icon-btn--edit"
                                   title="In lại hóa đơn">
                                    <i class="ti ti-printer"></i>
                                </a>
                                <form method="post" action="${pageContext.request.contextPath}/staff/pos"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="cancel-order"
                                      data-target-name="#${sale.bookingCode}"
                                      style="display: inline;">
                                    <input type="hidden" name="action" value="cancel">
                                    <input type="hidden" name="cancelBookingCode" value="${sale.bookingCode}">
                                    <input type="hidden" name="date" value="${showDate}">
                                    <button type="submit"
                                            class="svc-icon-btn svc-icon-btn--delete"
                                            ${sale.checkedIn ? 'disabled' : ''}
                                            title="${sale.checkedIn ? 'Đã soát vé' : 'Hủy vé tại quầy'}">
                                        <i class="ti ti-x"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</section>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
