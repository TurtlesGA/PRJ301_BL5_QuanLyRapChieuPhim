package com.svc.model;

import java.math.BigDecimal;

public class Combo {

    private int comboId;
    private String comboCode;
    private String comboName;
    private String comboNameEn;
    private String description;
    private String descriptionEn;
    private BigDecimal price;
    private String imageUrl;
    private String badgeText;
    private boolean status;

    public int getComboId() {
        return comboId;
    }

    public void setComboId(int comboId) {
        this.comboId = comboId;
    }

    public String getComboCode() {
        return comboCode;
    }

    public void setComboCode(String comboCode) {
        this.comboCode = comboCode;
    }

    public String getComboName() {
        return comboName;
    }

    public void setComboName(String comboName) {
        this.comboName = comboName;
    }

    public String getComboNameEn() {
        return comboNameEn != null && !comboNameEn.isEmpty() ? comboNameEn : comboName;
    }

    public void setComboNameEn(String comboNameEn) {
        this.comboNameEn = comboNameEn;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDescriptionEn() {
        return descriptionEn != null && !descriptionEn.isEmpty() ? descriptionEn : description;
    }

    public void setDescriptionEn(String descriptionEn) {
        this.descriptionEn = descriptionEn;
    }

    public BigDecimal getPrice() {
        return price != null ? price : BigDecimal.ZERO;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getBadgeText() {
        return badgeText;
    }

    public void setBadgeText(String badgeText) {
        this.badgeText = badgeText;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }
}
