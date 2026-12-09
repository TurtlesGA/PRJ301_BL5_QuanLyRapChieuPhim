package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.BannedWord;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BannedWordDAO {

    private final DBContext dbContext = new DBContext();

    public List<BannedWord> getActiveBannedWords() {
        String sql = "SELECT word_id, pattern, match_type, category, severity, is_active "
                + "FROM BannedWords WHERE is_active = 1";
        List<BannedWord> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                BannedWord bw = new BannedWord();
                bw.setWordId(rs.getInt("word_id"));
                bw.setPattern(rs.getNString("pattern"));
                bw.setMatchType(rs.getString("match_type"));
                bw.setCategory(rs.getString("category"));
                bw.setSeverity(rs.getInt("severity"));
                bw.setActive(rs.getBoolean("is_active"));
                list.add(bw);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
