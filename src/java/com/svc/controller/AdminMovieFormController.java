package com.svc.controller;

import com.svc.dao.ActorDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import com.svc.dao.AdminMovieDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

@WebServlet(name = "AdminMovieFormController", urlPatterns = {"/admin/movie-form"})
public class AdminMovieFormController extends HttpServlet {

    private static final Set<String> VALID_AGES = Set.of("P", "K", "T13", "T16", "T18");
    private static final Set<String> VALID_FORMATS = Set.of("2D", "3D", "IMAX", "4DX");
    private static final Set<String> VALID_STATUSES = Set.of("NOW_SHOWING", "COMING_SOON", "ENDED");
    private static final DateTimeFormatter FLEX_DMY_FMT = DateTimeFormatter.ofPattern("d/M/uuuu");
    private static final Pattern HTTP_URL_PATTERN = Pattern.compile("^https?://.+", Pattern.CASE_INSENSITIVE);
    private static final Pattern YOUTUBE_URL_PATTERN = Pattern.compile(
            "^https?://(www\\.|m\\.)?(youtube\\.com/(watch\\?v=[\\w-]{11}.*|embed/[\\w-]{11}.*|shorts/[\\w-]{11}.*)|youtu\\.be/[\\w-]{11}.*)$",
            Pattern.CASE_INSENSITIVE
    );

    private final AdminMovieDAO movieDAO = new AdminMovieDAO();
    private final ActorDAO actorDAO = new ActorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer movieId = parsePositiveInt(request.getParameter("id"));
        Map<String, Object> movie = null;
        if (movieId != null) {
            movie = movieDAO.findMovieForEdit(movieId);
            if (movie == null) {
                response.sendRedirect(request.getContextPath() + "/admin/movies?msg=err_not_found");
                return;
            }
        } else {
            movie = defaultMovieForm();
        }

