package com.svc.controller;

import com.svc.dao.BookingDAO;
import com.svc.dao.MovieReviewDAO;
import com.svc.model.MovieReview;
import com.svc.model.User;
import com.svc.service.ProfanityFilterService;
import com.svc.util.JsonUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Locale;

@WebServlet(name = "ReviewController", urlPatterns = {
    "/api/reviews",
    "/api/reviews/create",
    "/api/reviews/update",
    "/api/reviews/delete",
    "/api/reviews/like"
})
public class ReviewController extends HttpServlet {

    private static final int PAGE_SIZE = 5;
    private static final int MIN_COMMENT_LEN = 3;
    private static final int MAX_COMMENT_LEN = 1000;

    private final MovieReviewDAO reviewDAO = new MovieReviewDAO();
    private final BookingDAO bookingDAO = new BookingDAO();
    private final ProfanityFilterService profanityFilter = ProfanityFilterService.getInstance();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int movieId = parseIntSafe(request.getParameter("movieId"), -1);
        if (movieId <= 0) {
            JsonUtil.writeJson(response, HttpServletResponse.SC_BAD_REQUEST,
                    "{\"success\":false,\"message\":\"Invalid movieId\"}");
            return;
        }

        HttpSession session = request.getSession(false);
        User currentUser = session != null ? (User) session.getAttribute("currentUser") : null;
        int currentUserId = currentUser != null ? currentUser.getUserId() : 0;
        boolean isAdmin = isRole(currentUser, "ADMIN");
        boolean canSeeRoleBadges = isStaffOrAdmin(currentUser);
        BookingDAO.ReviewEligibility elig = currentUser != null && !canSeeRoleBadges
                ? bookingDAO.checkReviewEligibility(currentUserId, movieId)
                : null;
        boolean canWriteReview = currentUser != null
                && (canSeeRoleBadges || (elig != null && BookingDAO.ReviewEligibility.ELIGIBLE.equals(elig.getStatus())));
        String reviewBlockReason = (currentUser == null || canWriteReview)
                ? "NONE"
                : (elig != null ? elig.getStatus() : BookingDAO.ReviewEligibility.NO_TICKET);
        String eligibleAfter = (elig != null && !canWriteReview) ? elig.getEligibleAfter() : "";

