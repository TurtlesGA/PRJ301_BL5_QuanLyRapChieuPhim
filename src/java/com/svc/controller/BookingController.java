package com.svc.controller;

import com.svc.dao.BookingDAO;
import com.svc.dao.ComboDAO;
import com.svc.dao.MovieDAO;
import com.svc.dao.MovieReviewDAO;
import com.svc.dao.SeatDAO;
import com.svc.dao.SeatLockDAO;
import com.svc.dao.ShowtimeDAO;
import com.svc.service.PricingService;
import com.svc.model.Booking;
import com.svc.model.BookingComboItem;
import com.svc.model.Movie;
import com.svc.model.Seat;
import com.svc.model.Showtime;
import com.svc.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Collectors;

@WebServlet(name = "BookingController", urlPatterns = {
    "/booking/showtimes",
    "/booking/seats",
    "/booking/combos",
    "/booking/checkout",
    "/booking/qr",
    "/booking/confirm",
    "/booking/cancel",
    "/booking/result",
    "/booking/ticket-pdf"
})
public class BookingController extends HttpServlet {

    private static final int MAX_SEATS_PER_BOOKING = 10;
    private static final int MAX_QTY_PER_COMBO = 8;
    private static final Set<String> ALLOWED_METHODS = Set.of("VietQR", "VNPAY", "Viettel Money", "MoMo");

    private final MovieDAO movieDAO = new MovieDAO();
    private final ShowtimeDAO showtimeDAO = new ShowtimeDAO();
    private final SeatDAO seatDAO = new SeatDAO();
    private final SeatLockDAO seatLockDAO = new SeatLockDAO();
    private final ComboDAO comboDAO = new ComboDAO();
    private final BookingDAO bookingDAO = new BookingDAO();
    private final MovieReviewDAO reviewDAO = new MovieReviewDAO();
    private final PricingService pricingService = new PricingService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        disableCache(response);
        User user = requireLogin(request, response);
        if (user == null) {
            return;
        }

        String path = request.getServletPath();
        if ("/booking/showtimes".equals(path)) {
            handleShowtimes(request, response);
            return;
        }

        switch (path) {
            case "/booking/seats" -> handleSeatSelection(request, response, user);
            case "/booking/qr" -> handleResumeQrPayment(request, response, user);
            case "/booking/result" -> handleBookingResult(request, response, user);
            case "/booking/ticket-pdf" -> handleTicketPdf(request, response, user);
            default -> response.sendRedirect(request.getContextPath() + "/movies?status=NOW_SHOWING");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        disableCache(response);
        User user = requireLogin(request, response);
        if (user == null) {
            return;
        }

        String path = request.getServletPath();
        switch (path) {
            case "/booking/combos" -> handleComboSelection(request, response, user);
            case "/booking/checkout" -> handleCheckout(request, response, user);
            case "/booking/qr" -> handleCreateQrPayment(request, response, user);
            case "/booking/confirm" -> handleUpdateStatus(request, response, user, "PAID");
            case "/booking/cancel" -> handleUpdateStatus(request, response, user, "CANCELLED");
            default -> response.sendRedirect(request.getContextPath() + "/movies?status=NOW_SHOWING");
        }
    }