        prepareFormAttributes(request, movie, null, null);
        request.getRequestDispatcher("/WEB-INF/views/admin/movie-form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Integer movieId = parsePositiveInt(request.getParameter("movieId"));

        String durationRaw = trimOrEmpty(request.getParameter("duration"));
        String releaseRaw = trimOrEmpty(request.getParameter("releaseDate"));
        String endRaw = trimOrEmpty(request.getParameter("endDate"));
        String ageRating = trimOrEmpty(request.getParameter("ageRating")).toUpperCase();
        String formats = normalizeFormats(request.getParameterValues("formats"));
        String status = trimOrEmpty(request.getParameter("status")).toUpperCase();
        String posterUrl = trimOrEmpty(request.getParameter("posterUrl"));
        String trailerUrl = trimOrEmpty(request.getParameter("trailerUrl"));

        String titleVi = trimOrEmpty(request.getParameter("titleVi"));
        String genreVi = trimOrEmpty(request.getParameter("genreVi"));
        String directorVi = trimOrEmpty(request.getParameter("directorVi"));
        String descVi = trimOrEmpty(request.getParameter("descVi"));

        boolean hasEn = "1".equals(request.getParameter("enableEn")) || "on".equalsIgnoreCase(request.getParameter("enableEn"));
        String titleEn = trimOrEmpty(request.getParameter("titleEn"));
        String genreEn = trimOrEmpty(request.getParameter("genreEn"));
        String directorEn = trimOrEmpty(request.getParameter("directorEn"));
        String descEn = trimOrEmpty(request.getParameter("descEn"));

        String[] actorIds = request.getParameterValues("castActorIds");
        String[] actorRoles = request.getParameterValues("castRoleNames");
        List<Map<String, String>> castList = new ArrayList<>();
        List<Map<String, Object>> previewCast = new ArrayList<>();
        StringBuilder castCsv = new StringBuilder();

        if (actorIds != null) {
            for (int i = 0; i < actorIds.length; i++) {
                Integer aid = parsePositiveInt(actorIds[i]);
                if (aid == null) continue;
                Map<String, Object> actor = actorDAO.findById(aid);
                if (actor == null) continue;
                String actorName = String.valueOf(actor.get("actorName"));
                String avatarUrl = actor.get("avatarUrl") != null ? String.valueOf(actor.get("avatarUrl")) : "";
                String roleName = (actorRoles != null && i < actorRoles.length) ? trimOrEmpty(actorRoles[i]) : "";

                Map<String, String> c = new HashMap<>();
                c.put("actorName", actorName);
                c.put("roleName", roleName);
                c.put("avatarUrl", avatarUrl);
                castList.add(c);

                Map<String, Object> pc = new HashMap<>();
                pc.put("actorId", aid);
                pc.put("actorName", actorName);
                pc.put("roleName", roleName);
                pc.put("avatarUrl", avatarUrl);
                previewCast.add(pc);

                if (castCsv.length() > 0) castCsv.append(", ");
                castCsv.append(actorName);
            }
        }

        String[] galleryUrls = request.getParameterValues("galleryImageUrls");
        String[] galleryCaptions = request.getParameterValues("galleryCaptions");
        List<Map<String, String>> galleryList = new ArrayList<>();
        List<Map<String, Object>> previewGallery = new ArrayList<>();
        if (galleryUrls != null) {
            for (int i = 0; i < galleryUrls.length; i++) {
                String gUrl = trimOrEmpty(galleryUrls[i]);
                if (gUrl.isEmpty()) continue;
                String gCap = (galleryCaptions != null && i < galleryCaptions.length) ? trimOrEmpty(galleryCaptions[i]) : "";
                if (gCap.length() > 200) gCap = gCap.substring(0, 200);

                Map<String, String> g = new HashMap<>();
                g.put("imageUrl", gUrl);
                g.put("caption", gCap);
                galleryList.add(g);

                Map<String, Object> pg = new HashMap<>();
                pg.put("imageUrl", gUrl);
                pg.put("caption", gCap);
                previewGallery.add(pg);
            }
        }

        Map<String, Object> formState = new HashMap<>();
        formState.put("movieId", movieId);
        formState.put("duration", durationRaw);
        formState.put("releaseDate", releaseRaw);
        formState.put("endDate", endRaw);
        formState.put("ageRating", ageRating.isEmpty() ? "P" : ageRating);
        formState.put("formats", formats);
        formState.put("status", status.isEmpty() ? "NOW_SHOWING" : status);
        formState.put("posterUrl", posterUrl);
        formState.put("trailerUrl", trailerUrl);
        formState.put("titleVi", titleVi);
        formState.put("genreVi", genreVi);
        formState.put("directorVi", directorVi);
        formState.put("descVi", descVi);
        formState.put("hasEn", hasEn);
        formState.put("titleEn", titleEn);
        formState.put("genreEn", genreEn);
        formState.put("directorEn", directorEn);
        formState.put("descEn", descEn);
        formState.put("castList", previewCast);
        formState.put("galleryList", previewGallery);

        int duration = 0;
        try {
            duration = Integer.parseInt(durationRaw);
        } catch (NumberFormatException ignored) {
        }
        if (duration < 1 || duration > 1440) {
            forwardError(request, response, formState,
                    "Thời lượng phim phải từ 1 đến 1440 phút (tối đa 24 giờ).",
                    "Movie duration must be between 1 and 1440 minutes (max 24 hours).");
            return;
        }

        Date releaseDate = parseFlexibleDate(releaseRaw);
        if (releaseDate == null) {
            forwardError(request, response, formState,
                    "Vui lòng nhập ngày khởi chiếu hợp lệ (dd/mm/yyyy).",
                    "Please enter a valid release date (dd/mm/yyyy).");
            return;
        }

        Date endDate = null;
        if (!endRaw.isEmpty()) {
            endDate = parseFlexibleDate(endRaw);
            if (endDate == null) {
                forwardError(request, response, formState,
                        "Ngày kết thúc không hợp lệ (dd/mm/yyyy).",
                        "Invalid end date (dd/mm/yyyy).");
                return;
            }
            if (endDate.before(releaseDate)) {
                forwardError(request, response, formState,
                        "Ngày kết thúc phải sau hoặc bằng ngày khởi chiếu.",
                        "End date must be on or after the release date.");
                return;
            }
        }

        if (!VALID_AGES.contains(ageRating) || !VALID_STATUSES.contains(status)) {
            forwardError(request, response, formState,
                    "Giới hạn tuổi hoặc trạng thái phim không hợp lệ.",
                    "Invalid age rating or movie status.");
            return;
        }

        if (!posterUrl.isEmpty() && !HTTP_URL_PATTERN.matcher(posterUrl).matches()) {
            forwardError(request, response, formState,
                    "Poster URL phải bắt đầu bằng http:// hoặc https://.",
                    "Poster URL must start with http:// or https://.");
            return;
        }

        if (!trailerUrl.isEmpty() && !YOUTUBE_URL_PATTERN.matcher(trailerUrl).matches()) {
            forwardError(request, response, formState,
                    "Trailer URL không hợp lệ: chỉ chấp nhận đường dẫn YouTube (youtube.com/watch?v=..., youtu.be/..., youtube.com/embed/...).",
                    "Invalid Trailer URL: only YouTube links are accepted (youtube.com/watch?v=..., youtu.be/..., youtube.com/embed/...).");
            return;
        }

        if (titleVi.isEmpty()) {
            forwardError(request, response, formState,
                    "Vui lòng nhập tên phim (Tiếng Việt).",
                    "Please enter the movie title (Vietnamese).");
            return;
        }

        Map<String, Object> saveData = new HashMap<>();
        saveData.put("titleVi", titleVi);
        saveData.put("genreVi", genreVi);
        saveData.put("directorVi", directorVi);
        saveData.put("descVi", descVi);
        saveData.put("hasEn", hasEn);
        saveData.put("titleEn", titleEn);
        saveData.put("genreEn", genreEn);
        saveData.put("directorEn", directorEn);
        saveData.put("descEn", descEn);
        saveData.put("duration", duration);
        saveData.put("releaseDate", releaseDate);
        saveData.put("endDate", endDate);
        saveData.put("ageRating", ageRating);
        saveData.put("formats", formats);
        saveData.put("status", status);
        saveData.put("posterUrl", posterUrl.isEmpty() ? null : posterUrl);
        saveData.put("trailerUrl", trailerUrl.isEmpty() ? null : trailerUrl);
        saveData.put("castCsv", castCsv.toString());

        for (Map<String, String> g : galleryList) {
            String gUrl = g.get("imageUrl");
            boolean isUploadPath = gUrl.startsWith(request.getContextPath() + "/assets/uploads/")
                    || gUrl.startsWith("/assets/uploads/");
            boolean isHttp = HTTP_URL_PATTERN.matcher(gUrl).matches()
                    && !gUrl.toLowerCase().contains("youtube.com")
                    && !gUrl.toLowerCase().contains("youtu.be");
            if ((!isUploadPath && !isHttp) || gUrl.length() > 500) {
                forwardError(request, response, formState,
                        "Ảnh trong bộ sưu tập phải là URL http(s):// hợp lệ (không dùng link YouTube).",
                        "Gallery images must be valid http(s):// URLs (no YouTube links).");
                return;
            }
        }

        boolean ok = movieDAO.saveMovie(movieId, saveData, castList, galleryList);
        if (!ok) {
            forwardError(request, response, formState,
                    "Lưu phim thất bại, vui lòng thử lại.",
                    "Failed to save movie, please try again.");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/admin/movies?msg=" + (movieId == null ? "ok_add" : "ok_edit"));
    }

    private void forwardError(HttpServletRequest request, HttpServletResponse response,
                              Map<String, Object> movie, String msgVi, String msgEn)
            throws ServletException, IOException {
        prepareFormAttributes(request, movie, msgVi, msgEn);
        request.getRequestDispatcher("/WEB-INF/views/admin/movie-form.jsp").forward(request, response);
    }

    private void prepareFormAttributes(HttpServletRequest request, Map<String, Object> movie,
                                       String errVi, String errEn) {
        request.setAttribute("activeAdminPage", "movies");
        request.setAttribute("movie", movie);
        request.setAttribute("genrePairs", movieDAO.getAvailableGenrePairs());
        request.setAttribute("actors", actorDAO.getAllActors());
        request.setAttribute("errorVi", errVi != null ? errVi : "");
        request.setAttribute("errorEn", errEn != null ? errEn : "");
    }

    private Map<String, Object> defaultMovieForm() {
        Map<String, Object> m = new HashMap<>();
        m.put("duration", 120);
        m.put("ageRating", "P");
        m.put("formats", "2D");
        m.put("status", "NOW_SHOWING");
        m.put("hasEn", true);
        m.put("castList", new ArrayList<>());
        m.put("galleryList", new ArrayList<>());
        return m;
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

    private static String normalizeFormats(String[] rawFormats) {
        if (rawFormats == null || rawFormats.length == 0) return "2D";
        List<String> selected = new ArrayList<>();
        for (String f : rawFormats) {
            String upper = trimOrEmpty(f).toUpperCase();
            if (VALID_FORMATS.contains(upper) && !selected.contains(upper)) {
                selected.add(upper);
            }
        }
        return selected.isEmpty() ? "2D" : String.join(", ", selected);
    }

    private static Date parseFlexibleDate(String raw) {
        if (raw == null || raw.isBlank()) return null;
        String s = raw.trim();
        try {
            if (s.matches("^\\d{4}-\\d{2}-\\d{2}$")) {
                return Date.valueOf(s);
            }
            return Date.valueOf(LocalDate.parse(s, FLEX_DMY_FMT));
        } catch (IllegalArgumentException | DateTimeParseException e) {
            return null;
        }
    }
}
