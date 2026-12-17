package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    private final DBContext dbContext = new DBContext();

    public User authenticate(String identifier, String password) {
        User user = authenticateWithStatus(identifier, password);
        return (user != null && user.isStatus()) ? user : null;
    }

    public User authenticateWithStatus(String identifier, String password) {
        if (identifier == null || password == null) {
            return null;
        }
        String sql = "SELECT user_id, username, password, full_name, email, phone, role, status, created_at "
                + "FROM Users WHERE (username = ? OR email = ?) AND password = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, identifier.trim());
            ps.setString(2, identifier.trim());
            ps.setString(3, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean existsByUsername(String username) {
        return existsByColumn("username", username, true);
    }

    public boolean existsByEmail(String email) {
        return existsByColumn("email", email, true);
    }

    public boolean existsByPhone(String phone) {
        return existsByColumn("phone", phone, false);
    }

    public boolean registerCustomer(User user) {
        String sql = "INSERT INTO Users (username, password, full_name, email, phone, role, status) "
                + "VALUES (?, ?, ?, ?, ?, 'CUSTOMER', 1)";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String phone = user.getPhone() != null ? user.getPhone().trim() : null;
            if (phone != null && phone.isEmpty()) {
                phone = null;
            }
            ps.setString(1, user.getUsername() != null ? user.getUsername().trim() : "");
            ps.setString(2, user.getPassword());
            ps.setNString(3, user.getFullName() != null ? user.getFullName().trim() : "");
            ps.setString(4, user.getEmail() != null ? user.getEmail().trim().toLowerCase() : "");
            ps.setString(5, phone);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public User getUserByEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return null;
        }
        String sql = "SELECT user_id, username, password, full_name, email, phone, role, status, created_at "
                + "FROM Users WHERE email = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean resetPasswordByEmail(String email, String newPassword) {
        String sql = "UPDATE Users SET password = ? WHERE email = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setString(2, email.trim());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public User getUserById(int userId) {
        String sql = "SELECT user_id, username, password, full_name, email, phone, role, status, created_at "
                + "FROM Users WHERE user_id = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean existsByEmailExcludingUser(String email, int excludeUserId) {
        if (email == null || email.trim().isEmpty()) {
            return false;
        }
        String sql = "SELECT 1 FROM Users WHERE LOWER(email) = LOWER(?) AND user_id <> ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email.trim());
            ps.setInt(2, excludeUserId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean existsByPhoneExcludingUser(String phone, int excludeUserId) {
        if (phone == null || phone.trim().isEmpty()) {
            return false;
        }
        String sql = "SELECT 1 FROM Users WHERE phone = ? AND user_id <> ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone.trim());
            ps.setInt(2, excludeUserId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updatePassword(int userId, String newPassword) {
        String sql = "UPDATE Users SET password = ? WHERE user_id = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateFullName(int userId, String fullName) {
        String sql = "UPDATE Users SET full_name = ? WHERE user_id = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, fullName.trim());
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateEmail(int userId, String email) {
        String sql = "UPDATE Users SET email = ? WHERE user_id = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email.trim().toLowerCase());
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updatePhone(int userId, String phone) {
        String sql = "UPDATE Users SET phone = ? WHERE user_id = ? AND status = 1";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone.trim());
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean existsByColumn(String column, String value, boolean caseInsensitive) {
        if (value == null || value.trim().isEmpty()) {
            return false;
        }
        String sql = caseInsensitive
                ? "SELECT 1 FROM Users WHERE LOWER(" + column + ") = LOWER(?)"
                : "SELECT 1 FROM Users WHERE " + column + " = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, value.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private User mapUser(ResultSet rs) throws SQLException {
        User u = new User();
        u.setUserId(rs.getInt("user_id"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setFullName(rs.getNString("full_name"));
        u.setEmail(rs.getString("email"));
        u.setPhone(rs.getString("phone"));
        u.setRole(rs.getString("role"));
        u.setStatus(rs.getBoolean("status"));
        u.setCreatedAt(rs.getTimestamp("created_at"));
        return u;
    }
}
