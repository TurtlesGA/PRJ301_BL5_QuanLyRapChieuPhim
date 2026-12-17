<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Integer errCode = (Integer) request.getAttribute("svcErrorCode");
    if (errCode == null) {
        Object statusAttr = request.getAttribute("jakarta.servlet.error.status_code");
        if (statusAttr instanceof Integer) {
            errCode = (Integer) statusAttr;
        } else {
            errCode = 500;
        }
    }
    String codeStr = String.valueOf(errCode);
    String errTitle;
    String errDesc;
    if (errCode == 400) {
        errTitle = "Bad Request";
        errDesc = "The request could not be understood due to invalid parameters. Please check and try again.";
    } else if (errCode == 401) {
        errTitle = "Unauthorized";
        errDesc = "Authentication is required to access this resource. Please sign in and try again.";
    } else if (errCode == 403) {
        errTitle = "Access Denied";
        errDesc = "You do not have permission to access this page or resource. Please sign in with an authorized account.";
    } else if (errCode == 404) {
        errTitle = "Page Not Found";
        errDesc = "The page you are looking for does not exist, was moved, or the showtime/movie is no longer available.";
    } else if (errCode == 405) {
        errTitle = "Method Not Allowed";
        errDesc = "The request method is not supported for this endpoint. Please return to the previous page or home.";
    } else if (errCode == 503) {
        errTitle = "Service Unavailable";
        errDesc = "The server is temporarily unavailable due to maintenance or high load. Please try again in a moment.";
    } else {
        errTitle = "Internal Server Error";
        errDesc = "Something went wrong on our server. Please try again in a moment.";
    }
    request.setAttribute("resolvedErrCode", codeStr);
    request.setAttribute("resolvedErrTitle", errTitle);
    request.setAttribute("resolvedErrDesc", errDesc);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SVC <c:out value="${resolvedErrCode}"/> - Starlight View Cinema</title>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&family=Oswald:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/dist/tabler-icons.min.css">
    <style>
        *, *::before, *::after { box-sizing: border-box; }
        body {
            margin: 0;
            min-height: 100vh;
            background: #141824;
            color: #f9fafb;
            font-family: 'Be Vietnam Pro', sans-serif;
            display: flex;
            flex-direction: column;
            padding: 24px 28px;
        }
        .svc-err-header {
            display: flex;
            align-items: center;
            justify-content: flex-start;
        }
        .svc-err-logo {
            display: inline-flex;
            align-items: center;
            gap: 0;
            text-decoration: none;
        }
        .svc-err-logo-img {
            height: 48px;
            width: auto;
            display: block;
            object-fit: contain;
            mix-blend-mode: lighten;
        }
        .svc-err-logo-wordmark {
            font-family: 'Oswald', sans-serif;
            font-size: 1.45rem;
            font-weight: 700;
            letter-spacing: 0.05em;
            margin-left: -16px;
            position: relative;
            z-index: 2;
            background: linear-gradient(90deg, #f5b731 0%, #f8fafc 60%, #93c5fd 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            line-height: 1;
        }
        .svc-err-main {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 32px 0;
        }
        .svc-err-content {
            width: min(520px, 100%);
            text-align: center;
        }
        .svc-err-icon {
            width: 68px;
            height: 68px;
            margin: 0 auto 16px;
            border-radius: 50%;
            display: grid;
            place-items: center;
            background: rgba(245, 183, 49, 0.12);
            border: 1px solid rgba(245, 183, 49, 0.35);
            color: #f5b731;
            font-size: 2.1rem;
        }
        .svc-err-icon.is-danger {
            background: rgba(217, 43, 58, 0.14);
            border-color: rgba(248, 113, 113, 0.4);
            color: #f87171;
        }
        .svc-err-code {
            font-family: 'Oswald', sans-serif;
            font-size: clamp(3.6rem, 11vw, 5.2rem);
            line-height: 1;
            margin: 0 0 12px;
            background: linear-gradient(90deg, #f5b731 0%, #f8fafc 60%, #93c5fd 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: 0.04em;
        }
        .svc-err-title {
            margin: 0 0 10px;
            font-size: 1.4rem;
            font-weight: 800;
            color: #fff;
        }
        .svc-err-desc {
            margin: 0 0 28px;
            font-size: 0.95rem;
            line-height: 1.65;
            color: #9ca3af;
        }
        .svc-err-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            height: 44px;
            padding: 0 24px;
            border-radius: 999px;
            font-size: 0.92rem;
            font-weight: 700;
            text-decoration: none;
            background: #f5b731;
            color: #0b0d13;
            transition: transform 0.15s ease, filter 0.15s ease;
        }
        .svc-err-btn:hover {
            filter: brightness(1.06);
            transform: translateY(-1px);
        }
        @media (max-width: 520px) {
            body { padding: 18px 16px; }
            .svc-err-logo-img { height: 42px; }
            .svc-err-logo-wordmark { font-size: 1.25rem; margin-left: -14px; }
        }
    </style>
</head>
<body>
<header class="svc-err-header">
    <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-err-logo">
        <img src="${pageContext.request.contextPath}/assets/images/svc-logo.jpg"
             alt="SVCinema" class="svc-err-logo-img">
        <span class="svc-err-logo-wordmark">SVCinema</span>
    </a>
</header>

<main class="svc-err-main">
    <div class="svc-err-content">
        <div class="svc-err-icon ${resolvedErrCode == '500' or resolvedErrCode == '503' or resolvedErrCode == '403' ? 'is-danger' : ''}">
            <c:choose>
                <c:when test="${resolvedErrCode == '400'}"><i class="ti ti-alert-triangle"></i></c:when>
                <c:when test="${resolvedErrCode == '401'}"><i class="ti ti-user-off"></i></c:when>
                <c:when test="${resolvedErrCode == '403'}"><i class="ti ti-lock"></i></c:when>
                <c:when test="${resolvedErrCode == '404'}"><i class="ti ti-movie-off"></i></c:when>
                <c:when test="${resolvedErrCode == '405'}"><i class="ti ti-ban"></i></c:when>
                <c:when test="${resolvedErrCode == '503'}"><i class="ti ti-tool"></i></c:when>
                <c:otherwise><i class="ti ti-server-off"></i></c:otherwise>
            </c:choose>
        </div>

        <div class="svc-err-code"><c:out value="${resolvedErrCode}"/></div>
        <h1 class="svc-err-title"><c:out value="${resolvedErrTitle}"/></h1>
        <p class="svc-err-desc"><c:out value="${resolvedErrDesc}"/></p>

        <a href="${pageContext.request.contextPath}/StarlightViewCinemaPRJ301" class="svc-err-btn">
            <i class="ti ti-arrow-left"></i>
            <span>Back to Home</span>
        </a>
    </div>
</main>
</body>
</html>
