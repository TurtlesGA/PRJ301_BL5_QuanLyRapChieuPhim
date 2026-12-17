package com.svc.model;

import java.math.BigDecimal;

public class Seat {

    private int seatId;
    private int roomId;
    private String seatRow;
    private int seatNumber;
    private String seatType;
    private BigDecimal priceModifier;
    private boolean booked;
    private boolean lockedByOther;
    private boolean lockedByMe;
    private boolean active = true;

    public int getSeatId() {
        return seatId;
    }

    public void setSeatId(int seatId) {
        this.seatId = seatId;
    }

    public int getRoomId() {
        return roomId;
    }

    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }

    public String getSeatRow() {
        return seatRow != null ? seatRow.trim() : "";
    }

    public void setSeatRow(String seatRow) {
        this.seatRow = seatRow != null ? seatRow.trim() : "";
    }

    public int getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(int seatNumber) {
        this.seatNumber = seatNumber;
    }

    public String getSeatType() {
        return seatType;
    }

    public void setSeatType(String seatType) {
        this.seatType = seatType;
    }

    public BigDecimal getPriceModifier() {
        return priceModifier != null ? priceModifier : BigDecimal.ZERO;
    }

    public void setPriceModifier(BigDecimal priceModifier) {
        this.priceModifier = priceModifier;
    }

    public boolean isBooked() {
        return booked;
    }

    public void setBooked(boolean booked) {
        this.booked = booked;
    }

    public boolean isLockedByOther() {
        return lockedByOther;
    }

    public void setLockedByOther(boolean lockedByOther) {
        this.lockedByOther = lockedByOther;
    }

    public boolean isLockedByMe() {
        return lockedByMe;
    }

    public void setLockedByMe(boolean lockedByMe) {
        this.lockedByMe = lockedByMe;
    }

    public String getLabel() {
        return getSeatRow() + seatNumber;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }

    public boolean isHidden() {
        return "HIDDEN".equalsIgnoreCase(seatType);
    }
}
