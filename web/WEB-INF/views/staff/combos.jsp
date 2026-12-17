<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <div>
        <h1 class="svc-admin-page-title" data-i18n="admin.staffCombosTitle">Bán Bắp Nước / Combo</h1>
        <p class="svc-admin-muted" style="margin: 4px 0 0;" data-i18n="admin.staffCombosHint">
            Chọn combo bắp nước (tối đa 8 phần mỗi loại) và chọn phương thức thanh toán tại quầy.
        </p>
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

<section class="svc-admin-card" style="margin-bottom: 20px;">
    <c:choose>
        <c:when test="${empty activeCombos}">
            <p class="svc-admin-muted" style="margin: 0;" data-i18n="admin.noCombos">Chưa có combo bắp nước nào đang mở bán.</p>
        </c:when>
        <c:otherwise>
            <div class="svc-staff-combo-grid" id="svcStaffComboGrid">
                <c:forEach var="cb" items="${activeCombos}">
                    <div class="svc-pos-combo-item svc-staff-combo-card"
                         data-combo-id="${cb.comboId}"
                         data-price="${cb.price}"
                         data-name-vi="<c:out value='${cb.comboName}'/>"
                         data-name-en="<c:out value='${not empty cb.comboNameEn ? cb.comboNameEn : cb.comboName}'/>">
                        <div class="svc-staff-combo-thumb">
                            <img src="<c:out value='${not empty cb.imageUrl ? cb.imageUrl : pageContext.request.contextPath.concat("/assets/images/svc-logo.jpg")}'/>"
                                 alt="<c:out value='${cb.comboName}'/>">
                            <c:if test="${not empty cb.badgeText}">
                                <span class="svc-staff-combo-badge"><c:out value="${cb.badgeText}"/></span>
                            </c:if>
                        </div>
                        <div class="svc-staff-combo-body">
                            <strong class="svc-staff-combo-name svc-movie-title"
                                    data-title-vi="<c:out value='${cb.comboName}'/>"
                                    data-title-en="<c:out value='${not empty cb.comboNameEn ? cb.comboNameEn : cb.comboName}'/>">
                                <c:out value="${cb.comboName}"/>
                            </strong>
                            <small class="svc-staff-combo-desc svc-movie-desc"
                                   data-desc-vi="<c:out value='${cb.description}'/>"
                                   data-desc-en="<c:out value='${not empty cb.descriptionEn ? cb.descriptionEn : cb.description}'/>">
                                <c:out value="${cb.description}"/>
                            </small>
                            <span class="svc-pos-combo-price">
                                <fmt:formatNumber value="${cb.price}" type="number" groupingUsed="true"/>đ
                            </span>
                        </div>
                        <div class="svc-staff-combo-stepper">
                            <button type="button" class="svc-combo-step-btn svc-combo-minus" aria-label="Decrease">-</button>
                            <span class="svc-combo-qty">0</span>
                            <button type="button" class="svc-combo-step-btn svc-combo-plus" aria-label="Increase">+</button>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <form method="post" action="${pageContext.request.contextPath}/staff/combos" id="svcStaffComboForm" class="svc-seat-summary-bar" style="margin-top: 18px;">
                <input type="hidden" name="comboData" id="svcStaffComboData" value="">

                <div class="svc-seat-summary-left">
                    <div>
                        <span data-i18n="admin.selectedCombosLabel">Combo đã chọn:</span>
                        <strong id="svcStaffComboSummaryText" style="color: var(--svc-gold);">--</strong>
                    </div>
                    <div>
                        <span data-i18n="booking.totalLabel">Tổng tiền:</span>
                        <strong id="svcStaffComboTotalText" style="color: var(--svc-gold);">0đ</strong>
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
                        <button type="submit" id="svcStaffComboSubmitBtn" class="svc-admin-btn-gold" style="height: 42px; padding: 0 22px;" disabled>
                            <i class="ti ti-cup"></i>
                            <span data-i18n="admin.sellCombosBtn">Xuất Đơn Bắp Nước</span>
                        </button>
                    </div>
                </div>
            </form>
        </c:otherwise>
    </c:choose>
</section>

<!-- Modal Thanh Toán QR Tại Quầy (tái sử dụng từ /staff/pos) -->
<div class="svc-admin-modal-backdrop" id="svcPosQrModal" aria-hidden="true" data-showtime-id="COMBO">
    <div class="svc-admin-modal svc-pos-qr-modal" role="dialog" aria-modal="true">
        <div class="svc-admin-modal-head">
            <h2 class="svc-admin-modal-title">
                <i class="ti ti-qrcode" style="color: var(--svc-gold);"></i>
                <span data-i18n="admin.posQrTitle">Thanh Toán Chuyển Khoản QR Tại Quầy</span>
            </h2>
            <button type="button" class="svc-modal-close" id="svcPosQrCloseBtn" aria-label="Close">
                <i class="ti ti-x"></i>
            </button>
        </div>

        <div class="svc-pos-qr-grid">
            <div class="svc-pos-qr-left">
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
                            <span class="svc-pos-qr-note-pill" id="svcPosQrNote">SVC COMBO</span>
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

