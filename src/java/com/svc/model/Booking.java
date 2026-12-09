package com.svc.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.ZoneId;

public class Booking {

    private int bookingId;
    private int userId;
    private int showtimeId;
    private String bookingCode;
    private BigDecimal totalAmount;
    private String paymentStatus;
    private String paymentMethod;
    private Timestamp bookingTime;

    private String movieTitle;
    private String movieEnTitle;
    private String roomName;
    private String roomType;
    private Date showDate;
    private Time startTime;
    private String seatLabels;
    private int ticketCount;
    private BigDecimal ticketTotal;
    private BigDecimal comboTotal;
    private String comboSummary;
    private int comboCount;

    public int getBookingId() {
        return bookingId;
    }

    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getShowtimeId() {
        return showtimeId;
    }

    public void setShowtimeId(int showtimeId) {
        this.showtimeId = showtimeId;
    }

    public String getBookingCode() {
        return bookingCode;
    }

    public void setBookingCode(String bookingCode) {
        this.bookingCode = bookingCode;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public Timestamp getBookingTime() {
        return bookingTime;
    }

    public void setBookingTime(Timestamp bookingTime) {
        this.bookingTime = bookingTime;
    }

    public String getMovieTitle() {
        return movieTitle;
    }

    public void setMovieTitle(String movieTitle) {
        this.movieTitle = movieTitle;
    }

    public String getMovieEnTitle() {
        return movieEnTitle != null && !movieEnTitle.isEmpty() ? movieEnTitle : movieTitle;
    }

    public void setMovieEnTitle(String movieEnTitle) {
        this.movieEnTitle = movieEnTitle;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public Date getShowDate() {
        return showDate;
    }

    public void setShowDate(Date showDate) {
        this.showDate = showDate;
    }

    public Time getStartTime() {
        return startTime;
    }

    public void setStartTime(Time startTime) {
        this.startTime = startTime;
    }

    public String getSeatLabels() {
        return seatLabels;
    }

    public void setSeatLabels(String seatLabels) {
        this.seatLabels = seatLabels;
    }

    public int getTicketCount() {
        return ticketCount;
    }

    public void setTicketCount(int ticketCount) {
        this.ticketCount = ticketCount;
    }

    public BigDecimal getTicketTotal() {
        return ticketTotal != null ? ticketTotal : BigDecimal.ZERO;
    }

    public void setTicketTotal(BigDecimal ticketTotal) {
        this.ticketTotal = ticketTotal;
    }

    public BigDecimal getComboTotal() {
        return comboTotal != null ? comboTotal : BigDecimal.ZERO;
    }

    public void setComboTotal(BigDecimal comboTotal) {
        this.comboTotal = comboTotal;
    }

    public String getComboSummary() {
        return comboSummary;
    }

    public void setComboSummary(String comboSummary) {
        this.comboSummary = comboSummary;
    }

    public int getComboCount() {
        return comboCount;
    }

    public void setComboCount(int comboCount) {
        this.comboCount = comboCount;
    }

    public String getFormattedStartTime() {
        if (startTime == null) {
            return "";
        }
        String raw = startTime.toString();
        return raw.length() >= 5 ? raw.substring(0, 5) : raw;
    }

    public long getExpiresAtMs() {
        return bookingTime != null ? bookingTime.getTime() + 600_000L : 0L;
    }

    public boolean isCancellable() {
        if ("PENDING".equalsIgnoreCase(paymentStatus)) {
            return true;
        }
        if ("PAID".equalsIgnoreCase(paymentStatus) && showDate != null && startTime != null) {
            long startMs = LocalDateTime.of(showDate.toLocalDate(), startTime.toLocalTime())
                    .atZone(ZoneId.systemDefault())
                    .toInstant()
                    .toEpochMilli();
            return (startMs - System.currentTimeMillis()) >= 30L * 60L * 1000L;
        }
        return false;
    }

    public String[] getSeatList() {
        if (seatLabels == null || seatLabels.trim().isEmpty()) {
            return new String[0];
        }
        String[] parts = seatLabels.split(",");
        for (int i = 0; i < parts.length; i++) {
            parts[i] = parts[i].trim();
        }
        return parts;
    }
}
