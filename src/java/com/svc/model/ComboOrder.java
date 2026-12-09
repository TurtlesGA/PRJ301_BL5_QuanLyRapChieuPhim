package com.svc.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class ComboOrder {

    private int comboOrderId;
    private int userId;
    private String orderCode;
    private BigDecimal totalAmount;
    private String paymentStatus;
    private String paymentMethod;
    private Timestamp createdAt;
    private String itemSummary;
    private String itemSummaryEn;

    public int getComboOrderId() {
        return comboOrderId;
    }

    public void setComboOrderId(int comboOrderId) {
        this.comboOrderId = comboOrderId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getOrderCode() {
        return orderCode;
    }

    public void setOrderCode(String orderCode) {
        this.orderCode = orderCode;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount != null ? totalAmount : BigDecimal.ZERO;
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

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getItemSummary() {
        return itemSummary;
    }

    public void setItemSummary(String itemSummary) {
        this.itemSummary = itemSummary;
    }

    public String getItemSummaryEn() {
        return itemSummaryEn != null && !itemSummaryEn.isEmpty() ? itemSummaryEn : itemSummary;
    }

    public void setItemSummaryEn(String itemSummaryEn) {
        this.itemSummaryEn = itemSummaryEn;
    }

    public long getExpiresAtMs() {
        return createdAt != null ? createdAt.getTime() + 600_000L : 0L;
    }
}
