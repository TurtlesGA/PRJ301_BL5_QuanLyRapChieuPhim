package com.svc.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ErrorPreviewController", urlPatterns = {"/error-preview"})
public class ErrorPreviewController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String codeParam = request.getParameter("code");
        int code = HttpServletResponse.SC_NOT_FOUND;
        if ("400".equals(codeParam)) {
            code = HttpServletResponse.SC_BAD_REQUEST;
        } else if ("401".equals(codeParam)) {
            code = HttpServletResponse.SC_UNAUTHORIZED;
        } else if ("403".equals(codeParam)) {
            code = HttpServletResponse.SC_FORBIDDEN;
        } else if ("404".equals(codeParam)) {
            code = HttpServletResponse.SC_NOT_FOUND;
        } else if ("405".equals(codeParam)) {
            code = HttpServletResponse.SC_METHOD_NOT_ALLOWED;
        } else if ("500".equals(codeParam)) {
            code = HttpServletResponse.SC_INTERNAL_SERVER_ERROR;
        } else if ("503".equals(codeParam)) {
            code = HttpServletResponse.SC_SERVICE_UNAVAILABLE;
        }
        response.sendError(code);
    }
}
