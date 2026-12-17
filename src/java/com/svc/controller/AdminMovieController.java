package com.svc.controller;

import com.svc.dao.AdminMovieDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet(name = "AdminMovieController", urlPatterns = {"/admin/movies"})
public class AdminMovieController extends HttpServlet {

    private static final int PAGE_SIZE = 15;
    private final AdminMovieDAO dao = new AdminMovieDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_add", "Đã thêm phim mới thành công.",
            "ok_edit", "Đã cập nhật thông tin phim.",
            "ok_delete", "Đã xóa phim.",
            "err_has_showtimes", "Không thể xóa: phim đang có suất chiếu.",
            "err_not_found", "Không tìm thấy phim.",
            "err_invalid", "Dữ liệu không hợp lệ.",
            "err_fail", "Thao tác thất bại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_add", "Movie added successfully.",
            "ok_edit", "Movie updated successfully.",
            "ok_delete", "Movie deleted.",
            "err_has_showtimes", "Cannot delete: movie has existing showtimes.",
            "err_not_found", "Movie not found.",
            "err_invalid", "Invalid input.",
            "err_fail", "Operation failed."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String statusFilter = normalizeStatus(request.getParameter("status"));
        String sort = trimOrEmpty(request.getParameter("sort"));
        if (sort.isEmpty()) sort = "id";
        String dir = "asc".equalsIgnoreCase(trimOrEmpty(request.getParameter("dir"))) ? "asc" : "desc";
        boolean showAll = "1".equals(request.getParameter("showAll"));

        int page = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null && !pageParam.isBlank()) {
            try {
                page = Math.max(1, Integer.parseInt(pageParam.trim()));
            } catch (NumberFormatException ignored) {
                page = 1;
            }
        }

        int totalMovies = dao.countMovies(statusFilter);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalMovies / PAGE_SIZE));
        page = Math.min(page, totalPages);
        int offset = (page - 1) * PAGE_SIZE;

        int startPage = Math.max(1, page - 2);
        int endPage = Math.min(totalPages, startPage + 4);
        if (endPage - startPage < 4) {
            startPage = Math.max(1, endPage - 4);
        }

        String msgCode = trimOrEmpty(request.getParameter("msg"));
        request.setAttribute("activeAdminPage", "movies");
        request.setAttribute("movies", showAll
                ? dao.getAllMoviesSorted(statusFilter, sort, dir)
                : dao.getMoviesPaged(statusFilter, offset, PAGE_SIZE, sort, dir));
        request.setAttribute("statusFilter", statusFilter);
        request.setAttribute("sort", sort);
        request.setAttribute("dir", dir);
        request.setAttribute("showAll", showAll);
        request.setAttribute("totalMovies", totalMovies);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("messageVi", msgCode.isEmpty() ? "" : MESSAGES_VI.getOrDefault(msgCode, ""));
        request.setAttribute("messageEn", msgCode.isEmpty() ? "" : MESSAGES_EN.getOrDefault(msgCode, ""));
        request.setAttribute("msgIsError", msgCode.startsWith("err_"));

        request.getRequestDispatcher("/WEB-INF/views/admin/movies.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = trimOrEmpty(request.getParameter("action"));
        String statusFilter = normalizeStatus(request.getParameter("status"));
        String sort = trimOrEmpty(request.getParameter("sort"));
        String dir = trimOrEmpty(request.getParameter("dir"));
        String showAll = trimOrEmpty(request.getParameter("showAll"));

        String code;
        try {
            if (!"delete".equals(action)) {
                code = "err_invalid";
            } else {
                int movieId = Integer.parseInt(trimOrEmpty(request.getParameter("movieId")));
                if (dao.countShowtimesForMovie(movieId) > 0) {
                    code = "err_has_showtimes";
                } else {
                    code = dao.deleteMovie(movieId) ? "ok_delete" : "err_fail";
                }
            }
        } catch (NumberFormatException e) {
            code = "err_invalid";
        }

        String redirect = request.getContextPath() + "/admin/movies?status=" + statusFilter
                + (sort.isEmpty() ? "" : "&sort=" + sort)
                + (dir.isEmpty() ? "" : "&dir=" + dir)
                + ("1".equals(showAll) ? "&showAll=1" : "")
                + "&msg=" + code;
        response.sendRedirect(redirect);
    }

    private static String normalizeStatus(String raw) {
        String v = trimOrEmpty(raw).toUpperCase();
        return ("NOW_SHOWING".equals(v) || "COMING_SOON".equals(v) || "ENDED".equals(v)) ? v : "ALL";
    }
}
