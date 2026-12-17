<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.combosTitle">Quản Lý Combo Bắp Nước</h1>
    <div class="svc-admin-head-actions">
        <button type="button" id="svcOpenAddComboBtn" class="svc-admin-btn-primary">
            <i class="ti ti-plus"></i>
            <span data-i18n="admin.addComboBtn">Thêm Combo Mới</span>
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
                    <th data-i18n="admin.colComboCode">Mã</th>
                    <th data-i18n="admin.colComboName">Tên Combo</th>
                    <th data-i18n="admin.colComboDesc">Mô tả</th>
                    <th class="svc-col-center" data-i18n="admin.colPrice">Giá bán</th>
                    <th class="svc-col-center" data-i18n="admin.colStatus">Trạng thái</th>
                    <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="c" items="${combos}">
                    <tr>
                        <td><strong><c:out value="${c.comboCode}"/></strong></td>
                        <td>
                            <div style="display: flex; align-items: center; gap: 10px;">
                                <c:if test="${not empty c.imageUrl}">
                                    <img src="${c.imageUrl}" alt="" style="width: 40px; height: 40px; border-radius: 8px; object-fit: cover;">
                                </c:if>
                                <div>
                                    <strong class="svc-movie-title"
                                            data-title-vi="<c:out value='${c.comboName}'/>"
                                            data-title-en="<c:out value='${c.comboNameEn}'/>"><c:out value="${c.comboName}"/></strong>
                                    <c:if test="${not empty c.badgeText}">
                                        <div><span class="svc-badge-type"><c:out value="${c.badgeText}"/></span></div>
                                    </c:if>
                                </div>
                            </div>
                        </td>
                        <td style="max-width: 280px; color: #9ca3af;" class="svc-movie-title"
                            data-title-vi="<c:out value='${c.description}'/>"
                            data-title-en="<c:out value='${c.descriptionEn}'/>"><c:out value="${c.description}"/></td>
                        <td class="svc-col-center" style="color: var(--svc-gold); font-weight: 700;">
                            <fmt:formatNumber value="${c.price}" type="number" groupingUsed="true"/>đ
                        </td>
                        <td class="svc-col-center">
                            <c:choose>
                                <c:when test="${c.status}">
                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.statusOpen">Mở bán</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.disabledStatus">Tạm ẩn</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="svc-col-center">
                            <div class="svc-action-group">
                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-combo-btn"
                                        data-combo-id="${c.comboId}"
                                        data-combo-code="<c:out value='${c.comboCode}'/>"
                                        data-combo-name="<c:out value='${c.comboName}'/>"
                                        data-combo-name-en="<c:out value='${c.comboNameEn}'/>"
                                        data-combo-desc="<c:out value='${c.description}'/>"
                                        data-combo-desc-en="<c:out value='${c.descriptionEn}'/>"
                                        data-combo-price="${c.price}"
                                        data-combo-image="<c:out value='${c.imageUrl}'/>"
                                        data-combo-badge="<c:out value='${c.badgeText}'/>"
                                        title="Edit">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/combos"
                                      class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                      data-target-name="<c:out value='${c.comboName}'/>">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="comboId" value="${c.comboId}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--lock" title="Toggle">
                                        <i class="ti ${c.status ? 'ti-eye-off' : 'ti-eye'}"></i>
                                    </button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/combos"
                                      class="svc-admin-confirm-form" data-confirm-type="delete"
                                      data-target-name="<c:out value='${c.comboName}'/>">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="comboId" value="${c.comboId}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete" ${c.usageCount > 0 ? 'disabled' : ''}>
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
        <c:forEach var="c" items="${combos}">
            <article class="svc-admin-mcard">
                <div class="svc-admin-mcard-head">
                    <strong class="svc-movie-title"
                            data-title-vi="<c:out value='${c.comboName}'/>"
                            data-title-en="<c:out value='${c.comboNameEn}'/>"><c:out value="${c.comboName}"/></strong>
                    <span class="svc-tx-status ${c.status ? 'svc-tx-status--paid' : 'svc-tx-status--cancelled'}"
                          data-i18n="${c.status ? 'admin.statusOpen' : 'admin.disabledStatus'}">${c.status ? 'Mở bán' : 'Tạm ẩn'}</span>
                </div>
                <div style="font-size: 0.82rem; color: #9ca3af;"><c:out value="${c.description}"/></div>
                <div class="svc-admin-mcard-foot">
                    <strong style="color: var(--svc-gold);"><fmt:formatNumber value="${c.price}" type="number" groupingUsed="true"/>đ</strong>
                    <div class="svc-action-group">
                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-combo-btn"
                                data-combo-id="${c.comboId}"
                                data-combo-code="<c:out value='${c.comboCode}'/>"
                                data-combo-name="<c:out value='${c.comboName}'/>"
                                data-combo-name-en="<c:out value='${c.comboNameEn}'/>"
                                data-combo-desc="<c:out value='${c.description}'/>"
                                data-combo-desc-en="<c:out value='${c.descriptionEn}'/>"
                                data-combo-price="${c.price}"
                                data-combo-image="<c:out value='${c.imageUrl}'/>"
                                data-combo-badge="<c:out value='${c.badgeText}'/>">
                            <i class="ti ti-pencil"></i>
                        </button>
                        <form method="post" action="${pageContext.request.contextPath}/admin/combos"
                              class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                              data-target-name="<c:out value='${c.comboName}'/>">
                            <input type="hidden" name="action" value="toggle">
                            <input type="hidden" name="comboId" value="${c.comboId}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--lock"><i class="ti ${c.status ? 'ti-eye-off' : 'ti-eye'}"></i></button>
                        </form>
                        <form method="post" action="${pageContext.request.contextPath}/admin/combos"
                              class="svc-admin-confirm-form" data-confirm-type="delete"
                              data-target-name="<c:out value='${c.comboName}'/>">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="comboId" value="${c.comboId}">
                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete" ${c.usageCount > 0 ? 'disabled' : ''}>
                                <i class="ti ti-trash"></i>
                            </button>
                        </form>
                    </div>
                </div>
            </article>
        </c:forEach>
    </div>
