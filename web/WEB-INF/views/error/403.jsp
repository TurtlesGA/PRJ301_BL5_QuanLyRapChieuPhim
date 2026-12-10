<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %><%
    request.setAttribute("svcErrorCode", 403);
%><jsp:include page="/WEB-INF/views/error/error-view.jsp"/>