<c:if test="${not empty orderCode}">
    <section class="svc-admin-card" style="margin-bottom: 20px;">
        <div class="svc-admin-sec-head" style="margin-bottom: 0;">
            <div>
                <span data-i18n="admin.colCode">Mã đơn</span>:
                <strong style="color: var(--svc-gold); font-size: 1.1rem;">#<c:out value="${orderCode}"/></strong>
            </div>
            <a href="${pageContext.request.contextPath}/staff/receipt?code=${orderCode}" class="svc-admin-btn-primary">
                <i class="ti ti-printer"></i>
                <span data-i18n="admin.printReceiptBtn">Xem &amp; In Hóa Đơn</span>
            </a>
        </div>
    </section>
</c:if>

<!-- ĐƠN BẮP NƯỚC BÁN TRONG CA (HÔM NAY) -->
<section class="svc-admin-card">
    <div class="svc-admin-sec-head">
        <div>
            <h2 class="svc-admin-sec-title" style="margin: 0;" data-i18n="admin.shiftComboSalesTitle">Đơn Bắp Nước Bán Trong Ca (Hôm Nay)</h2>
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
            <p class="svc-admin-muted" style="margin: 12px 0 0;" data-i18n="admin.noShiftComboSales">Chưa có đơn bắp nước riêng nào trong ca hôm nay.</p>
        </c:when>
        <c:otherwise>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive" style="margin-top: 14px;">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th data-i18n="admin.colCode">Mã đơn</th>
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
                                <td><strong>#<c:out value="${sale.orderCode}"/></strong></td>
                                <td>
                                    <span class="svc-movie-title"
                                          data-title-vi="<c:out value='${sale.comboSummary}'/>"
                                          data-title-en="<c:out value='${sale.comboSummaryEn}'/>"><c:out value="${sale.comboSummary}"/></span>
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
                                <td><fmt:formatDate value="${sale.createdAt}" pattern="HH:mm"/></td>
                                <td class="svc-col-center">
                                    <div class="svc-action-group" style="justify-content: center;">
                                        <a href="${pageContext.request.contextPath}/staff/receipt?code=${sale.orderCode}"
                                           class="svc-icon-btn svc-icon-btn--edit"
                                           title="In hóa đơn">
                                            <i class="ti ti-printer"></i>
                                        </a>
                                        <form method="post" action="${pageContext.request.contextPath}/staff/combos"
                                              class="svc-admin-confirm-form"
                                              data-confirm-type="cancel-order"
                                              data-target-name="#${sale.orderCode}"
                                              style="display: inline;">
                                            <input type="hidden" name="action" value="cancel">
                                            <input type="hidden" name="cancelOrderCode" value="${sale.orderCode}">
                                            <button type="submit"
                                                    class="svc-icon-btn svc-icon-btn--delete"
                                                    title="Hủy đơn">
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
                            <strong>#<c:out value="${sale.orderCode}"/></strong>
                            <span class="svc-admin-muted"><fmt:formatDate value="${sale.createdAt}" pattern="HH:mm"/></span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.comboItemsLabel">Bắp nước</span>
                            <span class="svc-movie-title"
                                  data-title-vi="<c:out value='${sale.comboSummary}'/>"
                                  data-title-en="<c:out value='${sale.comboSummaryEn}'/>"><c:out value="${sale.comboSummary}"/></span>
                        </div>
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
                                <a href="${pageContext.request.contextPath}/staff/receipt?code=${sale.orderCode}"
                                   class="svc-icon-btn svc-icon-btn--edit"
                                   title="In hóa đơn">
                                    <i class="ti ti-printer"></i>
                                </a>
                                <form method="post" action="${pageContext.request.contextPath}/staff/combos"
                                      class="svc-admin-confirm-form"
                                      data-confirm-type="cancel-order"
                                      data-target-name="#${sale.orderCode}"
                                      style="display: inline;">
                                    <input type="hidden" name="action" value="cancel">
                                    <input type="hidden" name="cancelOrderCode" value="${sale.orderCode}">
                                    <button type="submit"
                                            class="svc-icon-btn svc-icon-btn--delete"
                                            title="Hủy đơn">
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
