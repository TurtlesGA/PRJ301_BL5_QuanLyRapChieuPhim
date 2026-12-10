<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article" style="text-align:center;padding:60px 20px;">
            <span class="svc-info-kicker">LỖI</span>
            <h1 class="svc-info-title">
                <c:choose>
                    <c:when test="${pageContext.errorData.statusCode == 403}">Không có quyền truy cập</c:when>
                    <c:when test="${pageContext.errorData.statusCode == 404}">Không tìm thấy trang</c:when>
                    <c:when test="${pageContext.errorData.statusCode == 400}">Yêu cầu không hợp lệ</c:when>
                    <c:otherwise>Có lỗi xảy ra</c:otherwise>
                </c:choose>
            </h1>
            <p class="svc-auth-sub">Mã lỗi: <c:out value="${pageContext.errorData.statusCode}"/></p>
            <p style="margin-top:24px;">
                <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-acc-submit-btn">Về trang chủ</a>
            </p>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>