    private User requireLogin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("currentUser") : null;
        if (user == null) {
            if ("GET".equalsIgnoreCase(request.getMethod())) {
                String query = request.getQueryString();
                String requestedUrl = request.getRequestURI()
                        + (query != null && !query.isBlank() ? "?" + query : "");
                request.getSession(true).setAttribute("postLoginRedirect", requestedUrl);
            }
            response.sendRedirect(request.getContextPath() + "/StarlightViewCinemaPRJ301?openLogin=1");
            return null;
        }
        return user;
    }

    private void handleShowtimes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int movieId = parseIntSafe(request.getParameter("movieId"), -1);
        Movie movie = movieId > 0 ? movieDAO.getMovieById(movieId) : null;
        if (movie == null) {
            response.sendRedirect(request.getContextPath() + "/movies?status=NOW_SHOWING");
            return;
        }

        List<Showtime> allShowtimes = showtimeDAO.getUpcomingShowtimesByMovieId(movieId);
        Map<Date, List<Showtime>> groupedByDate = new LinkedHashMap<>();
        for (Showtime st : allShowtimes) {
            groupedByDate.computeIfAbsent(st.getShowDate(), k -> new ArrayList<>()).add(st);
        }

        request.setAttribute("movie", movie);
        request.setAttribute("showtimesByDate", groupedByDate);
        request.getRequestDispatcher("/WEB-INF/views/booking/showtimes.jsp").forward(request, response);
    }

    private void handleSeatSelection(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        int showtimeId = parseIntSafe(request.getParameter("showtimeId"), -1);
        Showtime showtime = showtimeId > 0 ? showtimeDAO.getShowtimeById(showtimeId) : null;
        if (showtime == null) {
            int movieId = showtimeId > 0 ? showtimeDAO.getMovieIdByShowtimeId(showtimeId) : -1;
            String target = movieId > 0
                    ? ("/booking/showtimes?movieId=" + movieId + "&notice=maintenance")
                    : "/movies?status=NOW_SHOWING&notice=maintenance";
            response.sendRedirect(request.getContextPath() + target);
            return;
        }

        seatLockDAO.unlockUserSeats(showtimeId, user.getUserId());
        forwardBackToSeats(request, response, showtime, seatDAO.getSeatsForShowtime(showtimeId, user.getUserId()));
    }

    private void handleComboSelection(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        int showtimeId = parseIntSafe(request.getParameter("showtimeId"), -1);
        Showtime showtime = showtimeId > 0 ? showtimeDAO.getShowtimeById(showtimeId) : null;
        if (showtime == null) {
            int movieId = showtimeId > 0 ? showtimeDAO.getMovieIdByShowtimeId(showtimeId) : -1;
            String target = movieId > 0
                    ? ("/booking/showtimes?movieId=" + movieId + "&notice=maintenance")
                    : "/movies?status=NOW_SHOWING&notice=maintenance";
            response.sendRedirect(request.getContextPath() + target);
            return;
        }

        List<Integer> seatIds = parseSeatIds(request.getParameter("seatIds"));
        List<Seat> allRoomSeats = seatDAO.getSeatsForShowtime(showtimeId, user.getUserId());
        String validationError = validateSeatSelection(seatIds, allRoomSeats);
        if (validationError != null) {
            request.setAttribute("seatError", validationError);
            forwardBackToSeats(request, response, showtime, allRoomSeats);
            return;
        }

        long holdExpiresAt = ensureHoldExpiresAt(request, showtimeId);
        int remainingSeconds = (int) Math.max(0L, (holdExpiresAt - System.currentTimeMillis()) / 1000L);
        if (remainingSeconds <= 1) {
            seatLockDAO.unlockUserSeats(showtimeId, user.getUserId());
            response.sendRedirect(request.getContextPath() + "/booking/showtimes?movieId=" + showtime.getMovieId());
            return;
        }

        try {
            long lockExp = seatLockDAO.lockSeats(showtimeId, user.getUserId(), seatIds, remainingSeconds);
            if (lockExp <= 0) {
                request.setAttribute("seatError", "Một hoặc nhiều ghế bạn chọn vừa được người khác giữ hoặc đặt.");
                seatLockDAO.unlockUserSeats(showtimeId, user.getUserId());
                forwardBackToSeats(request, response, showtime, seatDAO.getSeatsForShowtime(showtimeId, user.getUserId()));
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        String audienceType = request.getParameter("audienceType");
        PricingService.PricingBreakdown pricing = pricingService.evaluate(showtime, audienceType);

        Map<Integer, Seat> seatMap = allRoomSeats.stream().collect(Collectors.toMap(Seat::getSeatId, s -> s));
        List<Seat> selectedSeats = new ArrayList<>();
        BigDecimal ticketTotal = BigDecimal.ZERO;
        for (Integer id : seatIds) {
            Seat s = seatMap.get(id);
            selectedSeats.add(s);
            ticketTotal = ticketTotal.add(pricing.computeSeatPrice(showtime.getBasePrice(), s.getPriceModifier()));
        }

        String seatLabels = selectedSeats.stream().map(Seat::getLabel).collect(Collectors.joining(", "));
        String seatIdsJoined = seatIds.stream().map(String::valueOf).collect(Collectors.joining(","));

        request.setAttribute("showtime", showtime);
        request.setAttribute("holdExpiresAtMs", ensureHoldExpiresAt(request, showtimeId));
        request.setAttribute("audienceType", pricing.getAudienceType());
        request.setAttribute("pricingBreakdown", pricing);
        request.setAttribute("seatLabels", seatLabels);
        request.setAttribute("seatIdsJoined", seatIdsJoined);
        request.setAttribute("ticketCount", selectedSeats.size());
        request.setAttribute("ticketTotal", ticketTotal);
        request.setAttribute("combos", comboDAO.getActiveCombos());
        request.getRequestDispatcher("/WEB-INF/views/booking/combo-selection.jsp").forward(request, response);
    }

    private void handleCheckout(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        int showtimeId = parseIntSafe(request.getParameter("showtimeId"), -1);
        Showtime showtime = showtimeId > 0 ? showtimeDAO.getShowtimeById(showtimeId) : null;
        if (showtime == null) {
            int movieId = showtimeId > 0 ? showtimeDAO.getMovieIdByShowtimeId(showtimeId) : -1;
            String target = movieId > 0
                    ? ("/booking/showtimes?movieId=" + movieId + "&notice=maintenance")
                    : "/movies?status=NOW_SHOWING&notice=maintenance";
            response.sendRedirect(request.getContextPath() + target);
            return;
        }

        List<Integer> seatIds = parseSeatIds(request.getParameter("seatIds"));
        List<Seat> allRoomSeats = seatDAO.getSeatsForShowtime(showtimeId, user.getUserId());
        String validationError = validateSeatSelection(seatIds, allRoomSeats);
        if (validationError != null) {
            request.setAttribute("seatError", validationError);
            forwardBackToSeats(request, response, showtime, allRoomSeats);
            return;
        }

        String audienceType = request.getParameter("audienceType");
        PricingService.PricingBreakdown pricing = pricingService.evaluate(showtime, audienceType);

        Map<Integer, Integer> comboQtyMap = ComboDAO.parseComboData(request.getParameter("comboData"), MAX_QTY_PER_COMBO);
        List<BookingComboItem> selectedCombos = comboDAO.buildComboItems(comboQtyMap, MAX_QTY_PER_COMBO);

        Map<Integer, Seat> seatMap = allRoomSeats.stream().collect(Collectors.toMap(Seat::getSeatId, s -> s));
        List<Seat> selectedSeats = new ArrayList<>();
        BigDecimal ticketTotal = BigDecimal.ZERO;
        for (Integer id : seatIds) {
            Seat s = seatMap.get(id);
            selectedSeats.add(s);
            ticketTotal = ticketTotal.add(pricing.computeSeatPrice(showtime.getBasePrice(), s.getPriceModifier()));
        }

        BigDecimal comboTotal = BigDecimal.ZERO;
        for (BookingComboItem item : selectedCombos) {
            comboTotal = comboTotal.add(item.getSubtotal());
        }
        BigDecimal grandTotal = ticketTotal.add(comboTotal);

        String seatLabels = selectedSeats.stream().map(Seat::getLabel).collect(Collectors.joining(", "));
        String seatIdsJoined = seatIds.stream().map(String::valueOf).collect(Collectors.joining(","));
        String comboDataNormalized = serializeComboData(selectedCombos);

        request.setAttribute("showtime", showtime);
        request.setAttribute("holdExpiresAtMs", ensureHoldExpiresAt(request, showtimeId));
        request.setAttribute("audienceType", pricing.getAudienceType());
        request.setAttribute("pricingBreakdown", pricing);
        request.setAttribute("selectedSeats", selectedSeats);
        request.setAttribute("selectedCombos", selectedCombos);
        request.setAttribute("seatLabels", seatLabels);
        request.setAttribute("seatIdsJoined", seatIdsJoined);
        request.setAttribute("comboData", comboDataNormalized);
        request.setAttribute("ticketCount", selectedSeats.size());
        request.setAttribute("ticketTotal", ticketTotal);
        request.setAttribute("comboTotal", comboTotal);
        request.setAttribute("totalAmount", grandTotal);
        request.getRequestDispatcher("/WEB-INF/views/booking/checkout.jsp").forward(request, response);
    }

    private void handleCreateQrPayment(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        int showtimeId = parseIntSafe(request.getParameter("showtimeId"), -1);
        Showtime showtime = showtimeId > 0 ? showtimeDAO.getShowtimeById(showtimeId) : null;
        if (showtime == null) {
            int movieId = showtimeId > 0 ? showtimeDAO.getMovieIdByShowtimeId(showtimeId) : -1;
            String target = movieId > 0
                    ? ("/booking/showtimes?movieId=" + movieId + "&notice=maintenance")
                    : "/movies?status=NOW_SHOWING&notice=maintenance";
            response.sendRedirect(request.getContextPath() + target);
            return;
        }

        String paymentMethod = request.getParameter("paymentMethod");
        String agreeTerms = request.getParameter("agreeTerms");
        String audienceType = request.getParameter("audienceType");
        List<Integer> seatIds = parseSeatIds(request.getParameter("seatIds"));
        Map<Integer, Integer> comboQtyMap = ComboDAO.parseComboData(request.getParameter("comboData"), MAX_QTY_PER_COMBO);
        List<Seat> allRoomSeats = seatDAO.getSeatsForShowtime(showtimeId, user.getUserId());

        if (paymentMethod == null || !ALLOWED_METHODS.contains(paymentMethod)) {
            request.setAttribute("checkoutError", "Vui lòng chọn phương thức thanh toán hợp lệ.");
            handleCheckout(request, response, user);
            return;
        }
        if (!"on".equalsIgnoreCase(agreeTerms) && !"true".equalsIgnoreCase(agreeTerms)) {
            request.setAttribute("checkoutError", "Vui lòng đồng ý Chính sách thanh toán và Điều khoản giao dịch.");
            handleCheckout(request, response, user);
            return;
        }

        String seatError = validateSeatSelection(seatIds, allRoomSeats);
        if (seatError != null) {
            request.setAttribute("seatError", seatError);
            forwardBackToSeats(request, response, showtime, allRoomSeats);
            return;
        }

        PricingService.PricingBreakdown pricing = pricingService.evaluate(showtime, audienceType);
        try {
            Booking booking = bookingDAO.createPendingBooking(user.getUserId(), showtimeId, seatIds, comboQtyMap, paymentMethod, pricing);
            if (booking == null) {
                request.setAttribute("seatError", "Một hoặc nhiều ghế bạn chọn vừa có người giữ hoặc đặt. Vui lòng chọn lại.");
                seatLockDAO.unlockUserSeats(showtimeId, user.getUserId());
        forwardBackToSeats(request, response, showtime, seatDAO.getSeatsForShowtime(showtimeId, user.getUserId()));
                return;
            }
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.removeAttribute("svcHoldExpiresAt_" + showtimeId);
            }
            request.setAttribute("booking", booking);
            request.getRequestDispatcher("/WEB-INF/views/booking/payment-qr.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("checkoutError", "Không thể khởi tạo giao dịch lúc này. Vui lòng thử lại.");
            handleCheckout(request, response, user);
        }
    }

    private void handleResumeQrPayment(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        Booking booking = bookingDAO.getBookingByCode(code, user.getUserId());
        if (booking == null || !"PENDING".equals(booking.getPaymentStatus())) {
            response.sendRedirect(request.getContextPath() + "/account?tab=tickets");
            return;
        }
        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/WEB-INF/views/booking/payment-qr.jsp").forward(request, response);
    }

    private void handleUpdateStatus(HttpServletRequest request, HttpServletResponse response, User user, String status)
            throws IOException {
        String bookingCode = request.getParameter("bookingCode");
        int movieId = "CANCELLED".equals(status)
                ? bookingDAO.getMovieIdByBookingCode(bookingCode, user.getUserId())
                : -1;
        boolean updated = bookingDAO.updateBookingStatus(bookingCode, user.getUserId(), status);
        if (updated && "CANCELLED".equals(status) && movieId > 0) {
            String role = user.getRole() != null ? user.getRole().trim() : "";
            boolean isStaffOrAdmin = "STAFF".equalsIgnoreCase(role) || "ADMIN".equalsIgnoreCase(role);
            if (!isStaffOrAdmin && !bookingDAO.hasUserPaidForMovie(user.getUserId(), movieId)) {
                reviewDAO.deleteReviewsByUserAndMovie(user.getUserId(), movieId);
            }
        }
        if ("tickets".equals(request.getParameter("redirect"))) {
            int page = parseIntSafe(request.getParameter("page"), 1);
            String pageQuery = page > 1 ? "&page=" + page : "";
            response.sendRedirect(request.getContextPath() + "/account?tab=tickets" + pageQuery);
            return;
        }
        response.sendRedirect(request.getContextPath() + "/booking/result?code=" + (bookingCode != null ? bookingCode : ""));
    }

    private void handleBookingResult(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        Booking booking = bookingDAO.getBookingByCode(code, user.getUserId());
        if (booking == null) {
            response.sendRedirect(request.getContextPath() + "/account?tab=transactions");
            return;
        }
        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/WEB-INF/views/booking/booking-result.jsp").forward(request, response);
    }

    private void handleTicketPdf(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        Booking booking = bookingDAO.getBookingByCode(code, user.getUserId());
        if (booking == null || !"PAID".equals(booking.getPaymentStatus())) {
            response.sendRedirect(request.getContextPath() + "/account?tab=tickets");
            return;
        }
        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/WEB-INF/views/booking/ticket-pdf.jsp").forward(request, response);
    }

    private void forwardBackToSeats(HttpServletRequest request, HttpServletResponse response,
            Showtime showtime, List<Seat> seats) throws ServletException, IOException {
        Map<String, List<Seat>> seatsByRow = new LinkedHashMap<>();
        int maxCols = 0;
        for (Seat s : seats) {
            seatsByRow.computeIfAbsent(s.getSeatRow(), k -> new ArrayList<>()).add(s);
            if (s.getSeatNumber() > maxCols) {
                maxCols = s.getSeatNumber();
            }
        }
        PricingService.PricingBreakdown basePricing = pricingService.evaluate(showtime, PricingService.AUDIENCE_STANDARD);
        request.setAttribute("showtime", showtime);
        request.setAttribute("holdExpiresAtMs", ensureHoldExpiresAt(request, showtime.getShowtimeId()));
        request.setAttribute("pricingBreakdown", basePricing);
        request.setAttribute("seatsByRow", seatsByRow);
        request.setAttribute("maxCols", maxCols);
        request.getRequestDispatcher("/WEB-INF/views/booking/seat-selection.jsp").forward(request, response);
    }

    private static void disableCache(HttpServletResponse response) {
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
    }

    private long ensureHoldExpiresAt(HttpServletRequest request, int showtimeId) {
        HttpSession session = request.getSession(true);
        String key = "svcHoldExpiresAt_" + showtimeId;
        Object raw = session.getAttribute(key);
        long now = System.currentTimeMillis();
        if (raw instanceof Long && (Long) raw > now) {
            return (Long) raw;
        }
        long expiresAt = now + 600_000L;
        session.setAttribute(key, expiresAt);
        return expiresAt;
    }

    private static String serializeComboData(List<BookingComboItem> items) {
        return items.stream()
                .map(i -> i.getCombo().getComboId() + ":" + i.getQuantity())
                .collect(Collectors.joining(","));
    }

    private String validateSeatSelection(List<Integer> seatIds, List<Seat> allRoomSeats) {
        if (seatIds.isEmpty()) {
            return "Vui lòng chọn ít nhất 1 ghế.";
        }
        if (seatIds.size() > MAX_SEATS_PER_BOOKING) {
            return "Mỗi giao dịch chỉ được đặt tối đa 10 ghế.";
        }

        Map<Integer, Seat> byId = allRoomSeats.stream().collect(Collectors.toMap(Seat::getSeatId, s -> s));
        Map<String, TreeSet<Integer>> selectedByRow = new LinkedHashMap<>();
        Map<String, List<Seat>> rowSeatsMap = new LinkedHashMap<>();

        for (Seat s : allRoomSeats) {
            rowSeatsMap.computeIfAbsent(s.getSeatRow(), k -> new ArrayList<>()).add(s);
        }

        for (Integer id : seatIds) {
            Seat s = byId.get(id);
            if (s == null) {
                return "Ghế không hợp lệ.";
            }
            if (s.isBooked()) {
                return "Ghế " + s.getLabel() + " đã được đặt. Vui lòng chọn ghế khác.";
            }
            selectedByRow.computeIfAbsent(s.getSeatRow(), k -> new TreeSet<>()).add(s.getSeatNumber());
        }

        for (Map.Entry<String, TreeSet<Integer>> entry : selectedByRow.entrySet()) {
            String row = entry.getKey();
            TreeSet<Integer> nums = entry.getValue();
            int minCol = nums.first();
            int maxCol = nums.last();
            for (int c = minCol; c <= maxCol; c++) {
                if (!nums.contains(c)) {
                    return "Vui lòng chọn ghế liền kề trên hàng " + row + ", không bỏ trống ghế ở giữa.";
                }
            }

            List<Seat> rowSeats = rowSeatsMap.get(row);
            int maxRowCol = rowSeats.get(rowSeats.size() - 1).getSeatNumber();
            Set<Integer> bookedCols = rowSeats.stream()
                    .filter(Seat::isBooked)
                    .map(Seat::getSeatNumber)
                    .collect(Collectors.toSet());

            if (minCol == 2 && !bookedCols.contains(1)) {
                return "Không được bỏ trống ghế lẻ " + row + "1 ngoài cùng.";
            }
            if (maxCol == maxRowCol - 1 && !bookedCols.contains(maxRowCol)) {
                return "Không được bỏ trống ghế lẻ " + row + maxRowCol + " ngoài cùng.";
            }
            if (minCol > 2 && bookedCols.contains(minCol - 2) && !bookedCols.contains(minCol - 1)) {
                return "Không được để trống 1 ghế lẻ giữa các ghế đã đặt trên hàng " + row + ".";
            }
            if (maxCol <= maxRowCol - 2 && bookedCols.contains(maxCol + 2) && !bookedCols.contains(maxCol + 1)) {
                return "Không được để trống 1 ghế lẻ giữa các ghế đã đặt trên hàng " + row + ".";
            }
        }
        return null;
    }

    private static List<Integer> parseSeatIds(String raw) {
        List<Integer> ids = new ArrayList<>();
        if (raw == null || raw.trim().isEmpty()) {
            return ids;
        }
        for (String part : raw.split(",")) {
            int val = parseIntSafe(part.trim(), -1);
            if (val > 0 && !ids.contains(val)) {
                ids.add(val);
            }
        }
        return ids;
    }

    private static int parseIntSafe(String raw, int fallback) {
        if (raw == null) {
            return fallback;
        }
        try {
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }
}
