<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="svc-info-section">
    <div class="svc-container">
        <section class="svc-info-article">
            <header class="svc-info-header">
                <span class="svc-info-kicker">ADMIN</span>
                <h1 class="svc-info-title">Cài Đặt Hệ Thống</h1>
            </header>

            <c:if test="${not empty message}">
                <p class="svc-auth-sub"><strong><c:out value="${message}"/></strong></p>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/admin/settings" class="svc-account-form">
                <div class="svc-field">
                    <label>Tên website (tối đa 200 ký tự)</label>
                    <input type="text" name="siteTitle" maxlength="200" required value="<c:out value='${siteTitle}'/>">
                </div>
                <div class="svc-field">
                    <label>Số hotline (6 đến 20 ký tự: số, dấu cách, +, -, .)</label>
                    <input type="text" name="contactHotline" maxlength="20" required value="<c:out value='${contactHotline}'/>">
                </div>
                <div class="svc-field">
                    <label>Email hỗ trợ</label>
                    <input type="email" name="contactEmail" maxlength="100" required value="<c:out value='${contactEmail}'/>">
                </div>
                <div class="svc-field">
                    <label>Địa chỉ liên hệ (tối đa 255 ký tự)</label>
                    <input type="text" name="contactAddress" maxlength="255" required value="<c:out value='${contactAddress}'/>">
                </div>
                <button type="submit" class="svc-acc-submit-btn" style="width:100%;">Lưu cài đặt</button>
            </form>

            <p class="svc-auth-sub" style="margin-top:24px;">
                Lưu ý: các thông tin trên được lưu vào database. Các cài đặt phí dịch vụ, thời gian giữ ghế,
                số ngày hủy vé và chế độ bảo trì chưa được kết nối với luồng đặt vé, nên chưa có trong trang này.
            </p>
        </section>
    </div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>