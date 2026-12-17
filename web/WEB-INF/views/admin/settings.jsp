<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.settingsTitle">Cài Đặt Hệ Thống</h1>
    <c:if test="${tab == 'faq'}">
        <div class="svc-admin-head-actions">
            <button type="button" id="svcOpenAddFaqBtn" class="svc-admin-btn-primary">
                <i class="ti ti-plus"></i>
                <span data-i18n="admin.addFaqBtn">Thêm Câu Hỏi FAQ</span>
            </button>
        </div>
    </c:if>
</div>

<c:if test="${not empty messageVi}">
    <div class="svc-admin-alert ${msgIsError ? 'svc-admin-alert--err' : 'svc-admin-alert--ok'}">
        <i class="ti ${msgIsError ? 'ti-alert-circle' : 'ti-circle-check'}"></i>
        <span class="svc-bilingual-msg"
              data-msg-vi="<c:out value='${messageVi}'/>"
              data-msg-en="<c:out value='${messageEn}'/>"><c:out value="${messageVi}"/></span>
    </div>
</c:if>

<div class="svc-admin-filter-group" style="margin-bottom: 18px;">
    <a href="${pageContext.request.contextPath}/admin/settings?tab=general"
       class="svc-admin-chip ${tab == 'general' ? 'active' : ''}">
        <i class="ti ti-settings"></i>
        <span data-i18n="admin.tabGeneral">Cấu Hình Chung</span>
    </a>
    <a href="${pageContext.request.contextPath}/admin/settings?tab=theme"
       class="svc-admin-chip ${tab == 'theme' ? 'active' : ''}">
        <i class="ti ti-sparkles"></i>
        <span data-i18n="admin.tabTheme">Giao Diện &amp; Lễ Hội</span>
    </a>
    <a href="${pageContext.request.contextPath}/admin/settings?tab=faq"
       class="svc-admin-chip ${tab == 'faq' ? 'active' : ''}">
        <i class="ti ti-help-circle"></i>
        <span data-i18n="admin.tabFaq">Nội Dung FAQ</span> (${faqCount})
    </a>
    <a href="${pageContext.request.contextPath}/admin/settings?tab=pages"
       class="svc-admin-chip ${tab == 'pages' ? 'active' : ''}">
        <i class="ti ti-file-text"></i>
        <span data-i18n="admin.tabPages">Trang Thông Tin</span> (${infoPageCount})
    </a>
</div>

