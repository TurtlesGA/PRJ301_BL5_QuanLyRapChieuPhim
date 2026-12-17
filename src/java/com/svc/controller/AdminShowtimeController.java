package com.svc.controller;

import com.svc.dao.AdminShowtimeDAO;
import static com.svc.util.RequestParamUtil.trimOrEmpty;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.Map;

@WebServlet(name = "AdminShowtimeController", urlPatterns = {"/admin/showtimes"})
public class AdminShowtimeController extends HttpServlet {

    private static final int PAGE_SIZE = 15;
    private static final DateTimeFormatter DMY_FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter FLEX_DMY_FMT = DateTimeFormatter.ofPattern("d/M/uuuu");
    private static final DateTimeFormatter TIME_24H_FMT = DateTimeFormatter.ofPattern("HH:mm");
    private final AdminShowtimeDAO dao = new AdminShowtimeDAO();

    private static final Map<String, String> MESSAGES_VI = Map.ofEntries(
            Map.entry("ok_add", "Đã thêm suất chiếu."),
            Map.entry("ok_edit", "Đã cập nhật thông tin suất chiếu."),
            Map.entry("ok_toggle", "Đã thay đổi trạng thái mở/ngưng bán vé của suất chiếu."),
            Map.entry("ok_delete", "Đã xóa suất chiếu."),
            Map.entry("err_overlap", "Không thể lưu: phòng đã có suất khác trùng giờ trong ngày này."),
            Map.entry("err_has_bookings", "Không thể xóa: suất đã có đơn đặt vé."),
            Map.entry("err_room_booked", "Không thể đổi phòng: suất chiếu này đã có đơn đặt vé."),
            Map.entry("err_expired", "Không thể mở bán lại suất chiếu đã qua giờ chiếu."),
            Map.entry("err_invalid", "Dữ liệu không hợp lệ (kiểm tra ngày, giờ, giá)."),
            Map.entry("err_fail", "Thao tác thất bại.")
    );

