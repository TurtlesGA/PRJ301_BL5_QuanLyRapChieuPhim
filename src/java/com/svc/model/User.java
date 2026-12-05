package com.svc.model;

import java.sql.Timestamp;

public class User {

    private int userId;
    private String username;
    private String password;
    private String fullName;
    private String email;
    private String phone;
    private String role;
    private boolean status;
    private Timestamp createdAt;

    public User() {
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getMaskedEmail() {
        if (email == null || email.trim().isEmpty()) {
            return "";
        }
        String trimmed = email.trim();
        int atIdx = trimmed.indexOf('@');
        if (atIdx <= 0) {
            return trimmed;
        }
        String local = trimmed.substring(0, atIdx);
        String domain = trimmed.substring(atIdx);
        if (local.length() == 1) {
            return local + "*" + domain;
        }
        if (local.length() == 2) {
            return local.charAt(0) + "*" + local.charAt(1) + domain;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(local.charAt(0));
        for (int i = 1; i < local.length() - 1; i++) {
            sb.append('*');
        }
        sb.append(local.charAt(local.length() - 1));
        sb.append(domain);
        return sb.toString();
    }

    public String getMaskedPhone() {
        if (phone == null || phone.trim().isEmpty()) {
            return "";
        }
        String trimmed = phone.trim();
        if (trimmed.length() <= 2) {
            return trimmed;
        }
        StringBuilder sb = new StringBuilder(trimmed.substring(0, 2));
        for (int i = 2; i < trimmed.length(); i++) {
            sb.append('*');
        }
        return sb.toString();
    }
}
