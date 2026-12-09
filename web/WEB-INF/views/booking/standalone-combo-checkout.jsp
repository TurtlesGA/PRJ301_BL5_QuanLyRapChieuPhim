<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-booking-page">
    <div class="svc-container" style="max-width: 1080px;">
        <c:if test="${not empty checkoutError}">
            <div class="svc-seat-alert visible" style="margin-bottom: 16px;">
                <i class="ti ti-alert-triangle"></i>
                <span><c:out value="${checkoutError}"/></span>
            </div>
        </c:if>

        <div class="svc-checkout-grid">
            <div class="svc-checkout-left">
                <section class="svc-checkout-card">
                    <h2 class="svc-checkout-heading" data-i18n="booking.paymentInfoTitle">Thông tin thanh toán</h2>
                    <div class="svc-tx-table-wrap">
                        <table class="svc-tx-table">
                            <thead>
                                <tr>
                                    <th data-i18n="booking.colItem">Danh mục</th>
                                    <th data-i18n="booking.colQty">Số lượng</th>
                                    <th data-i18n="booking.colTotal">Tổng tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${selectedCombos}">
                                    <tr>
                                        <td class="svc-movie-title"
                                            data-title-vi="<c:out value='${item.combo.comboName}'/>"
                                            data-title-en="<c:out value='${item.combo.comboNameEn}'/>">
                                            <c:out value="${item.combo.comboName}"/>
                                        </td>
                                        <td><c:out value="${item.quantity}"/></td>
                                        <td style="color: var(--svc-gold); font-weight: 700;">
                                            <fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true"/>đ
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </section>
            </div>

            <aside class="svc-checkout-card svc-checkout-right">
                <h2 class="svc-checkout-heading" data-i18n="booking.paymentMethodTitle">Phương thức thanh toán</h2>
                <div class="svc-pm-list">
                    <label class="svc-pm-option active">
                        <input type="radio" name="pmRadio" value="VietQR" checked>
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/vietqr.png" alt="VietQR" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">VietQR</span>
                    </label>
                    <label class="svc-pm-option">
                        <input type="radio" name="pmRadio" value="VNPAY">
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/vnpay.png" alt="VNPAY" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">VNPAY</span>
                    </label>
                    <label class="svc-pm-option">
                        <input type="radio" name="pmRadio" value="Viettel Money">
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/viettel-money.png" alt="Viettel Money" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">Viettel Money</span>
                    </label>
                    <label class="svc-pm-option">
                        <input type="radio" name="pmRadio" value="MoMo">
                        <span class="svc-pm-logo-box">
                            <img src="${pageContext.request.contextPath}/assets/images/payment/momo.webp" alt="MoMo" class="svc-pm-logo-img">
                        </span>
                        <span class="svc-pm-name">MoMo</span>
                    </label>
                </div>

                <div class="svc-cost-breakdown">
                    <div class="svc-cost-row svc-cost-total">
                        <strong data-i18n="booking.grandTotalLabel">Tổng cộng</strong>
                        <strong style="color: var(--svc-gold); font-size: 1.2rem;">
                            <fmt:formatNumber value="${totalAmount}" type="number" groupingUsed="true"/>đ
                        </strong>
                    </div>
                </div>

                <form id="svcCheckoutForm" action="${pageContext.request.contextPath}/combos/qr" method="post">
                    <input type="hidden" name="comboData" value="<c:out value='${comboData}'/>">
                    <input type="hidden" name="paymentMethod" id="svcCheckoutPmInput" value="VietQR">

                    <label class="svc-terms-check">
                        <input type="checkbox" name="agreeTerms" id="svcAgreeTermsCheckbox" value="true">
                        <span>
                            <span data-i18n="booking.agreePrefix">Tôi xác nhận các thông tin đã chính xác và đồng ý với</span>
                            <a href="${pageContext.request.contextPath}/info?page=payment-policy" target="_blank" data-i18n="footer.paymentPolicy">Chính Sách Thanh Toán</a>
                            &amp;
                            <a href="${pageContext.request.contextPath}/info?page=transaction-terms" target="_blank" data-i18n="footer.txTerms">Điều Khoản Giao Dịch</a>.
                        </span>
                    </label>

                    <button type="submit" class="svc-btn-red svc-checkout-submit" id="svcConfirmPayBtn" disabled data-i18n="booking.payBtn">Thanh toán</button>
                    <a href="${pageContext.request.contextPath}/combos" class="svc-checkout-back" data-i18n="booking.backBtn">Quay lại</a>
                </form>
            </aside>
        </div>
    </div>
</main>

<script>
document.addEventListener('DOMContentLoaded', function () {
    var radios = document.querySelectorAll('input[name="pmRadio"]');
    var pmInp = document.getElementById('svcCheckoutPmInput');
    var agree = document.getElementById('svcAgreeTermsCheckbox');
    var payBtn = document.getElementById('svcConfirmPayBtn');
    radios.forEach(function (r) {
        r.addEventListener('change', function () {
            if (pmInp) pmInp.value = r.value;
            document.querySelectorAll('.svc-pm-option').forEach(function (o) {
                o.classList.toggle('active', o.contains(r) && r.checked);
            });
        });
    });
    if (agree && payBtn) {
        agree.addEventListener('change', function () {
            payBtn.disabled = !agree.checked;
        });
    }
});
</script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
