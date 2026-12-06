package com.svc.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Set;

@WebServlet(name = "InfoController", urlPatterns = {"/info"})
public class InfoController extends HttpServlet {

    private static final Set<String> VALID_PAGES = Set.of(
        "about",
        "online-utils",
        "gift-card",
        "careers",
        "ads",
        "partners",
        "terms",
        "transaction-terms",
        "payment-policy",
        "privacy-policy",
        "theater-rules",
        "faq",
        "contact",
        "candidate-privacy"
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String page = request.getParameter("page");
        if (page == null || !VALID_PAGES.contains(page.trim())) {
            page = "about";
        } else {
            page = page.trim();
        }
        request.setAttribute("activeInfoPage", page);
        request.getRequestDispatcher("/WEB-INF/views/info.jsp").forward(request, response);
    }
}