    private static final Map<String, String> MESSAGES_EN = Map.ofEntries(
            Map.entry("ok_add", "Showtime added."),
            Map.entry("ok_edit", "Showtime updated."),
            Map.entry("ok_toggle", "Showtime sales status updated."),
            Map.entry("ok_delete", "Showtime deleted."),
            Map.entry("err_overlap", "Cannot save: room already has an overlapping showtime on this date."),
            Map.entry("err_has_bookings", "Cannot delete: showtime has existing bookings."),
            Map.entry("err_room_booked", "Cannot change room: showtime already has bookings."),
            Map.entry("err_expired", "Cannot reopen an expired showtime."),
            Map.entry("err_invalid", "Invalid input (check date, time, price)."),
            Map.entry("err_fail", "Operation failed.")
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = trimOrEmpty(request.getParameter("msg"));
        Integer filterMovieId = parsePositiveInt(request.getParameter("filterMovieId"));
        Date filterDate = parseDate(request.getParameter("filterDate"));
        String sort = trimOrEmpty(request.getParameter("sort"));
        if (sort.isEmpty()) sort = "date";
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

        int totalShowtimes = dao.countShowtimes(filterMovieId, filterDate);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalShowtimes / PAGE_SIZE));
        page = Math.min(page, totalPages);
        int offset = (page - 1) * PAGE_SIZE;

        int startPage = Math.max(1, page - 2);
        int endPage = Math.min(totalPages, startPage + 4);
        if (endPage - startPage < 4) {
            startPage = Math.max(1, endPage - 4);
        }

        int[] expired = dao.countExpiredSummary();
        String msgVi = code.isEmpty() ? "" : MESSAGES_VI.getOrDefault(code, "");
        String msgEn = code.isEmpty() ? "" : MESSAGES_EN.getOrDefault(code, "");
        if ("ok_cleanup".equals(code)) {
            int del = parseNonNegInt(request.getParameter("del"));
            int cls = parseNonNegInt(request.getParameter("cls"));
            int mov = parseNonNegInt(request.getParameter("mov"));
            if (del + cls + mov == 0) {
                msgVi = "Không có suất chiếu hay phim quá hạn nào cần dọn dẹp.";
                msgEn = "No expired showtimes or movies found to clean up.";
            } else {
                msgVi = "Đã dọn dẹp: xóa " + del + " suất chiếu trống quá hạn, đóng " + cls
                        + " suất đã có vé, chuyển " + mov + " phim quá hạn sang Đã kết thúc.";
                msgEn = "Cleanup complete: deleted " + del + " unbooked expired showtimes, closed " + cls
                        + " booked showtimes, marked " + mov + " expired movies as Ended.";
            }
        }

        request.setAttribute("activeAdminPage", "showtimes");
        request.setAttribute("showtimes", showAll
                ? dao.getAllShowtimesSorted(filterMovieId, filterDate, sort, dir)
                : dao.getShowtimesPaged(filterMovieId, filterDate, offset, PAGE_SIZE, sort, dir));
        request.setAttribute("movies", dao.getMovieOptions());
        request.setAttribute("rooms", dao.getRoomOptions());
        request.setAttribute("filterMovieId", filterMovieId);
        request.setAttribute("filterDate", filterDate != null ? filterDate.toLocalDate().format(DMY_FMT) : "");
        request.setAttribute("sort", sort);
        request.setAttribute("dir", dir);
        request.setAttribute("showAll", showAll);
        request.setAttribute("totalShowtimes", totalShowtimes);
        request.setAttribute("expiredShowtimeCount", expired[0]);
        request.setAttribute("expiredMovieCount", expired[1]);
        request.setAttribute("expiredCount", expired[0] + expired[1]);
        request.setAttribute("page", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("messageVi", msgVi);
        request.setAttribute("messageEn", msgEn);
        request.setAttribute("msgIsError", code.startsWith("err_"));
        request.getRequestDispatcher("/WEB-INF/views/admin/showtimes.jsp").forward(request, response);
    }

    private int parseNonNegInt(String raw) {
        if (raw == null || raw.isBlank()) return 0;
        try {
            return Math.max(0, Integer.parseInt(raw.trim()));
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private Integer parsePositiveInt(String raw) {
        if (raw == null || raw.isBlank()) return null;
        try {
            int val = Integer.parseInt(raw.trim());
            return val > 0 ? val : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private Date parseDate(String raw) {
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

    private LocalTime parse24hTime(String raw) {
        String s = trimOrEmpty(raw);
        if (s.matches("^[0-9]:[0-5][0-9]$")) {
            s = "0" + s;
        }
        return LocalTime.parse(s, TIME_24H_FMT);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = trimOrEmpty(request.getParameter("action"));
        if ("cleanup".equals(action)) {
            int[] res = dao.cleanupExpired();
            response.sendRedirect(request.getContextPath()
                    + "/admin/showtimes?msg=ok_cleanup&del=" + res[0] + "&cls=" + res[1] + "&mov=" + res[2]);
            return;
        }
        String code;
        try {
            code = "add".equals(action) ? addShowtime(request)
                    : "edit".equals(action) ? editShowtime(request)
                    : "toggle".equals(action) ? toggleShowtime(request)
                    : "delete".equals(action) ? deleteShowtime(request)
                    : "err_invalid";
        } catch (RuntimeException e) {
            code = "err_invalid";
        }
        StringBuilder redirect = new StringBuilder(request.getContextPath())
                .append("/admin/showtimes?msg=").append(code);
        String fMovie = trimOrEmpty(request.getParameter("filterMovieId"));
        String fDate = trimOrEmpty(request.getParameter("filterDate"));
        String sort = trimOrEmpty(request.getParameter("sort"));
        String dir = trimOrEmpty(request.getParameter("dir"));
        String showAll = trimOrEmpty(request.getParameter("showAll"));
        String page = trimOrEmpty(request.getParameter("page"));
        if (!fMovie.isEmpty()) redirect.append("&filterMovieId=").append(fMovie);
        if (!fDate.isEmpty()) redirect.append("&filterDate=").append(fDate);
        if (!sort.isEmpty()) redirect.append("&sort=").append(sort);
        if (!dir.isEmpty()) redirect.append("&dir=").append(dir);
        if ("1".equals(showAll)) redirect.append("&showAll=1");
        else if (!page.isEmpty()) redirect.append("&page=").append(page);
        response.sendRedirect(redirect.toString());
    }

    private String addShowtime(HttpServletRequest request) {
        int movieId = Integer.parseInt(trimOrEmpty(request.getParameter("movieId")));
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        Date showDate = parseDate(request.getParameter("showDate"));
        if (showDate == null) return "err_invalid";
        LocalTime localStart = parse24hTime(request.getParameter("startTime"));
        BigDecimal price = new BigDecimal(trimOrEmpty(request.getParameter("basePrice")));
        if (price.signum() <= 0) return "err_invalid";
        if (!dao.isRoomActive(roomId)) return "err_invalid";
        int duration = dao.getDuration(movieId);
        if (duration <= 0) return "err_invalid";
        int startMin = localStart.getHour() * 60 + localStart.getMinute();
        int endMin = startMin + duration;
        Time start = Time.valueOf(localStart);
        Time end = Time.valueOf(localStart.plusMinutes(duration));
        if (dao.hasOverlap(roomId, showDate, startMin, endMin)) return "err_overlap";
        return dao.insertShowtime(movieId, roomId, showDate, start, end, price) ? "ok_add" : "err_fail";
    }

    private String editShowtime(HttpServletRequest request) {
        int showtimeId = Integer.parseInt(trimOrEmpty(request.getParameter("showtimeId")));
        int movieId = Integer.parseInt(trimOrEmpty(request.getParameter("movieId")));
        int roomId = Integer.parseInt(trimOrEmpty(request.getParameter("roomId")));
        Date showDate = parseDate(request.getParameter("showDate"));
        if (showDate == null) return "err_invalid";
        LocalTime localStart = parse24hTime(request.getParameter("startTime"));
        BigDecimal price = new BigDecimal(trimOrEmpty(request.getParameter("basePrice")));
        if (price.signum() <= 0) return "err_invalid";
        if (!dao.isRoomActive(roomId)) return "err_invalid";
        int existingRoomId = dao.getRoomIdOfShowtime(showtimeId);
        if (existingRoomId <= 0) return "err_invalid";
        if (dao.countBookings(showtimeId) > 0 && existingRoomId != roomId) return "err_room_booked";
        int duration = dao.getDuration(movieId);
        if (duration <= 0) return "err_invalid";
        int startMin = localStart.getHour() * 60 + localStart.getMinute();
        int endMin = startMin + duration;
        Time start = Time.valueOf(localStart);
        Time end = Time.valueOf(localStart.plusMinutes(duration));
        if (dao.hasOverlap(roomId, showDate, startMin, endMin, showtimeId)) return "err_overlap";
        return dao.updateShowtime(showtimeId, movieId, roomId, showDate, start, end, price) ? "ok_edit" : "err_fail";
    }

    private String toggleShowtime(HttpServletRequest request) {
        int showtimeId = Integer.parseInt(trimOrEmpty(request.getParameter("showtimeId")));
        return dao.toggleShowtimeStatus(showtimeId) ? "ok_toggle" : "err_expired";
    }

    private String deleteShowtime(HttpServletRequest request) {
        int showtimeId = Integer.parseInt(trimOrEmpty(request.getParameter("showtimeId")));
        if (dao.countBookings(showtimeId) > 0) return "err_has_bookings";
        return dao.deleteShowtime(showtimeId) ? "ok_delete" : "err_fail";
    }
}
