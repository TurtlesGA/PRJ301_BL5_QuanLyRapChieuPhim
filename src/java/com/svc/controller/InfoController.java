package com.svc.controller;

import com.svc.dao.FaqDAO;
import com.svc.dao.InfoPageDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collections;
import java.util.Set;

@WebServlet(name = "InfoController", urlPatterns = {"/info"})
public class InfoController extends HttpServlet {

    private static final Set<String> VALID_PAGES = Set.of(
        "about",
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

    private final FaqDAO faqDAO = new FaqDAO();
    private final InfoPageDAO infoPageDAO = new InfoPageDAO();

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
        request.setAttribute("faqGroups", faqDAO.getActiveFaqsGrouped());
        boolean previewDefault = "1".equals(request.getParameter("previewDefault"));
        request.setAttribute("customInfoPages", previewDefault ? Collections.emptyMap() : infoPageDAO.getCustomPagesMap());
        request.getRequestDispatcher("/WEB-INF/views/info.jsp").forward(request, response);
    }
}
