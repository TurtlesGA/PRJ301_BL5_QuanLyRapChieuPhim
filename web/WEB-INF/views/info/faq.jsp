<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<header class="svc-info-header">
    <span class="svc-info-kicker">HELP CENTER</span>
    <h1 class="svc-info-title">
        <span class="svc-lang-vi">Câu Hỏi Thường Gặp (FAQ)</span>
        <span class="svc-lang-en">Frequently Asked Questions (FAQ)</span>
    </h1>
</header>

<div class="svc-info-prose">
    <div class="svc-lang-vi">
        <c:forEach var="grp" items="${faqGroups}">
            <div class="svc-faq-group">
                <h2 class="svc-info-section-h2"><c:out value="${grp.categoryVi}"/></h2>
                <c:forEach var="item" items="${grp.items}" varStatus="st">
                    <details class="svc-faq-item" ${st.first ? 'open' : ''}>
                        <summary><c:out value="${item.questionVi}"/></summary>
                        <div class="svc-faq-body" style="white-space: pre-line;"><c:out value="${item.answerVi}"/></div>
                    </details>
                </c:forEach>
            </div>
        </c:forEach>
    </div>

    <div class="svc-lang-en">
        <c:forEach var="grp" items="${faqGroups}">
            <div class="svc-faq-group">
                <h2 class="svc-info-section-h2"><c:out value="${grp.categoryEn}"/></h2>
                <c:forEach var="item" items="${grp.items}" varStatus="st">
                    <details class="svc-faq-item" ${st.first ? 'open' : ''}>
                        <summary><c:out value="${item.questionEn}"/></summary>
                        <div class="svc-faq-body" style="white-space: pre-line;"><c:out value="${item.answerEn}"/></div>
                    </details>
                </c:forEach>
            </div>
        </c:forEach>
    </div>
</div>
