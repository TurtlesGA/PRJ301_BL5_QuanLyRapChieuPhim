package com.svc.model;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

public class TransactionRecord {

    private String bookingCode;
    private String category;
    private String itemTitle;
    private String itemEnTitle;
    private String roomName;
    private String seatLabels;
    private Date showDate;
    private Time startTime;
    private BigDecimal totalAmount;
    private String paymentStatus;
    private String paymentMethod;
    private Timestamp bookingTime;

    public TransactionRecord() {
    }

    public String getBookingCode() {
        return bookingCode;
    }

    public void setBookingCode(String bookingCode) {
        this.bookingCode = bookingCode;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getItemTitle() {
        return itemTitle;
    }

    public void setItemTitle(String itemTitle) {
        this.itemTitle = itemTitle;
    }

    public String getItemEnTitle() {
        return itemEnTitle != null && !itemEnTitle.isEmpty() ? itemEnTitle : itemTitle;
    }

    public void setItemEnTitle(String itemEnTitle) {
        this.itemEnTitle = itemEnTitle;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public String getSeatLabels() {
        return seatLabels;
    }

    public void setSeatLabels(String seatLabels) {
        this.seatLabels = seatLabels;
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

    public String getFormattedStartTime() {
        if (startTime == null) {
            return "";
        }
        String raw = startTime.toString();
        return raw.length() >= 5 ? raw.substring(0, 5) : raw;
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

    public long getExpiresAtMs() {
        return bookingTime != null ? bookingTime.getTime() + 600_000L : 0L;
    }
}
