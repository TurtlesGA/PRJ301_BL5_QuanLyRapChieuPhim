package com.svc.dao;

import com.svc.context.DBContext;
import static com.svc.util.SqlOrderUtil.naturalOrderExpr;
import com.svc.model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class AdminUserDAO {

    private static final Map<String, String> SORT_COLUMNS = Map.of(
            "id", "user_id",
            "username", "username",
            "fullName", "full_name",
            "email", "email",
            "phone", "phone",
            "role", "role",
            "status", "status",
            "createdAt", "created_at"
    );

    private final DBContext dbContext = new DBContext();

    public int countAllUsers() {
        String sql = "SELECT COUNT(*) FROM Users";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    private String buildOrderBy(String sortKey, String sortDir) {
        String col = SORT_COLUMNS.getOrDefault(sortKey, "user_id");
        String dir = "desc".equalsIgnoreCase(sortDir) ? "DESC" : "ASC";
        String expr = "username".equals(col) ? naturalOrderExpr(col, dir) : (col + " " + dir);
        return "ORDER BY " + expr + ("user_id".equals(col) ? "" : ", user_id ASC");
    }

    public List<User> getUsersPaged(int offset, int limit, String sortKey, String sortDir) {
        String sql = "SELECT user_id, username, password, full_name, email, phone, role, status, created_at "
                + "FROM Users " + buildOrderBy(sortKey, sortDir) + " OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        List<User> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Math.max(0, offset));
            ps.setInt(2, Math.max(1, limit));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapUser(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<User> getAllUsersSorted(String sortKey, String sortDir) {
        String sql = "SELECT user_id, username, password, full_name, email, phone, role, status, created_at "
                + "FROM Users " + buildOrderBy(sortKey, sortDir);
        List<User> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapUser(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public User findById(int userId) {
        String sql = "SELECT user_id, username, password, full_name, email, phone, role, status, created_at "
                + "FROM Users WHERE user_id = ?";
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

    public int countDependencies(int userId) {
        String sql = "SELECT "
                + "(SELECT COUNT(*) FROM Bookings WHERE user_id = ?) "
                + "+ (SELECT COUNT(*) FROM ComboOrders WHERE user_id = ?)";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean createUser(User user) {
        String sql = "INSERT INTO Users (username, password, full_name, email, phone, role, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername().trim());
            ps.setString(2, user.getPassword());
            ps.setNString(3, user.getFullName().trim());
            ps.setString(4, user.getEmail().trim().toLowerCase());
            ps.setString(5, user.getPhone() != null && !user.getPhone().trim().isEmpty() ? user.getPhone().trim() : null);
            ps.setString(6, user.getRole());
            ps.setBoolean(7, user.isStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateUser(User user, boolean updatePassword) {
        String sql = updatePassword
                ? "UPDATE Users SET full_name = ?, email = ?, phone = ?, role = ?, status = ?, password = ? WHERE user_id = ?"
                : "UPDATE Users SET full_name = ?, email = ?, phone = ?, role = ?, status = ? WHERE user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setNString(1, user.getFullName().trim());
            ps.setString(2, user.getEmail().trim().toLowerCase());
            ps.setString(3, user.getPhone() != null && !user.getPhone().trim().isEmpty() ? user.getPhone().trim() : null);
            ps.setString(4, user.getRole());
            ps.setBoolean(5, user.isStatus());
            if (updatePassword) {
                ps.setString(6, user.getPassword());
                ps.setInt(7, user.getUserId());
            } else {
                ps.setInt(6, user.getUserId());
            }
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean setStatus(int userId, boolean status) {
        String sql = "UPDATE Users SET status = ? WHERE user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, status);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteUser(int userId) {
        String sql = "DELETE FROM Users WHERE user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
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