<c:choose>
    <c:when test="${tab == 'theme'}">
        <form method="post" action="${pageContext.request.contextPath}/admin/settings" id="svcSettingsForm" novalidate>
            <input type="hidden" name="tab" value="theme">
            <section class="svc-admin-card">
                <h2 class="svc-admin-sec-title" style="margin-bottom: 4px;" data-i18n="admin.settingsThemeTitle">Giao Diện Lễ Hội &amp; Ảnh Nền Toàn Trang</h2>
                <p class="svc-field-hint" style="margin-bottom: 14px;" data-i18n="admin.settingsThemeSub">
                    Tùy chỉnh nền và hiệu ứng rơi (tuyết rơi, trái tim rơi, hoa đào...) áp dụng cho toàn bộ website.
                </p>

                <div class="svc-admin-field" style="margin-bottom: 16px;">
                    <label data-i18n="admin.fieldThemePreset">Chủ đề dịp lễ</label>
                    <div class="svc-theme-preset-grid">
                        <label class="svc-theme-preset-card">
                            <input type="radio" name="themePreset" value="DEFAULT" data-default-effect="NONE" ${themePreset == 'DEFAULT' ? 'checked' : ''}>
                            <span class="svc-theme-preset-emoji">🎬</span>
                            <strong data-i18n="admin.presetDefault">Mặc định</strong>
                        </label>
                        <label class="svc-theme-preset-card">
                            <input type="radio" name="themePreset" value="CHRISTMAS" data-default-effect="SNOW" ${themePreset == 'CHRISTMAS' ? 'checked' : ''}>
                            <span class="svc-theme-preset-emoji">🎄</span>
                            <strong data-i18n="admin.presetChristmas">Giáng Sinh</strong>
                        </label>
                        <label class="svc-theme-preset-card">
                            <input type="radio" name="themePreset" value="VALENTINE" data-default-effect="HEARTS" ${themePreset == 'VALENTINE' ? 'checked' : ''}>
                            <span class="svc-theme-preset-emoji">💘</span>
                            <strong data-i18n="admin.presetValentine">Valentine</strong>
                        </label>
                        <label class="svc-theme-preset-card">
                            <input type="radio" name="themePreset" value="TET" data-default-effect="PETALS" ${themePreset == 'TET' ? 'checked' : ''}>
                            <span class="svc-theme-preset-emoji">🧧</span>
                            <strong data-i18n="admin.presetTet">Tết Nguyên Đán</strong>
                        </label>
                        <label class="svc-theme-preset-card">
                            <input type="radio" name="themePreset" value="HALLOWEEN" data-default-effect="AUTUMN" ${themePreset == 'HALLOWEEN' ? 'checked' : ''}>
                            <span class="svc-theme-preset-emoji">🎃</span>
                            <strong data-i18n="admin.presetHalloween">Halloween</strong>
                        </label>
                        <label class="svc-theme-preset-card">
                            <input type="radio" name="themePreset" value="CUSTOM" data-default-effect="STARS" ${themePreset == 'CUSTOM' ? 'checked' : ''}>
                            <span class="svc-theme-preset-emoji">✨</span>
                            <strong data-i18n="admin.presetCustom">Tùy chỉnh</strong>
                        </label>
                    </div>
                </div>

                <div class="svc-admin-form-grid">
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldThemeEffect">Hiệu ứng rơi toàn trang</label>
                        <select name="themeEffect" id="svcThemeEffectSelect">
                            <option value="NONE" ${themeEffect == 'NONE' ? 'selected' : ''} data-i18n="admin.effectNone">Tắt hiệu ứng</option>
                            <option value="SNOW" ${themeEffect == 'SNOW' ? 'selected' : ''} data-i18n="admin.effectSnow">Tuyết rơi (Giáng Sinh)</option>
                            <option value="HEARTS" ${themeEffect == 'HEARTS' ? 'selected' : ''} data-i18n="admin.effectHearts">Trái tim rơi (Valentine)</option>
                            <option value="PETALS" ${themeEffect == 'PETALS' ? 'selected' : ''} data-i18n="admin.effectPetals">Hoa đào / Hoa mai rơi (Tết)</option>
                            <option value="STARS" ${themeEffect == 'STARS' ? 'selected' : ''} data-i18n="admin.effectStars">Sao lấp lánh</option>
                            <option value="AUTUMN" ${themeEffect == 'AUTUMN' ? 'selected' : ''} data-i18n="admin.effectAutumn">Lá thu rơi</option>
                        </select>
                    </div>

                    <div class="svc-admin-field">
                        <label>
                            <span data-i18n="admin.fieldBgOpacity">Độ tối lớp phủ nền</span>:
                            <strong id="svcOpacityLabel" style="color: var(--svc-gold);">${themeBgOpacity}</strong>
                        </label>
                        <input type="range" name="themeBgOpacity" id="svcThemeBgOpacity"
                               min="0.35" max="0.90" step="0.05" value="${empty themeBgOpacity ? '0.72' : themeBgOpacity}"
                               style="width: 100%; accent-color: var(--svc-gold); margin-top: 8px;">
                        <small class="svc-field-hint" data-i18n="admin.bgOpacityHint">Giúp chữ luôn rõ nét khi dùng ảnh nền tùy chỉnh</small>
                    </div>
                </div>

                <div class="svc-admin-field" style="margin-top: 14px;">
                    <label data-i18n="admin.fieldThemeBgUrl">Custom Background URL (Link ảnh nền toàn trang)</label>
                    <div style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                        <input type="url" name="themeBgUrl" id="svcThemeBgUrl" maxlength="500"
                               style="flex: 1 1 320px;"
                               value="<c:out value='${themeBgUrl}'/>"
                               placeholder="https://... (để trống nếu dùng nền mặc định)">
                        <button type="button" id="svcClearThemeBgBtn" class="svc-admin-btn-ghost">
                            <i class="ti ti-eraser"></i>
                            <span data-i18n="admin.clearBgBtn">Xóa ảnh nền</span>
                        </button>
                    </div>
                    <div class="svc-img-preview-row">
                        <img id="svcThemeBgPreviewImg" class="svc-img-preview-thumb" style="width: 84px; height: 52px;"
                             src="${empty themeBgUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : themeBgUrl}"
                             alt="Background preview">
                        <div>
                            <div id="svcThemeBgPreviewStatus" class="svc-actor-preview-status"></div>
                            <div id="svcThemeBgError" class="svc-field-error" style="display: none;"></div>
                        </div>
                    </div>
                </div>

                <div class="svc-admin-form-actions">
                    <button type="submit" class="svc-admin-btn-primary">
                        <i class="ti ti-device-floppy"></i>
                        <span data-i18n="admin.saveSettingsBtn">Lưu Cài Đặt</span>
                    </button>
                </div>
            </section>
        </form>
    </c:when>

    <c:when test="${tab == 'faq'}">
        <section class="svc-admin-card">
            <h2 class="svc-admin-sec-title" style="margin-bottom: 14px;" data-i18n="admin.faqListTitle">Danh Sách Câu Hỏi Thường Gặp (VI / EN)</h2>
            <c:choose>
                <c:when test="${empty faqList}">
                    <div class="svc-tx-empty">
                        <i class="ti ti-help-off" style="font-size: 2rem; color: var(--svc-muted);"></i>
                        <h3 data-i18n="admin.noFaqs">Chưa có câu hỏi FAQ nào</h3>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                        <table class="svc-admin-table">
                            <thead>
                                <tr>
                                    <th class="svc-col-center" data-i18n="admin.colOrder">Thứ tự</th>
                                    <th data-i18n="admin.colFaqCategory">Nhóm chủ đề</th>
                                    <th data-i18n="admin.colFaqQuestion">Câu hỏi (VI / EN)</th>
                                    <th class="svc-col-center" data-i18n="admin.colStatus">Trạng thái</th>
                                    <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="f" items="${faqList}">
                                    <tr>
                                        <td class="svc-col-center"><strong>#${f.sortOrder}</strong></td>
                                        <td>
                                            <span class="svc-badge-type svc-movie-title"
                                                  data-title-vi="<c:out value='${f.categoryVi}'/>"
                                                  data-title-en="<c:out value='${f.categoryEn}'/>"><c:out value="${f.categoryVi}"/></span>
                                        </td>
                                        <td>
                                            <strong class="svc-movie-title"
                                                    data-title-vi="<c:out value='${f.questionVi}'/>"
                                                    data-title-en="<c:out value='${f.questionEn}'/>"><c:out value="${f.questionVi}"/></strong>
                                            <div style="font-size: 0.78rem; color: #9ca3af; margin-top: 2px;" class="svc-movie-title"
                                                 data-title-vi="<c:out value='${f.answerVi}'/>"
                                                 data-title-en="<c:out value='${f.answerEn}'/>"><c:out value="${f.answerVi}"/></div>
                                        </td>
                                        <td class="svc-col-center">
                                            <c:choose>
                                                <c:when test="${f.active}">
                                                    <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hiển thị</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.disabledStatus">Tạm ẩn</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="svc-col-center">
                                            <div class="svc-action-group">
                                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-faq-btn"
                                                        data-faq-id="${f.faqId}"
                                                        data-sort-order="${f.sortOrder}"
                                                        data-cat-vi="<c:out value='${f.categoryVi}'/>"
                                                        data-cat-en="<c:out value='${f.categoryEn}'/>"
                                                        data-q-vi="<c:out value='${f.questionVi}'/>"
                                                        data-q-en="<c:out value='${f.questionEn}'/>"
                                                        data-a-vi="<c:out value='${f.answerVi}'/>"
                                                        data-a-en="<c:out value='${f.answerEn}'/>"
                                                        title="Edit">
                                                    <i class="ti ti-pencil"></i>
                                                </button>
                                                <form method="post" action="${pageContext.request.contextPath}/admin/settings"
                                                      class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                                      data-target-name="<c:out value='${f.questionVi}'/>">
                                                    <input type="hidden" name="action" value="toggleFaq">
                                                    <input type="hidden" name="faqId" value="${f.faqId}">
                                                    <button type="submit" class="svc-icon-btn svc-icon-btn--lock" title="Toggle">
                                                        <i class="ti ${f.active ? 'ti-eye-off' : 'ti-eye'}"></i>
                                                    </button>
                                                </form>
                                                <form method="post" action="${pageContext.request.contextPath}/admin/settings"
                                                      class="svc-admin-confirm-form" data-confirm-type="delete"
                                                      data-target-name="<c:out value='${f.questionVi}'/>">
                                                    <input type="hidden" name="action" value="deleteFaq">
                                                    <input type="hidden" name="faqId" value="${f.faqId}">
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
                        <c:forEach var="f" items="${faqList}">
                            <article class="svc-admin-mcard">
                                <div class="svc-admin-mcard-head">
                                    <strong>#${f.sortOrder} · <c:out value="${f.categoryVi}"/></strong>
                                    <span class="svc-tx-status ${f.active ? 'svc-tx-status--paid' : 'svc-tx-status--cancelled'}"
                                          data-i18n="${f.active ? 'admin.activeStatus' : 'admin.disabledStatus'}">${f.active ? 'Hiển thị' : 'Tạm ẩn'}</span>
                                </div>
                                <div style="font-weight: 700; color: #fff;"><c:out value="${f.questionVi}"/></div>
                                <div style="font-size: 0.82rem; color: #9ca3af;"><c:out value="${f.answerVi}"/></div>
                                <div class="svc-admin-mcard-foot">
                                    <span></span>
                                    <div class="svc-action-group">
                                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-faq-btn"
                                                data-faq-id="${f.faqId}"
                                                data-sort-order="${f.sortOrder}"
                                                data-cat-vi="<c:out value='${f.categoryVi}'/>"
                                                data-cat-en="<c:out value='${f.categoryEn}'/>"
                                                data-q-vi="<c:out value='${f.questionVi}'/>"
                                                data-q-en="<c:out value='${f.questionEn}'/>"
                                                data-a-vi="<c:out value='${f.answerVi}'/>"
                                                data-a-en="<c:out value='${f.answerEn}'/>">
                                            <i class="ti ti-pencil"></i>
                                        </button>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/settings"
                                              class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                              data-target-name="<c:out value='${f.questionVi}'/>">
                                            <input type="hidden" name="action" value="toggleFaq">
                                            <input type="hidden" name="faqId" value="${f.faqId}">
                                            <button type="submit" class="svc-icon-btn svc-icon-btn--lock"><i class="ti ${f.active ? 'ti-eye-off' : 'ti-eye'}"></i></button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/settings"
                                              class="svc-admin-confirm-form" data-confirm-type="delete"
                                              data-target-name="<c:out value='${f.questionVi}'/>">
                                            <input type="hidden" name="action" value="deleteFaq">
                                            <input type="hidden" name="faqId" value="${f.faqId}">
                                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete"><i class="ti ti-trash"></i></button>
                                        </form>
                                    </div>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- FAQ ADD/EDIT MODAL -->
        <div class="svc-admin-modal-backdrop" id="svcFaqModal">
            <div class="svc-admin-modal svc-admin-modal--xl">
                <div class="svc-admin-modal-head">
                    <h3 class="svc-admin-modal-title" id="svcFaqModalTitle" data-i18n="admin.addFaqBtn">Thêm Câu Hỏi FAQ</h3>
                    <button type="button" class="svc-icon-btn svc-actor-close-btn" id="svcCloseFaqModalBtn"><i class="ti ti-x"></i></button>
                </div>
                <form method="post" action="${pageContext.request.contextPath}/admin/settings">
                    <input type="hidden" name="action" id="svcFaqAction" value="addFaq">
                    <input type="hidden" name="faqId" id="svcFaqId" value="">
                    <div class="svc-admin-form-grid-3">
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldCatVi">Nhóm chủ đề (VI) *</label>
                            <input type="text" name="categoryVi" id="svcFaqCatVi" required placeholder="VD: Đặt Vé &amp; Thanh Toán">
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldCatEn">Nhóm chủ đề (EN)</label>
                            <input type="text" name="categoryEn" id="svcFaqCatEn" placeholder="e.g. Booking &amp; Payment">
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.colOrder">Thứ tự</label>
                            <input type="number" name="sortOrder" id="svcFaqOrder" min="1" value="1" required>
                        </div>
                    </div>
                    <div class="svc-admin-form-grid" style="margin-top: 12px;">
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldQVi">Câu hỏi (VI) *</label>
                            <input type="text" name="questionVi" id="svcFaqQVi" required>
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldQEn">Câu hỏi (EN)</label>
                            <input type="text" name="questionEn" id="svcFaqQEn">
                        </div>
                    </div>
                    <div class="svc-admin-form-grid" style="margin-top: 12px;">
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldAVi">Câu trả lời (VI) *</label>
                            <textarea name="answerVi" id="svcFaqAVi" rows="9" required></textarea>
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldAEn">Câu trả lời (EN)</label>
                            <textarea name="answerEn" id="svcFaqAEn" rows="9"></textarea>
                        </div>
                    </div>
                    <div class="svc-admin-form-actions">
                        <button type="button" class="svc-admin-btn-ghost" id="svcCancelFaqModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                        <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
                    </div>
                </form>
            </div>
        </div>
    </c:when>

    <c:when test="${tab == 'pages'}">
        <section class="svc-admin-card">
            <h2 class="svc-admin-sec-title" style="margin-bottom: 4px;" data-i18n="admin.pagesListTitle">Quản Lý Nội Dung Trang Thông Tin</h2>
            <p class="svc-field-hint" style="margin-bottom: 16px;" data-i18n="admin.pagesDesc">
                Tùy chỉnh tiêu đề, nội dung song ngữ và ảnh minh họa từ Giới Thiệu đến Quy Định Tại Rạp Phim. Trang chưa chỉnh sửa sẽ giữ nguyên giao diện mặc định.
            </p>

            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th data-i18n="admin.pagesColPage">Trang</th>
                            <th data-i18n="admin.pagesColTitle">Tiêu Đề Hiện Tại</th>
                            <th data-i18n="admin.colStatus">Trạng thái</th>
                            <th class="is-center" data-i18n="admin.colActions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${infoPages}">
                            <tr>
                                <td>${p.sortOrder}</td>
                                <td>
                                    <div style="font-weight: 700; color: #fff;"><c:out value="${p.labelVi}"/></div>
                                    <div style="font-size: 0.78rem; color: #9ca3af;"><c:out value="${p.labelEn}"/> · <code>?page=${p.pageKey}</code></div>
                                </td>
                                <td>
                                    <div style="color: #e5e7eb;"><c:out value="${p.titleVi}"/></div>
                                    <div style="font-size: 0.78rem; color: #9ca3af;"><c:out value="${p.titleEn}"/></div>
                                </td>
                                <td>
                                    <span class="svc-tx-status ${p.isCustom ? 'svc-tx-status--paid' : 'svc-tx-status--pending'}"
                                          data-i18n="${p.isCustom ? 'admin.pagesStatusCustom' : 'admin.pagesStatusDefault'}">
                                        ${p.isCustom ? 'Đã tùy chỉnh' : 'Mặc định'}
                                    </span>
                                </td>
                                <td class="is-center">
                                    <div class="svc-action-group">
                                        <a href="${pageContext.request.contextPath}/info?page=${p.pageKey}" target="_blank"
                                           class="svc-icon-btn" title="Xem trang">
                                            <i class="ti ti-external-link"></i>
                                        </a>
                                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-info-page-btn"
                                                title="Chỉnh sửa"
                                                data-is-custom="${p.isCustom}"
                                                data-page-key="<c:out value='${p.pageKey}'/>"
                                                data-label-vi="<c:out value='${p.labelVi}'/>"
                                                data-label-en="<c:out value='${p.labelEn}'/>"
                                                data-title-vi="<c:out value='${p.titleVi}'/>"
                                                data-title-en="<c:out value='${p.titleEn}'/>"
                                                data-content-vi="<c:out value='${p.contentVi}'/>"
                                                data-content-en="<c:out value='${p.contentEn}'/>"
                                                data-hero-url="<c:out value='${p.heroImageUrl}'/>">
                                            <i class="ti ti-pencil"></i>
                                        </button>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/settings"
                                              class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                              data-target-name="<c:out value='${p.labelVi}'/>">
                                            <input type="hidden" name="action" value="resetInfoPage">
                                            <input type="hidden" name="pageKey" value="<c:out value='${p.pageKey}'/>">
                                            <button type="submit" class="svc-icon-btn svc-icon-btn--delete"
                                                    data-i18n-title="admin.pagesResetBtn" title="Khôi phục mặc định">
                                                <i class="ti ti-rotate-2"></i>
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
                <c:forEach var="p" items="${infoPages}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <strong>#${p.sortOrder} · <c:out value="${p.labelVi}"/></strong>
                            <span class="svc-tx-status ${p.isCustom ? 'svc-tx-status--paid' : 'svc-tx-status--pending'}"
                                  data-i18n="${p.isCustom ? 'admin.pagesStatusCustom' : 'admin.pagesStatusDefault'}">
                                ${p.isCustom ? 'Đã tùy chỉnh' : 'Mặc định'}
                            </span>
                        </div>
                        <div style="font-weight: 700; color: #fff;"><c:out value="${p.titleVi}"/></div>
                        <div style="font-size: 0.82rem; color: #9ca3af;"><c:out value="${p.titleEn}"/></div>
                        <div class="svc-admin-mcard-foot">
                            <code>?page=${p.pageKey}</code>
                            <div class="svc-action-group">
                                <a href="${pageContext.request.contextPath}/info?page=${p.pageKey}" target="_blank"
                                   class="svc-icon-btn"><i class="ti ti-external-link"></i></a>
                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-info-page-btn"
                                        data-is-custom="${p.isCustom}"
                                        data-page-key="<c:out value='${p.pageKey}'/>"
                                        data-label-vi="<c:out value='${p.labelVi}'/>"
                                        data-label-en="<c:out value='${p.labelEn}'/>"
                                        data-title-vi="<c:out value='${p.titleVi}'/>"
                                        data-title-en="<c:out value='${p.titleEn}'/>"
                                        data-content-vi="<c:out value='${p.contentVi}'/>"
                                        data-content-en="<c:out value='${p.contentEn}'/>"
                                        data-hero-url="<c:out value='${p.heroImageUrl}'/>">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/settings"
                                      class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                      data-target-name="<c:out value='${p.labelVi}'/>">
                                    <input type="hidden" name="action" value="resetInfoPage">
                                    <input type="hidden" name="pageKey" value="<c:out value='${p.pageKey}'/>">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete"
                                            data-i18n-title="admin.pagesResetBtn" title="Khôi phục mặc định">
                                        <i class="ti ti-rotate-2"></i>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </section>

        <!-- INFO PAGE EDIT MODAL -->
        <div class="svc-admin-modal-backdrop" id="svcInfoPageModal" data-ctx="${pageContext.request.contextPath}">
            <div class="svc-admin-modal svc-admin-modal--xl">
                <div class="svc-admin-modal-head">
                    <div>
                        <h3 data-i18n="admin.pageModalEditTitle">Chỉnh Sửa Trang Thông Tin</h3>
                        <div id="svcPageLabelPreview" style="font-size: 0.82rem; color: #f59e0b; margin-top: 2px;"></div>
                    </div>
                    <button type="button" class="svc-actor-close-btn" id="svcCloseInfoPageModalBtn" aria-label="Close">
                        <i class="ti ti-x"></i>
                    </button>
                </div>
                <form method="post" action="${pageContext.request.contextPath}/admin/settings" id="svcInfoPageForm">
                    <input type="hidden" name="action" value="saveInfoPage">
                    <input type="hidden" name="pageKey" id="svcPageKey" value="">
                    <div class="svc-admin-form-grid">
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldTitleVi">Tiêu đề (VI) *</label>
                            <input type="text" name="titleVi" id="svcPageTitleVi" maxlength="255" required>
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldTitleEn">Tiêu đề (EN) *</label>
                            <input type="text" name="titleEn" id="svcPageTitleEn" maxlength="255" required>
                        </div>
                        <div class="svc-admin-field" style="grid-column: 1 / -1;">
                            <label data-i18n="admin.fieldHeroImageUrl">Ảnh minh họa đầu trang (URL tùy chọn)</label>
                            <div style="display: flex; gap: 10px; flex-wrap: wrap; align-items: center;">
                                <input type="url" name="heroImageUrl" id="svcPageHeroUrl" maxlength="500"
                                       placeholder="https://example.com/banner.jpg" style="flex: 1; min-width: 240px;">
                                <button type="button" class="svc-admin-btn-ghost" id="svcClearHeroImageBtn">
                                    <i class="ti ti-trash"></i>
                                    <span data-i18n="admin.clearBgBtn">Xóa ảnh</span>
                                </button>
                            </div>
                            <div style="display: flex; align-items: center; gap: 12px; margin-top: 10px;">
                                <img id="svcPageHeroPreview" src="" alt="Hero Preview"
                                     style="display: none; width: 140px; height: 74px; object-fit: cover; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16);">
                                <span id="svcPageHeroStatus" style="font-size: 0.8rem; color: #9ca3af;"></span>
                            </div>
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldPageContentVi">Nội dung trang (VI) *</label>
                            <textarea name="contentVi" id="svcPageContentVi" rows="9" required></textarea>
                        </div>
                        <div class="svc-admin-field">
                            <label data-i18n="admin.fieldPageContentEn">Nội dung trang (EN) *</label>
                            <textarea name="contentEn" id="svcPageContentEn" rows="9" required></textarea>
                        </div>
                    </div>
                    <div class="svc-admin-form-actions">
                        <button type="button" class="svc-admin-btn-ghost" id="svcLoadDefaultInfoBtn" style="margin-right: auto;">
                            <i class="ti ti-rotate-2"></i>
                            <span data-i18n="admin.pagesLoadDefaultBtn">Tải nội dung gốc</span>
                        </button>
                        <button type="button" class="svc-admin-btn-ghost" id="svcCancelInfoPageModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                        <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
                    </div>
                </form>
            </div>
        </div>
    </c:when>

    <c:otherwise>
        <form method="post" action="${pageContext.request.contextPath}/admin/settings" id="svcSettingsForm" novalidate>
            <input type="hidden" name="tab" value="general">
            <section class="svc-admin-card">
                <h2 class="svc-admin-sec-title" style="margin-bottom: 4px;" data-i18n="admin.settingsGeneralTitle">Thông Tin Chung &amp; Liên Hệ</h2>
                <p class="svc-field-hint" style="margin-bottom: 14px;" data-i18n="admin.settingsPartialHint">
                    Chỉ cần sửa các ô bạn muốn thay đổi — các ô giữ nguyên hoặc để trống sẽ không bắt buộc nhập lại.
                </p>

                <div class="svc-admin-form-grid">
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldSiteTitle">Tên website</label>
                        <input type="text" name="siteTitle" maxlength="200"
                               value="<c:out value='${siteTitle}'/>"
                               placeholder="VD: Starlight View Cinema (SVC)"
                               data-i18n-placeholder="admin.phSiteTitle">
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldBrandName">Tên thương hiệu (bên cạnh logo)</label>
                        <input type="text" name="brandName" maxlength="60"
                               value="<c:out value='${brandName}'/>"
                               placeholder="VD: SVCinema"
                               data-i18n-placeholder="admin.phBrandName">
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldHotline">Hotline liên hệ</label>
                        <input type="text" name="contactHotline" maxlength="20"
                               value="<c:out value='${contactHotline}'/>"
                               placeholder="VD: 1900 6017"
                               data-i18n-placeholder="admin.phHotline">
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldContactEmail">Email hỗ trợ</label>
                        <input type="email" name="contactEmail" maxlength="100"
                               value="<c:out value='${contactEmail}'/>"
                               placeholder="VD: hoidap@svc.vn"
                               data-i18n-placeholder="admin.phEmail">
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldAddress">Địa chỉ trụ sở</label>
                        <input type="text" name="contactAddress" maxlength="255"
                               value="<c:out value='${contactAddress}'/>"
                               placeholder="VD: Số 88 Nguyễn Huệ, Quận 1, TP.HCM"
                               data-i18n-placeholder="admin.phAddress">
                    </div>
                </div>

                <div class="svc-admin-field" style="margin-top: 14px;">
                    <label data-i18n="admin.fieldFaviconUrl">Favicon URL (Biểu tượng tab trình duyệt)</label>
                    <div style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                        <input type="url" name="faviconUrl" id="svcFaviconUrl" maxlength="500"
                               style="flex: 1 1 320px;"
                               value="<c:out value='${faviconUrl}'/>"
                               placeholder="https://... (để trống để dùng logo SVC mặc định)">
                        <button type="button" id="svcClearFaviconBtn" class="svc-admin-btn-ghost">
                            <i class="ti ti-eraser"></i>
                            <span data-i18n="admin.clearFaviconBtn">Xóa Favicon (Mặc định SVC)</span>
                        </button>
                    </div>
                    <div class="svc-img-preview-row">
                        <img id="svcFaviconPreviewImg" class="svc-img-preview-thumb" style="width: 38px; height: 38px;"
                             src="${empty faviconUrl ? pageContext.request.contextPath.concat('/assets/images/svc-logo.jpg') : faviconUrl}"
                             alt="Favicon preview">
                        <div>
                            <div id="svcFaviconPreviewStatus" class="svc-actor-preview-status"></div>
                            <div id="svcFaviconError" class="svc-field-error" style="display: none;"></div>
                        </div>
                    </div>
                </div>

                <div class="svc-admin-form-actions">
                    <button type="submit" class="svc-admin-btn-primary">
                        <i class="ti ti-device-floppy"></i>
                        <span data-i18n="admin.saveSettingsBtn">Lưu Cài Đặt</span>
                    </button>
                </div>
            </section>
        </form>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
