<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/admin/common/admin-header.jsp"/>

<div class="svc-admin-page-head">
    <h1 class="svc-admin-page-title" data-i18n="admin.reviewsTitle">Quản Lý Đánh Giá và Từ Cấm</h1>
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
    <a href="${pageContext.request.contextPath}/admin/reviews?tab=reviews"
       class="svc-admin-chip ${tab == 'reviews' ? 'active' : ''}">
        <span data-i18n="admin.tabMovieReviews">Đánh Giá Phim</span> (${totalAllReviews})
    </a>
    <a href="${pageContext.request.contextPath}/admin/reviews?tab=banned"
       class="svc-admin-chip ${tab == 'banned' ? 'active' : ''}">
        <span data-i18n="admin.tabBannedWords">Từ Cấm</span> (${totalBannedWords})
    </a>
</div>

<c:choose>
    <c:when test="${tab == 'banned'}">
        <section class="svc-admin-card" style="margin-bottom: 20px;">
            <h2 class="svc-admin-sec-title" style="margin-bottom: 14px;" data-i18n="admin.addBannedTitle">Thêm Từ / Mẫu Cấm Mới</h2>
            <form method="post" action="${pageContext.request.contextPath}/admin/reviews">
                <input type="hidden" name="action" value="addWord">
                <div class="svc-admin-form-grid-4">
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldBannedPattern">Từ / Cụm từ / Regex *</label>
                        <input type="text" name="pattern" required placeholder="VD: do ngu, 3==D">
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldMatchType">Kiểu khớp</label>
                        <select name="matchType">
                            <option value="WORD" data-i18n="admin.matchWord">Từ đơn</option>
                            <option value="PHRASE" data-i18n="admin.matchPhrase">Cụm từ</option>
                            <option value="SYMBOL_REGEX" data-i18n="admin.matchRegex">Ký tự / Regex</option>
                        </select>
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldCategory">Phân loại</label>
                        <select name="category">
                            <option value="VI_PROFANITY" data-i18n="admin.catViProfanity">Thô tục (Tiếng Việt)</option>
                            <option value="EN_PROFANITY" data-i18n="admin.catEnProfanity">Thô tục (Tiếng Anh)</option>
                            <option value="OBSCENE_SYMBOL" data-i18n="admin.catSymbol">Ký tự nhạy cảm</option>
                            <option value="INSULT" data-i18n="admin.catInsult">Xúc phạm / Lăng mạ</option>
                            <option value="SPAM" data-i18n="admin.catSpam">Spam / Quảng cáo</option>
                        </select>
                    </div>
                    <div class="svc-admin-field">
                        <label data-i18n="admin.fieldSeverity">Mức độ</label>
                        <select name="severity">
                            <option value="1" data-i18n="admin.sev1">1 - Nhẹ</option>
                            <option value="2" selected data-i18n="admin.sev2">2 - Trung bình</option>
                            <option value="3" data-i18n="admin.sev3">3 - Nghiêm trọng</option>
                        </select>
                    </div>
                </div>
                <div class="svc-admin-form-actions">
                    <button type="submit" class="svc-admin-btn-primary">
                        <i class="ti ti-plus"></i>
                        <span data-i18n="admin.addBannedBtn">Thêm Từ Cấm</span>
                    </button>
                </div>
            </form>
        </section>

        <section class="svc-admin-card">
            <h2 class="svc-admin-sec-title" style="margin-bottom: 14px;" data-i18n="admin.bannedListTitle">Danh Sách Từ Cấm</h2>
            <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                <table class="svc-admin-table">
                    <thead>
                        <tr>
                            <th>
                                <a class="svc-sort-link ${wordSort == 'id' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/reviews?tab=banned&sort=id&dir=${wordSort == 'id' and wordDir == 'desc' ? 'asc' : 'desc'}">
                                    <span>ID</span>
                                    <i class="ti ${wordSort == 'id' and wordDir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th>
                                <a class="svc-sort-link ${wordSort == 'pattern' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/reviews?tab=banned&sort=pattern&dir=${wordSort == 'pattern' and wordDir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.fieldBannedPattern">Mẫu từ cấm</span>
                                    <i class="ti ${wordSort == 'pattern' and wordDir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${wordSort == 'matchType' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/reviews?tab=banned&sort=matchType&dir=${wordSort == 'matchType' and wordDir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.fieldMatchType">Kiểu khớp</span>
                                    <i class="ti ${wordSort == 'matchType' and wordDir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${wordSort == 'category' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/reviews?tab=banned&sort=category&dir=${wordSort == 'category' and wordDir == 'asc' ? 'desc' : 'asc'}">
                                    <span data-i18n="admin.fieldCategory">Phân loại</span>
                                    <i class="ti ${wordSort == 'category' and wordDir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${wordSort == 'severity' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/reviews?tab=banned&sort=severity&dir=${wordSort == 'severity' and wordDir == 'desc' ? 'asc' : 'desc'}">
                                    <span data-i18n="admin.fieldSeverity">Mức độ</span>
                                    <i class="ti ${wordSort == 'severity' and wordDir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center">
                                <a class="svc-sort-link ${wordSort == 'status' ? 'active' : ''}"
                                   href="${pageContext.request.contextPath}/admin/reviews?tab=banned&sort=status&dir=${wordSort == 'status' and wordDir == 'desc' ? 'asc' : 'desc'}">
                                    <span data-i18n="admin.colStatus">Trạng thái</span>
                                    <i class="ti ${wordSort == 'status' and wordDir == 'desc' ? 'ti-chevron-up' : 'ti-chevron-down'} svc-sort-icon"></i>
                                </a>
                            </th>
                            <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="w" items="${bannedWords}">
                            <tr>
                                <td><strong>#${w.wordId}</strong></td>
                                <td><code style="color: var(--svc-gold);"><c:out value="${w.pattern}"/></code></td>
                                <td class="svc-col-center">
                                    <span class="svc-badge-type"
                                          data-i18n="${w.matchType == 'WORD' ? 'admin.matchWord' : (w.matchType == 'PHRASE' ? 'admin.matchPhrase' : 'admin.matchRegex')}">
                                        ${w.matchType}
                                    </span>
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${w.category == 'VI_PROFANITY'}"><span data-i18n="admin.catViProfanity">Thô tục (Tiếng Việt)</span></c:when>
                                        <c:when test="${w.category == 'EN_PROFANITY'}"><span data-i18n="admin.catEnProfanity">Thô tục (Tiếng Anh)</span></c:when>
                                        <c:when test="${w.category == 'OBSCENE_SYMBOL'}"><span data-i18n="admin.catSymbol">Ký tự nhạy cảm</span></c:when>
                                        <c:when test="${w.category == 'INSULT'}"><span data-i18n="admin.catInsult">Xúc phạm / Lăng mạ</span></c:when>
                                        <c:when test="${w.category == 'SPAM'}"><span data-i18n="admin.catSpam">Spam / Quảng cáo</span></c:when>
                                        <c:otherwise>${w.category}</c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <span data-i18n="${w.severity == 1 ? 'admin.sev1' : (w.severity == 2 ? 'admin.sev2' : 'admin.sev3')}">${w.severity}</span>
                                </td>
                                <td class="svc-col-center">
                                    <c:choose>
                                        <c:when test="${w.active}">
                                            <span class="svc-tx-status svc-tx-status--paid" data-i18n="admin.activeStatus">Hoạt động</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="svc-tx-status svc-tx-status--cancelled" data-i18n="admin.disabledStatus">Tạm tắt</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="svc-col-center">
                                    <div class="svc-action-group">
                                        <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-word-btn"
                                                data-word-id="${w.wordId}"
                                                data-pattern="<c:out value='${w.pattern}'/>"
                                                data-match-type="${w.matchType}"
                                                data-category="${w.category}"
                                                data-severity="${w.severity}"
                                                title="Edit">
                                            <i class="ti ti-pencil"></i>
                                        </button>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/reviews"
                                              class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                              data-target-name="<c:out value='${w.pattern}'/>">
                                            <input type="hidden" name="action" value="toggleWord">
                                            <input type="hidden" name="wordId" value="${w.wordId}">
                                            <input type="hidden" name="sort" value="${wordSort}">
                                            <input type="hidden" name="dir" value="${wordDir}">
                                            <button type="submit" class="svc-icon-btn svc-icon-btn--lock" title="Toggle">
                                                <i class="ti ${w.active ? 'ti-eye-off' : 'ti-eye'}"></i>
                                            </button>
                                        </form>
                                        <form method="post" action="${pageContext.request.contextPath}/admin/reviews"
                                              class="svc-admin-confirm-form" data-confirm-type="delete"
                                              data-target-name="<c:out value='${w.pattern}'/>">
                                            <input type="hidden" name="action" value="deleteWord">
                                            <input type="hidden" name="wordId" value="${w.wordId}">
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
                <c:forEach var="w" items="${bannedWords}">
                    <article class="svc-admin-mcard">
                        <div class="svc-admin-mcard-head">
                            <code style="color: var(--svc-gold);">#${w.wordId} · <c:out value="${w.pattern}"/></code>
                            <span class="svc-badge-type">${w.matchType}</span>
                        </div>
                        <div class="svc-admin-mcard-row">
                            <span data-i18n="admin.fieldCategory">Phân loại</span>
                            <span>${w.category} (Lv ${w.severity})</span>
                        </div>
                        <div class="svc-admin-mcard-foot">
                            <span class="svc-tx-status ${w.active ? 'svc-tx-status--paid' : 'svc-tx-status--cancelled'}"
                                  data-i18n="${w.active ? 'admin.activeStatus' : 'admin.disabledStatus'}">${w.active ? 'Hoạt động' : 'Tạm tắt'}</span>
                            <div class="svc-action-group">
                                <button type="button" class="svc-icon-btn svc-icon-btn--edit svc-open-edit-word-btn"
                                        data-word-id="${w.wordId}"
                                        data-pattern="<c:out value='${w.pattern}'/>"
                                        data-match-type="${w.matchType}"
                                        data-category="${w.category}"
                                        data-severity="${w.severity}">
                                    <i class="ti ti-pencil"></i>
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin/reviews"
                                      class="svc-admin-confirm-form" data-confirm-type="toggle-item"
                                      data-target-name="<c:out value='${w.pattern}'/>">
                                    <input type="hidden" name="action" value="toggleWord">
                                    <input type="hidden" name="wordId" value="${w.wordId}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--lock"><i class="ti ${w.active ? 'ti-eye-off' : 'ti-eye'}"></i></button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/admin/reviews"
                                      class="svc-admin-confirm-form" data-confirm-type="delete"
                                      data-target-name="<c:out value='${w.pattern}'/>">
                                    <input type="hidden" name="action" value="deleteWord">
                                    <input type="hidden" name="wordId" value="${w.wordId}">
                                    <button type="submit" class="svc-icon-btn svc-icon-btn--delete"><i class="ti ti-trash"></i></button>
                                </form>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </section>
    </c:when>

    <c:otherwise>
        <section class="svc-admin-card">
            <div class="svc-admin-sec-head" style="flex-wrap: wrap;">
                <h2 class="svc-admin-sec-title" data-i18n="admin.reviewListTitle">Danh Sách Bình Luận Phim</h2>
                <form method="get" action="${pageContext.request.contextPath}/admin/reviews"
                      style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap;">
                    <input type="hidden" name="tab" value="reviews">
                    <select name="movieId" style="height: 36px; padding: 0 10px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16); background: #0d1018; color: #fff; font-size: 0.84rem;">
                        <option value="" data-i18n="admin.filterMovieAll">Tất cả phim</option>
                        <c:forEach var="m" items="${movies}">
                            <option value="${m.id}" ${filterMovieId == m.id ? 'selected' : ''}><c:out value="${m.title}"/></option>
                        </c:forEach>
                    </select>
                    <select name="rating" style="height: 36px; padding: 0 10px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.16); background: #0d1018; color: #fff; font-size: 0.84rem;">
                        <option value="" data-i18n="admin.filterAllRatings">Mọi số sao</option>
                        <c:forEach var="r" begin="1" end="5">
                            <option value="${r}" ${filterRating == r ? 'selected' : ''}>${r} ★</option>
                        </c:forEach>
                    </select>
                    <button type="submit" class="svc-admin-btn-gold" style="height: 36px;">
                        <i class="ti ti-filter"></i>
                        <span data-i18n="admin.filterBtn">Lọc</span>
                    </button>
                </form>
            </div>

            <c:choose>
                <c:when test="${empty reviews}">
                    <div class="svc-tx-empty">
                        <i class="ti ti-message-off" style="font-size: 2rem; color: var(--svc-muted);"></i>
                        <h3 data-i18n="admin.noReviews">Chưa có bình luận nào</h3>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="svc-admin-table-wrap svc-admin-table-wrap--responsive">
                        <table class="svc-admin-table">
                            <thead>
                                <tr>
                                    <th data-i18n="admin.colMovie">Phim</th>
                                    <th data-i18n="admin.colUser">Người viết</th>
                                    <th class="svc-col-center" data-i18n="admin.colRating">Đánh giá</th>
                                    <th data-i18n="admin.colComment">Nội dung</th>
                                    <th class="svc-col-center" data-i18n="admin.colLikes">Hữu ích</th>
                                    <th class="svc-col-center" data-i18n="admin.colTime">Thời gian</th>
                                    <th class="svc-col-center" data-i18n="admin.colActions">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="rv" items="${reviews}">
                                    <tr>
                                        <td>
                                            <strong class="svc-movie-title"
                                                    data-title-vi="<c:out value='${rv.movieTitle}'/>"
                                                    data-title-en="<c:out value='${rv.movieEnTitle}'/>"><c:out value="${rv.movieTitle}"/></strong>
                                        </td>
                                        <td>
                                            <strong><c:out value="${rv.username}"/></strong>
                                            <div style="font-size: 0.76rem; color: #9ca3af;">
                                                ${rv.role}<c:if test="${rv.anonymous}"> · <span data-i18n="admin.anonTag">Ẩn danh</span></c:if>
                                            </div>
                                        </td>
                                        <td class="svc-col-center" style="color: var(--svc-gold); font-weight: 700;">${rv.rating} ★</td>
                                        <td style="max-width: 340px;"><c:out value="${rv.comment}"/></td>
                                        <td class="svc-col-center">${rv.likeCount}</td>
                                        <td class="svc-col-center"><fmt:formatDate value="${rv.createdAt}" pattern="HH:mm - dd/MM/yyyy"/></td>
                                        <td class="svc-col-center">
                                            <form method="post" action="${pageContext.request.contextPath}/admin/reviews"
                                                  class="svc-admin-confirm-form" data-confirm-type="delete"
                                                  data-target-name="#${rv.reviewId} (<c:out value='${rv.username}'/>)">
                                                <input type="hidden" name="action" value="deleteReview">
                                                <input type="hidden" name="reviewId" value="${rv.reviewId}">
                                                <button type="submit" class="svc-icon-btn svc-icon-btn--delete" title="Delete Review">
                                                    <i class="ti ti-trash"></i>
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <div class="svc-admin-mobile-cards">
                        <c:forEach var="rv" items="${reviews}">
                            <article class="svc-admin-mcard">
                                <div class="svc-admin-mcard-head">
                                    <strong class="svc-movie-title"
                                            data-title-vi="<c:out value='${rv.movieTitle}'/>"
                                            data-title-en="<c:out value='${rv.movieEnTitle}'/>"><c:out value="${rv.movieTitle}"/></strong>
                                    <span style="color: var(--svc-gold); font-weight: 700;">${rv.rating} ★</span>
                                </div>
                                <div style="font-size: 0.84rem; color: #e5e7eb;"><c:out value="${rv.comment}"/></div>
                                <div class="svc-admin-mcard-foot">
                                    <span style="font-size: 0.78rem; color: #9ca3af;">
                                        <c:out value="${rv.username}"/> · <fmt:formatDate value="${rv.createdAt}" pattern="HH:mm dd/MM"/>
                                    </span>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/reviews"
                                          class="svc-admin-confirm-form" data-confirm-type="delete"
                                          data-target-name="#${rv.reviewId}">
                                        <input type="hidden" name="action" value="deleteReview">
                                        <input type="hidden" name="reviewId" value="${rv.reviewId}">
                                        <button type="submit" class="svc-icon-btn svc-icon-btn--delete"><i class="ti ti-trash"></i></button>
                                    </form>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </c:otherwise>
