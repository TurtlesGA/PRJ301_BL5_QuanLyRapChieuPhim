package com.svc.dao;

import com.svc.context.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ActorDAO {

    private final DBContext dbContext = new DBContext();

    public List<Map<String, Object>> getAllActors() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT actor_id, actor_name, avatar_url FROM Actors ORDER BY actor_name ASC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("actorId", rs.getInt("actor_id"));
                row.put("actorName", rs.getNString("actor_name"));
                row.put("avatarUrl", rs.getString("avatar_url"));
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<String, Object> findById(int actorId) {
        String sql = "SELECT actor_id, actor_name, avatar_url FROM Actors WHERE actor_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, actorId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("actorId", rs.getInt("actor_id"));
                    row.put("actorName", rs.getNString("actor_name"));
                    row.put("avatarUrl", rs.getString("avatar_url"));
                    return row;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public int insertActor(String actorName, String avatarUrl) {
        String dupSql = "SELECT 1 FROM Actors WHERE LOWER(LTRIM(RTRIM(actor_name))) = LOWER(?)";
        String insertSql = "INSERT INTO Actors (actor_name, avatar_url) VALUES (?, ?)";
        try (Connection conn = dbContext.getConnection()) {
            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setNString(1, actorName);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setNString(1, actorName);
                ps.setString(2, avatarUrl != null && !avatarUrl.isBlank() ? avatarUrl : null);
                if (ps.executeUpdate() > 0) {
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (keys.next()) return keys.getInt(1);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public int updateActor(int actorId, String actorName, String avatarUrl) {
        String oldSql = "SELECT actor_name FROM Actors WHERE actor_id = ?";
        String dupSql = "SELECT 1 FROM Actors WHERE LOWER(LTRIM(RTRIM(actor_name))) = LOWER(?) AND actor_id <> ?";
        String updSql = "UPDATE Actors SET actor_name = ?, avatar_url = ? WHERE actor_id = ?";
        String updCastSql = "UPDATE MovieCast SET actor_name = ?, avatar_url = ? WHERE actor_name = ?";
        try (Connection conn = dbContext.getConnection()) {
            String oldName = null;
            try (PreparedStatement psOld = conn.prepareStatement(oldSql)) {
                psOld.setInt(1, actorId);
                try (ResultSet rs = psOld.executeQuery()) {
                    if (rs.next()) oldName = rs.getNString("actor_name");
                }
            }
            if (oldName == null) return -1;

            try (PreparedStatement psDup = conn.prepareStatement(dupSql)) {
                psDup.setNString(1, actorName);
                psDup.setInt(2, actorId);
                try (ResultSet rs = psDup.executeQuery()) {
                    if (rs.next()) return -2;
                }
            }

            conn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = conn.prepareStatement(updSql)) {
                    ps.setNString(1, actorName);
                    ps.setString(2, avatarUrl != null && !avatarUrl.isBlank() ? avatarUrl : null);
                    ps.setInt(3, actorId);
                    ps.executeUpdate();
                }
                try (PreparedStatement psCast = conn.prepareStatement(updCastSql)) {
                    psCast.setNString(1, actorName);
                    psCast.setString(2, avatarUrl != null && !avatarUrl.isBlank() ? avatarUrl : null);
                    psCast.setNString(3, oldName);
                    psCast.executeUpdate();
                }
                conn.commit();
                return 1;
            } catch (Exception ex) {
                conn.rollback();
                throw ex;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    public boolean deleteActor(int actorId) {
        String sql = "DELETE FROM Actors WHERE actor_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, actorId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
