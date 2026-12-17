package com.svc.controller;

import com.svc.dao.AdminReviewDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import com.svc.service.ProfanityFilterService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;
import java.util.regex.PatternSyntaxException;

@WebServlet(name = "AdminReviewController", urlPatterns = {"/admin/reviews"})
public class AdminReviewController extends HttpServlet {

    private static final int PAGE_SIZE = 15;
    private static final Set<String> VALID_MATCH_TYPES = Set.of("WORD", "PHRASE", "SYMBOL_REGEX");
    private final AdminReviewDAO dao = new AdminReviewDAO();

    private static final Map<String, String> MESSAGES_VI = Map.of(
            "ok_del_review", "Đã xóa bình luận vi phạm.",
            "ok_add_word", "Đã thêm từ cấm mới và làm mới bộ lọc.",
            "ok_edit_word", "Đã cập nhật từ cấm và làm mới bộ lọc.",
            "ok_toggle_word", "Đã cập nhật trạng thái từ cấm.",
            "ok_del_word", "Đã xóa từ cấm.",
            "err_dup_word", "Từ/mẫu cấm này đã tồn tại.",
            "err_regex", "Biểu thức Regex không hợp lệ.",
            "err_invalid", "Dữ liệu không hợp lệ.",
            "err_fail", "Thao tác thất bại."
    );

    private static final Map<String, String> MESSAGES_EN = Map.of(
            "ok_del_review", "Review deleted.",
            "ok_add_word", "Banned word added and filter cache refreshed.",
            "ok_edit_word", "Banned word updated and filter cache refreshed.",
            "ok_toggle_word", "Banned word status updated.",
            "ok_del_word", "Banned word deleted.",
            "err_dup_word", "This banned pattern already exists.",
            "err_regex", "Invalid regex pattern.",
            "err_invalid", "Invalid input.",
            "err_fail", "Operation failed."
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String tab = "banned".equalsIgnoreCase(trimOrEmpty(request.getParameter("tab"))) ? "banned" : "reviews";
        Integer movieId = parsePositiveInt(request.getParameter("movieId"));
        Integer ratingFilter = parseRating(request.getParameter("rating"));

        int page = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null && !pageParam.isBlank()) {
            try {
                page = Math.max(1, Integer.parseInt(pageParam.trim()));
            } catch (NumberFormatException ignored) {
                page = 1;
            }
        }