</c:choose>

<div class="svc-admin-modal-backdrop" id="svcWordModal">
    <div class="svc-admin-modal svc-admin-modal--lg">
        <div class="svc-admin-modal-head">
            <h3 class="svc-admin-modal-title" data-i18n="admin.editBannedTitle">Chỉnh Sửa Từ Cấm</h3>
            <button type="button" class="svc-icon-btn svc-actor-close-btn" id="svcCloseWordModalBtn"><i class="ti ti-x"></i></button>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/admin/reviews">
            <input type="hidden" name="action" value="editWord">
            <input type="hidden" name="wordId" id="svcEditWordId" value="">
            <input type="hidden" name="sort" value="${wordSort}">
            <input type="hidden" name="dir" value="${wordDir}">
            <div class="svc-admin-form-grid">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldBannedPattern">Từ / Cụm từ / Regex *</label>
                    <input type="text" name="pattern" id="svcEditWordPattern" required>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldMatchType">Kiểu khớp</label>
                    <select name="matchType" id="svcEditWordMatchType">
                        <option value="WORD" data-i18n="admin.matchWord">Từ đơn</option>
                        <option value="PHRASE" data-i18n="admin.matchPhrase">Cụm từ</option>
                        <option value="SYMBOL_REGEX" data-i18n="admin.matchRegex">Ký tự / Regex</option>
                    </select>
                </div>
            </div>
            <div class="svc-admin-form-grid" style="margin-top: 12px;">
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldCategory">Phân loại</label>
                    <select name="category" id="svcEditWordCategory">
                        <option value="VI_PROFANITY" data-i18n="admin.catViProfanity">Thô tục (Tiếng Việt)</option>
                        <option value="EN_PROFANITY" data-i18n="admin.catEnProfanity">Thô tục (Tiếng Anh)</option>
                        <option value="OBSCENE_SYMBOL" data-i18n="admin.catSymbol">Ký tự nhạy cảm</option>
                        <option value="INSULT" data-i18n="admin.catInsult">Xúc phạm / Lăng mạ</option>
                        <option value="SPAM" data-i18n="admin.catSpam">Spam / Quảng cáo</option>
                    </select>
                </div>
                <div class="svc-admin-field">
                    <label data-i18n="admin.fieldSeverity">Mức độ</label>
                    <select name="severity" id="svcEditWordSeverity">
                        <option value="1" data-i18n="admin.sev1">1 - Nhẹ</option>
                        <option value="2" data-i18n="admin.sev2">2 - Trung bình</option>
                        <option value="3" data-i18n="admin.sev3">3 - Nghiêm trọng</option>
                    </select>
                </div>
            </div>
            <div class="svc-admin-form-actions">
                <button type="button" class="svc-admin-btn-ghost" id="svcCancelWordModalBtn" data-i18n="admin.cancelBtn">Hủy bỏ</button>
                <button type="submit" class="svc-admin-btn-primary" data-i18n="admin.saveBtn">Lưu</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/admin/common/admin-footer.jsp"/>