</section>

<div class="svc-admin-modal-backdrop" id="svcComboModal">
    <div class="svc-admin-modal svc-admin-modal--lg">
        <div class="svc-admin-modal-head">
            <h3 class="svc-admin-modal-title" id="svcComboModalTitle" data-i18n="admin.addComboBtn">Thêm Combo Mới</h3>
            <button type="button" class="svc-icon-btn svc-actor-close-btn" id="svcCloseComboModalBtn"><i class="ti ti-x"></i></button>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/admin/combos" id="svcComboForm">
            <input type="hidden" name="action" id="svcComboAction" value="add">
            <input type="hidden" name="comboId" id="svcComboId" value="">
            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.colComboCode">Mã Combo *</label>
                    <input type="text" name="comboCode" id="svcComboCode" required placeholder="VD: COMBO_VIP">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.colPrice">Giá bán (VNĐ) *</label>
                    <input type="number" name="price" id="svcComboPrice" min="0" step="1000" required placeholder="VD: 89000">
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldComboNameVi">Tên Combo (VI) *</label>
                    <input type="text" name="comboName" id="svcComboName" required>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldComboNameEn">Tên Combo (EN)</label>
                    <input type="text" name="comboNameEn" id="svcComboNameEn">
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldComboDescVi">Mô tả (VI)</label>
                    <input type="text" name="description" id="svcComboDesc">
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldComboDescEn">Mô tả (EN)</label>
                    <input type="text" name="descriptionEn" id="svcComboDescEn">
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 12px;">
                <div class="svc-admin-field">
                    <label>Badge</label>
                    <input type="text" name="badgeText" id="svcComboBadge" placeholder="VD: BEST SELLER">
                </div>
                <div class="svc-admin-field">
                    <label>Image URL</label>
                    <input type="url" name="imageUrl" id="svcComboImage" placeholder="https://...">
                </div>
            </div>
            <div class="svc-img-preview-row">
                <img id="svcComboPreviewImg" class="svc-img-preview-thumb"
                     src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg" alt="Combo preview">
                <div>
                    <div id="svcComboPreviewStatus" class="svc-actor-preview-status"></div>
                    <div id="svcComboImgError" class="svc-field-error" style="display: none;"></div>
                </div>
            </div>
            <div class="svc-admin-form-actions">
                <button type="button" class="svc-admin-btn-ghost" id="svcCancelComboModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
