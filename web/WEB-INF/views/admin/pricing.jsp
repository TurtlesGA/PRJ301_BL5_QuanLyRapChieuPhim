<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/themes/dark.css">

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.pricingTitle">Quản Lý Giá Vé Động</h1>
    <div class="svc-admin-head-actions">
        <button type="button" id="svcOpenAddPricingBtn" class="svc-admin-btn-primary">
            <i class="ti ti-plus"></i>
            <span data-i18n="admin.addRuleBtn">Thêm Quy Tắc Mới</span>
        </button>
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

<section class="svc-admin-card">
    <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
        <table class="svc-admin-table">
            <thead>
                <tr>
                    <th data-i18n="admin.colRuleCode">Mã quy tắc</th>
                    <th data-i18n="admin.colRuleName">Tên quy tắc</th>
                    <th class="svc-col-center" data-i18n="admin.colRuleType">Nhóm</th>
                    <th class="svc-col-center" data-i18n="admin.colCondition">Điều kiện</th>
                    <th class="svc-col-center" data-i18n="admin.colAdjustment">Mức điều chỉnh</th>
                    <th class="svc-col-center" data-i18n="admin.colStatus">Trạng thái</th>
                    <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="r" items="${rules}">
                    <tr>
                        <td><code><c:out value="${r.ruleCode}"/></code></td>
                        <td>
                            <strong class="svc-movie-title"
                                    data-title-vi="<c:out value='${r.ruleName}'/>"
                                    data-title-en="<c:out value='${r.ruleNameEn}'/>"><c:out value="${r.ruleName}"/></strong>
                        </td>
                        <td class="svc-col-center"><span class="svc-badge-type">${r.ruleType}</span></td>
                        <td class="svc-col-center"><code>${r.conditionKey}</code></td>
                        <td class="svc-col-center" style="color: var(--svc-gold); font-weight: 700;">
                            <c:choose>
                                <c:when test="${r.adjustmentType == 'PERCENT'}">
                                    ${r.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${r.adjustmentValue}" maxFractionDigits="1"/>%
                                </c:when>
                                <c:otherwise>
                                    ${r.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${r.adjustmentValue}" type="number" groupingUsed="true"/>đ
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="svc-col-center">
                            <c:choose>
                                <c:when test="${r.active}">
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.disabledStatus">Tạm tắt</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="svc-col-center">
                            <div class="svc-action-group">
                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-pricing-btn"
                                        data-rule-id="${r.ruleId}"
                                        data-rule-code="<c:out value='${r.ruleCode}'/>"
                                        data-rule-type="${r.ruleType}"
                                        data-condition-key="<c:out value='${r.conditionKey}'/>"
                                        data-rule-name="<c:out value='${r.ruleName}'/>"
                                        data-rule-name-en="<c:out value='${r.ruleNameEn}'/>"
                                        data-adj-type="${r.adjustmentType}"
                                        data-adj-val="${r.adjustmentValue}"
                                        title="Edit">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/pricing"
                                      class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                      data-target-name="<c:out value='${r.ruleName}'/>">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="ruleId" value="${r.ruleId}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--lock" title="Toggle">
                                        <i class="ti ${r.active ? 'ti-toggle-right' : 'ti-toggle-left'}"></i>
                                    </button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/pricing"
                                      class="svc-admin-confirm-form" data-confirm-type="delete"
                                      data-target-name="<c:out value='${r.ruleName}'/>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="ruleId" value="${r.ruleId}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete" title="Delete">
                                        <i class="ti ti-trash"></i>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="svc-admin-mobile-cards">
        <c:forEach var="r" items="${rules}">
            <article class="svc-admin-mcard">
                <div class="svc-admin-mcard-head">
                    <strong class="svc-movie-title"
                            data-title-vi="<c:out value='${r.ruleName}'/>"
                            data-title-en="<c:out value='${r.ruleNameEn}'/>"><c:out value="${r.ruleName}"/></strong>
                    <span class="svc-badge-type">${r.ruleType}</span>
                </div>
                <div class="svc-admin-mcard-row">
                    <span data-i18n="admin.colAdjustment">Điều chỉnh</span>
                    <strong style="color: var(--svc-gold);">
                        <c:choose>
                            <c:when test="${r.adjustmentType == 'PERCENT'}">
                                ${r.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${r.adjustmentValue}" maxFractionDigits="1"/>%
                            </c:when>
                            <c:otherwise>
                                ${r.adjustmentValue > 0 ? '+' : ''}<fmt:formatNumber value="${r.adjustmentValue}" type="number" groupingUsed="true"/>đ
                            </c:otherwise>
                        </c:choose>
                    </strong>
                </div>
                <div class="svc-admin-mcard-foot">
                    <span class="svc-tx-status ${r.active ? 'svc-tx-status--paid' : 'svc-tx-status--cancelled'}"
                          data-i18n="${r.active ? 'admin.activeStatus' : 'admin.disabledStatus'}">${r.active ? 'Hoạt động' : 'Tạm tắt'}</span>
                    <div class="svc-action-group">
                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-pricing-btn"
                                data-rule-id="${r.ruleId}"
                                data-rule-code="<c:out value='${r.ruleCode}'/>"
                                data-rule-type="${r.ruleType}"
                                data-condition-key="<c:out value='${r.conditionKey}'/>"
                                data-rule-name="<c:out value='${r.ruleName}'/>"
                                data-rule-name-en="<c:out value='${r.ruleNameEn}'/>"
                                data-adj-type="${r.adjustmentType}"
                                data-adj-val="${r.adjustmentValue}">
                            <i class="ti ti-pencil"></i>
                        </button>
                        <form method="post" action="${pageContext.request.contextPath}/admin/pricing"
                              class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                              data-target-name="<c:out value='${r.ruleName}'/>">
                            <input type="hidden" name="action" value="toggle">
                            <input type="hidden" name="ruleId" value="${r.ruleId}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--lock"><i class="ti ${r.active ? 'ti-toggle-right' : 'ti-toggle-left'}"></i></button>
                        </form>
                        <form method="post" action="${pageContext.request.contextPath}/admin/pricing"
                              class="svc-admin-confirm-form" data-confirm-type="delete"
                              data-target-name="<c:out value='${r.ruleName}'/>">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="ruleId" value="${r.ruleId}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete"><i class="ti ti-trash"></i></button>
                        </form>
                    </div>
                </div>
            </article>
        </c:forEach>
    </div>
</section>

<div class="svc-admin-modal-backdrop" id="svcPricingModal">
    <div class="svc-admin-modal svc-admin-modal--lg">
        <div class="svc-admin-modal-head">
            <h3 class="svc-admin-modal-title" id="svcPricingModalTitle" data-i18n="admin.editRuleTitle">Chỉnh Sửa Quy Tắc Giá</h3>
            <button type="button" class="svc-icon-btn svc-actor-close-btn" id="svcClosePricingModalBtn"><i class="ti ti-x"></i></button>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/admin/pricing">
            <input type="hidden" name="action" id="svcPricingAction" value="edit">
            <input type="hidden" name="ruleId" id="svcPricingRuleId" value="">
            <div class="svc-admin-form-grid" id="svcPricingAddOnlyFields" style="margin-bottom: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.colRuleCode">Mã quy tắc *</label>
                    <input type="text" name="ruleCode" id="svcPricingRuleCode" placeholder="VD: EARLY_BIRD">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.colRuleType">Nhóm *</label>
                    <select name="ruleType" id="svcPricingRuleType">
                        <option value="TIME_SLOT">TIME_SLOT</option>
                        <option value="DAY_TYPE">DAY_TYPE</option>
                        <option value="AUDIENCE">AUDIENCE</option>
                    </select>
                </div>
            </div>

            <div id="svcPricingCondTime" class="svc-admin-form-grid-3" style="margin-bottom: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldTimeStart">Từ giờ (24h) *</label>
                    <input type="text" name="timeStart" id="svcPricingTimeStart" value="08:00"
                           inputmode="numeric" maxlength="5" placeholder="VD: 10:00"
                           pattern="^([01]?[0-9]|2[0-3]):[0-5][0-9]$">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldTimeEnd">Đến giờ (24h) *</label>
                    <input type="text" name="timeEnd" id="svcPricingTimeEnd" value="15:40"
                           inputmode="numeric" maxlength="5" placeholder="VD: 15:40"
                           pattern="^([01]?[0-9]|2[0-3]):[0-5][0-9]$">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldTimeDate">Ngày áp dụng (tùy chọn)</label>
                    <input type="text" name="timeDate" id="svcPricingTimeDate"
                           class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                           pattern="^$|^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$">
                </div>
            </div>

            <div id="svcPricingCondDay" style="display: none; margin-bottom: 12px;">
                <div class="svc-admin-form-grid-3">
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldDayMode">Kiểu ngày *</label>
                        <select name="dayMode" id="svcPricingDayMode">
                            <option value="WEEKDAY" data-i18n="admin.dayModeWeekday">Ngày trong tuần (T2 - T5)</option>
                            <option value="WEEKEND" data-i18n="admin.dayModeWeekend">Cuối tuần (T6 - CN)</option>
                            <option value="RANGE" data-i18n="admin.dayModeRange">Khoảng ngày (A → B)</option>
                        </select>
                    </div>
                    <div class="svc-admin-field svc-day-range-field" style="display: none;">
                        <label data-i18n="admin.fieldDateStart">Từ ngày (A) *</label>
                        <input type="text" name="dateStart" id="svcPricingDateStart"
                               class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                               pattern="^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$">
                    </div>
                    <div class="svc-admin-field svc-day-range-field" style="display: none;">
                        <label data-i18n="admin.fieldDateEnd">Đến ngày (B) *</label>
                        <input type="text" name="dateEnd" id="svcPricingDateEnd"
                               class="svc-dmy-picker" inputmode="numeric" maxlength="10" placeholder="dd/mm/yyyy"
                               pattern="^([0-2]?[0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$">
                    </div>
                </div>
            </div>

            <div id="svcPricingCondAudience" style="display: none; margin-bottom: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldAudienceCode">Mã đối tượng *</label>
                    <input type="text" name="conditionKey" id="svcPricingConditionKey" placeholder="VD: SENIOR, CHILD, U22_STUDENT">
                </div>
            </div>
            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldRuleNameVi">Tên quy tắc (VI) *</label>
                    <input type="text" name="ruleName" id="svcPricingRuleName" required>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldRuleNameEn">Tên quy tắc (EN)</label>
                    <input type="text" name="ruleNameEn" id="svcPricingRuleNameEn">
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldAdjType">Kiểu điều chỉnh</label>
                    <select name="adjustmentType" id="svcPricingAdjType">
                        <option value="FIXED">FIXED (VNĐ)</option>
                        <option value="PERCENT">PERCENT (%)</option>
                    </select>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.colAdjustment">Giá trị điều chỉnh *</label>
                    <div id="svcPricingFixedWrap">
                        <input type="number" name="adjustmentValue" id="svcPricingAdjVal" step="1" required>
                        <small class="svc-field-hint" data-i18n="admin.adjHint">Số dương (+) là phụ thu, số âm (-) là giảm giá</small>
                    </div>
                    <div id="svcPricingPercentWrap" style="display: none; margin-top: 6px;">
                        <div style="display: flex; justify-content: flex-end; margin-bottom: 6px;">
                            <span id="svcPricingPercentBadge"
                                  style="font-size: 0.86rem; font-weight: 700; font-variant-numeric: tabular-nums; color: #34d399; white-space: nowrap;">Giảm 10%</span>
                        </div>
                        <input type="range" id="svcPricingPercentSlider" min="-100" max="100" step="1" value="-10"
                               style="width: 100%; margin: 0; padding: 0; border: 0; background: transparent; accent-color: #f59e0b; cursor: pointer;">
                    </div>
                </div>
            </div>
            <div class="svc-admin-form-actions">
                <button type="button" class="svc-admin-btn-ghost" id="svcCancelPricingModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