        int totalReviews = dao.countReviews(movieId, ratingFilter);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalReviews / PAGE_SIZE));
        page = Math.min(page, totalPages);
        int offset = (page - 1) * PAGE_SIZE;

        int startPage = Math.max(1, page - 2);
        int endPage = Math.min(totalPages, startPage + 4);
        if (endPage - startPage < 4) {
            startPage = Math.max(1, endPage - 4);
        }

        String wordSort = trimOrEmpty(request.getParameter("sort"));
        if (wordSort.isEmpty()) wordSort = "id";
        String wordDir = "asc".equalsIgnoreCase(trimOrEmpty(request.getParameter("dir"))) ? "asc" : "desc";
        List<Map<String, Object>> bannedWords = dao.getAllBannedWords(wordSort, wordDir);
        String msgCode = trimOrEmpty(request.getParameter("msg"));

        request.setAttribute("activeAdminPage", "reviews");
        request.setAttribute("tab", tab);
        request.setAttribute("wordSort", wordSort);
        request.setAttribute("wordDir", wordDir);
        request.setAttribute("reviews", dao.getReviewsPaged(movieId, ratingFilter, offset, PAGE_SIZE));
        request.setAttribute("movies", dao.getMovieOptions());
        request.setAttribute("bannedWords", bannedWords);
        request.setAttribute("totalReviews", totalReviews);
        request.setAttribute("totalAllReviews", dao.countReviews(null, null));
        request.setAttribute("totalBannedWords", bannedWords.size());
        request.setAttribute("filterMovieId", movieId);
        request.setAttribute("filterRating", ratingFilter);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("messageVi", msgCode.isEmpty() ? "" : MESSAGES_VI.getOrDefault(msgCode, ""));
        request.setAttribute("messageEn", msgCode.isEmpty() ? "" : MESSAGES_EN.getOrDefault(msgCode, ""));
        request.setAttribute("msgIsError", msgCode.startsWith("err_"));

        request.getRequestDispatcher("/WEB-INF/views/admin/reviews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = trimOrEmpty(request.getParameter("action"));
        String tab = "reviews";
        String code;

        try {
            if ("deleteReview".equals(action)) {
                int reviewId = Integer.parseInt(trimOrEmpty(request.getParameter("reviewId")));
                code = dao.deleteReview(reviewId) ? "ok_del_review" : "err_fail";
            } else if ("addWord".equals(action)) {
                tab = "banned";
                String pattern = trimOrEmpty(request.getParameter("pattern"));
                String matchType = trimOrEmpty(request.getParameter("matchType")).toUpperCase();
                String category = trimOrEmpty(request.getParameter("category")).toUpperCase();
                int severity = Integer.parseInt(trimOrEmpty(request.getParameter("severity")));
                if (pattern.isEmpty() || !VALID_MATCH_TYPES.contains(matchType) || category.isEmpty() || severity < 1 || severity > 3) {
                    code = "err_invalid";
                } else {
                    if ("SYMBOL_REGEX".equals(matchType)) {
                        try {
                            Pattern.compile(pattern);
                        } catch (PatternSyntaxException ex) {
                            response.sendRedirect(request.getContextPath() + "/admin/reviews?tab=banned&msg=err_regex");
                            return;
                        }
                    }
                    int res = dao.insertBannedWord(pattern, matchType, category, severity);
                    if (res == -2) {
                        code = "err_dup_word";
                    } else if (res > 0) {
                        ProfanityFilterService.getInstance().invalidateCache();
                        code = "ok_add_word";
                    } else {
                        code = "err_fail";
                    }
                }
            } else if ("editWord".equals(action)) {
                tab = "banned";
                int wordId = Integer.parseInt(trimOrEmpty(request.getParameter("wordId")));
                String pattern = trimOrEmpty(request.getParameter("pattern"));
                String matchType = trimOrEmpty(request.getParameter("matchType")).toUpperCase();
                String category = trimOrEmpty(request.getParameter("category")).toUpperCase();
                int severity = Integer.parseInt(trimOrEmpty(request.getParameter("severity")));
                if (pattern.isEmpty() || !VALID_MATCH_TYPES.contains(matchType) || category.isEmpty() || severity < 1 || severity > 3) {
                    code = "err_invalid";
                } else {
                    if ("SYMBOL_REGEX".equals(matchType)) {
                        try {
                            Pattern.compile(pattern);
                        } catch (PatternSyntaxException ex) {
                            response.sendRedirect(request.getContextPath() + "/admin/reviews?tab=banned&msg=err_regex");
                            return;
                        }
                    }
                    int res = dao.updateBannedWord(wordId, pattern, matchType, category, severity);
                    if (res == -2) {
                        code = "err_dup_word";
                    } else if (res > 0) {
                        ProfanityFilterService.getInstance().invalidateCache();
                        code = "ok_edit_word";
                    } else {
                        code = "err_fail";
                    }
                }
            } else if ("toggleWord".equals(action)) {
                tab = "banned";
                int wordId = Integer.parseInt(trimOrEmpty(request.getParameter("wordId")));
                if (dao.toggleBannedWord(wordId)) {
                    ProfanityFilterService.getInstance().invalidateCache();
                    code = "ok_toggle_word";
                } else {
                    code = "err_fail";
                }
            } else if ("deleteWord".equals(action)) {
                tab = "banned";
                int wordId = Integer.parseInt(trimOrEmpty(request.getParameter("wordId")));
                if (dao.deleteBannedWord(wordId)) {
                    ProfanityFilterService.getInstance().invalidateCache();
                    code = "ok_del_word";
                } else {
                    code = "err_fail";
                }
            } else {
                code = "err_invalid";
            }
        } catch (RuntimeException e) {
            code = "err_invalid";
        }

        String sort = trimOrEmpty(request.getParameter("sort"));
        String dir = trimOrEmpty(request.getParameter("dir"));
        response.sendRedirect(request.getContextPath() + "/admin/reviews?tab=" + tab
                + (sort.isEmpty() ? "" : "&sort=" + sort)
                + (dir.isEmpty() ? "" : "&dir=" + dir)
                + "&msg=" + code);
    }

    private static Integer parsePositiveInt(String raw) {
        if (raw == null || raw.isBlank()) return null;
        try {
            int val = Integer.parseInt(raw.trim());
            return val > 0 ? val : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private static Integer parseRating(String raw) {
        Integer v = parsePositiveInt(raw);
        return (v != null && v >= 1 && v <= 5) ? v : null;
    }
}