        List<MovieReview> all = reviewDAO.getReviewsByMovieId(movieId, currentUserId);
        int totalCount = all.size();
        double avgRating = computeAverageRating(all);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalCount / PAGE_SIZE));
        int page = Math.max(1, Math.min(parseIntSafe(request.getParameter("page"), 1), totalPages));

        int from = (page - 1) * PAGE_SIZE;
        int to = Math.min(from + PAGE_SIZE, totalCount);
        List<MovieReview> paged = all.subList(from, to);

        int startPage = Math.max(1, page - 1);
        int endPage = Math.min(totalPages, startPage + 2);
        startPage = Math.max(1, endPage - 2);

        SimpleDateFormat fmt = new SimpleDateFormat("HH:mm - dd/MM/yyyy");
        StringBuilder items = new StringBuilder("[");
        for (int i = 0; i < paged.size(); i++) {
            MovieReview r = paged.get(i);
            boolean isOwner = currentUser != null && currentUser.getUserId() == r.getUserId();
            boolean canEdit = isOwner;
            boolean canDelete = isOwner || isAdmin;
            String displayName = r.isAnonymous() ? "" : (r.getAuthorName() != null ? r.getAuthorName() : "");
            String displayRole = canSeeRoleBadges ? (r.getAuthorRole() != null ? r.getAuthorRole().trim() : "") : "";
            String createdStr = formatTs(fmt, r.getCreatedAt());
            String updatedStr = formatTs(fmt, r.getUpdatedAt());

            if (i > 0) {
                items.append(',');
            }
            items.append('{')
                    .append("\"reviewId\":").append(r.getReviewId()).append(',')
                    .append("\"movieId\":").append(r.getMovieId()).append(',')
                    .append("\"rating\":").append(r.getRating()).append(',')
                    .append("\"comment\":\"").append(JsonUtil.escape(r.getComment())).append("\",")
                    .append("\"anonymous\":").append(r.isAnonymous()).append(',')
                    .append("\"displayName\":\"").append(JsonUtil.escape(displayName)).append("\",")
                    .append("\"displayRole\":\"").append(JsonUtil.escape(displayRole)).append("\",")
                    .append("\"isOwner\":").append(isOwner).append(',')
                    .append("\"canEdit\":").append(canEdit).append(',')
                    .append("\"canDelete\":").append(canDelete).append(',')
                    .append("\"likeCount\":").append(r.getLikeCount()).append(',')
                    .append("\"likedByMe\":").append(r.isLikedByMe()).append(',')
                    .append("\"verifiedViewer\":").append(r.isVerifiedViewer()).append(',')
                    .append("\"createdAt\":\"").append(JsonUtil.escape(createdStr)).append("\",")
                    .append("\"updatedAt\":\"").append(JsonUtil.escape(updatedStr)).append("\"")
                    .append('}');
        }
        items.append(']');

        String json = "{"
                + "\"success\":true,"
                + "\"avgRating\":" + avgRating + ","
                + "\"formattedAvgRating\":\"" + JsonUtil.escape(formatAvgRating(avgRating, totalCount)) + "\","
                + "\"totalCount\":" + totalCount + ","
                + "\"canWriteReview\":" + canWriteReview + ","
                + "\"reviewBlockReason\":\"" + JsonUtil.escape(reviewBlockReason) + "\","
                + "\"eligibleAfter\":\"" + JsonUtil.escape(eligibleAfter) + "\","
                + "\"page\":" + page + ","
                + "\"totalPages\":" + totalPages + ","
                + "\"startPage\":" + startPage + ","
                + "\"endPage\":" + endPage + ","
                + "\"items\":" + items
                + "}";
        JsonUtil.writeJson(response, HttpServletResponse.SC_OK, json);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            JsonUtil.writeJson(response, HttpServletResponse.SC_UNAUTHORIZED,
                    "{\"success\":false,\"code\":\"AUTH_REQUIRED\",\"message\":\"Vui lòng đăng nhập để thực hiện thao tác này.\"}");
            return;
        }

        String path = request.getServletPath();
        switch (path) {
            case "/api/reviews/create" -> handleCreate(request, response, user);
            case "/api/reviews/update" -> handleUpdate(request, response, user);
            case "/api/reviews/delete" -> handleDelete(request, response, user);
            case "/api/reviews/like" -> handleLike(request, response, user);
            default -> JsonUtil.writeJson(response, HttpServletResponse.SC_NOT_FOUND,
                    "{\"success\":false,\"message\":\"Unsupported endpoint\"}");
        }
    }

    private void handleCreate(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        int movieId = parseIntSafe(request.getParameter("movieId"), -1);
        int rating = parseIntSafe(request.getParameter("rating"), 0);
        String comment = normalizeComment(request.getParameter("comment"));
        boolean isAnonymous = parseBoolean(request.getParameter("isAnonymous"));

        if (movieId <= 0) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "INVALID_MOVIE", "Phim không hợp lệ.");
            return;
        }
        if (!ensureReviewEligibility(response, user, movieId)) {
            return;
        }
        if (rating < 1 || rating > 5) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "INVALID_RATING", "Vui lòng chọn số sao từ 1 đến 5.");
            return;
        }
        if (comment.length() < MIN_COMMENT_LEN || comment.length() > MAX_COMMENT_LEN) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "INVALID_LENGTH",
                    "Nội dung đánh giá phải từ 3 đến 1000 ký tự.");
            return;
        }

        ProfanityFilterService.ValidationResult check = profanityFilter.validate(comment);
        if (!check.isClean()) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "PROFANITY_DETECTED",
                    "Nội dung chứa từ ngữ hoặc ký tự không phù hợp. Vui lòng chỉnh sửa trước khi gửi.");
            return;
        }

        int newId = reviewDAO.createReview(movieId, user.getUserId(), rating, comment, isAnonymous);
        if (newId <= 0) {
            writeError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "DB_ERROR",
                    "Không thể lưu đánh giá lúc này. Vui lòng thử lại.");
            return;
        }

        writeSuccessWithStats(response, movieId, user, "Đã gửi đánh giá của bạn.");
    }

    private void handleUpdate(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        int reviewId = parseIntSafe(request.getParameter("reviewId"), -1);
        int rating = parseIntSafe(request.getParameter("rating"), 0);
        String comment = normalizeComment(request.getParameter("comment"));
        boolean isAnonymous = parseBoolean(request.getParameter("isAnonymous"));

        MovieReview existing = reviewId > 0 ? reviewDAO.getReviewById(reviewId) : null;
        if (existing == null) {
            writeError(response, HttpServletResponse.SC_NOT_FOUND, "NOT_FOUND", "Không tìm thấy đánh giá.");
            return;
        }
        if (existing.getUserId() != user.getUserId()) {
            writeError(response, HttpServletResponse.SC_FORBIDDEN, "FORBIDDEN", "Bạn không có quyền sửa đánh giá này.");
            return;
        }
        if (!ensureReviewEligibility(response, user, existing.getMovieId())) {
            return;
        }
        if (rating < 1 || rating > 5) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "INVALID_RATING", "Vui lòng chọn số sao từ 1 đến 5.");
            return;
        }
        if (comment.length() < MIN_COMMENT_LEN || comment.length() > MAX_COMMENT_LEN) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "INVALID_LENGTH",
                    "Nội dung đánh giá phải từ 3 đến 1000 ký tự.");
            return;
        }

        ProfanityFilterService.ValidationResult check = profanityFilter.validate(comment);
        if (!check.isClean()) {
            writeError(response, HttpServletResponse.SC_BAD_REQUEST, "PROFANITY_DETECTED",
                    "Nội dung chứa từ ngữ hoặc ký tự không phù hợp. Vui lòng chỉnh sửa trước khi lưu.");
            return;
        }

        boolean ok = reviewDAO.updateReview(reviewId, user.getUserId(), rating, comment, isAnonymous);
        if (!ok) {
            writeError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "DB_ERROR",
                    "Không thể cập nhật đánh giá. Vui lòng thử lại.");
            return;
        }

        writeSuccessWithStats(response, existing.getMovieId(), user, "Đã cập nhật đánh giá.");
    }

    private void handleDelete(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        int reviewId = parseIntSafe(request.getParameter("reviewId"), -1);
        MovieReview existing = reviewId > 0 ? reviewDAO.getReviewById(reviewId) : null;
        if (existing == null) {
            writeError(response, HttpServletResponse.SC_NOT_FOUND, "NOT_FOUND", "Không tìm thấy đánh giá.");
            return;
        }
        boolean isAdmin = isRole(user, "ADMIN");
        if (existing.getUserId() != user.getUserId() && !isAdmin) {
            writeError(response, HttpServletResponse.SC_FORBIDDEN, "FORBIDDEN", "Bạn không có quyền xóa đánh giá này.");
            return;
        }

        boolean ok = reviewDAO.deleteReview(reviewId, user.getUserId(), isAdmin);
        if (!ok) {
            writeError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "DB_ERROR",
                    "Không thể xóa đánh giá. Vui lòng thử lại.");
            return;
        }

        writeSuccessWithStats(response, existing.getMovieId(), user, "Đã xóa đánh giá.");
    }

    private void handleLike(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        int reviewId = parseIntSafe(request.getParameter("reviewId"), -1);
        if (reviewId <= 0 || reviewDAO.getReviewById(reviewId) == null) {
            writeError(response, HttpServletResponse.SC_NOT_FOUND, "NOT_FOUND", "Không tìm thấy đánh giá.");
            return;
        }
        int[] res = reviewDAO.toggleLike(reviewId, user.getUserId());
        String json = "{\"success\":true,\"liked\":" + (res[0] == 1) + ",\"likeCount\":" + res[1] + "}";
        JsonUtil.writeJson(response, HttpServletResponse.SC_OK, json);
    }

    private void writeSuccessWithStats(HttpServletResponse response, int movieId, User user, String message)
            throws IOException {
        List<MovieReview> all = reviewDAO.getReviewsByMovieId(movieId);
        int totalCount = all.size();
        double avgRating = computeAverageRating(all);
        String json = "{"
                + "\"success\":true,"
                + "\"message\":\"" + JsonUtil.escape(message) + "\","
                + "\"avgRating\":" + avgRating + ","
                + "\"formattedAvgRating\":\"" + JsonUtil.escape(formatAvgRating(avgRating, totalCount)) + "\","
                + "\"totalCount\":" + totalCount
                + "}";
        JsonUtil.writeJson(response, HttpServletResponse.SC_OK, json);
    }

    private boolean ensureReviewEligibility(HttpServletResponse response, User user, int movieId) throws IOException {
        if (isStaffOrAdmin(user)) {
            return true;
        }
        BookingDAO.ReviewEligibility elig = bookingDAO.checkReviewEligibility(user.getUserId(), movieId);
        if (BookingDAO.ReviewEligibility.ELIGIBLE.equals(elig.getStatus())) {
            return true;
        }
        if (BookingDAO.ReviewEligibility.WAITING_SHOWTIME.equals(elig.getStatus())) {
            String timeSuffix = elig.getEligibleAfter().isEmpty() ? "" : " (" + elig.getEligibleAfter() + ")";
            writeError(response, HttpServletResponse.SC_FORBIDDEN, "SHOWTIME_NOT_ENDED",
                    "Bạn đã mua vé phim này! Tính năng đánh giá sẽ mở sau khi suất chiếu kết thúc" + timeSuffix + ".");
        } else if (BookingDAO.ReviewEligibility.WAITING_CHECKIN.equals(elig.getStatus())) {
            writeError(response, HttpServletResponse.SC_FORBIDDEN, "CHECKIN_REQUIRED",
                    "Vé của bạn chưa được nhân viên soát vào rạp. Tính năng đánh giá sẽ mở sau khi bạn vào rạp và xem xong phim.");
        } else {
            writeError(response, HttpServletResponse.SC_FORBIDDEN, "VERIFIED_VIEWER_REQUIRED",
                    "Chỉ tài khoản đã soát vé vào rạp và xem xong phim này mới được viết đánh giá.");
        }
        return false;
    }

    private static boolean isRole(User user, String expectedRole) {
        if (user == null || user.getRole() == null) {
            return false;
        }
        return expectedRole.equalsIgnoreCase(user.getRole().trim());
    }

    private static boolean isStaffOrAdmin(User user) {
        return isRole(user, "STAFF") || isRole(user, "ADMIN");
    }

    private static double computeAverageRating(List<MovieReview> list) {
        if (list == null || list.isEmpty()) {
            return 0.0;
        }
        int sum = 0;
        for (MovieReview r : list) {
            sum += r.getRating();
        }
        return Math.round(((double) sum / list.size()) * 10.0) / 10.0;
    }

    private static void writeError(HttpServletResponse response, int status, String code, String msg) throws IOException {
        String json = "{\"success\":false,\"code\":\"" + JsonUtil.escape(code)
                + "\",\"message\":\"" + JsonUtil.escape(msg) + "\"}";
        JsonUtil.writeJson(response, status, json);
    }

    private static String normalizeComment(String raw) {
        return raw == null ? "" : raw.trim().replaceAll("\\s+", " ");
    }

    private static boolean parseBoolean(String val) {
        return "true".equalsIgnoreCase(val) || "1".equals(val) || "on".equalsIgnoreCase(val);
    }

    private static int parseIntSafe(String val, int fallback) {
        if (val == null || val.isBlank()) {
            return fallback;
        }
        try {
            return Integer.parseInt(val.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }

    private static String formatTs(SimpleDateFormat fmt, Timestamp ts) {
        return ts != null ? fmt.format(ts) : "";
    }

    private static String formatAvgRating(double avgRating, int reviewCount) {
        if (reviewCount <= 0 || avgRating <= 0) {
            return "0";
        }
        double rounded = Math.round(avgRating * 10.0) / 10.0;
        if (rounded == Math.floor(rounded)) {
            return String.valueOf((int) rounded);
        }
        return String.format(Locale.US, "%.1f", rounded);
    }
}
