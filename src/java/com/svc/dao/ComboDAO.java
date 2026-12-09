package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.BookingComboItem;
import com.svc.model.Combo;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ComboDAO {

    private final DBContext dbContext = new DBContext();

    public List<Combo> getActiveCombos() {
        String sql = "SELECT combo_id, combo_code, combo_name, combo_name_en, description, description_en, "
                + "price, image_url, badge_text, status "
                + "FROM Combos WHERE status = 1 ORDER BY combo_id ASC";
        List<Combo> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapCombo(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Map<Integer, Combo> getActiveComboMap() {
        Map<Integer, Combo> map = new LinkedHashMap<>();
        for (Combo c : getActiveCombos()) {
            map.put(c.getComboId(), c);
        }
        return map;
    }

    public List<Combo> getCombosByIds(List<Integer> comboIds) {
        if (comboIds == null || comboIds.isEmpty()) {
            return Collections.emptyList();
        }
        String placeholders = String.join(",", Collections.nCopies(comboIds.size(), "?"));
        String sql = "SELECT combo_id, combo_code, combo_name, combo_name_en, description, description_en, "
                + "price, image_url, badge_text, status "
                + "FROM Combos WHERE status = 1 AND combo_id IN (" + placeholders + ") ORDER BY combo_id ASC";
        List<Combo> list = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int i = 0; i < comboIds.size(); i++) {
                ps.setInt(i + 1, comboIds.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapCombo(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public static Map<Integer, Integer> parseComboData(String raw, int maxQty) {
        Map<Integer, Integer> map = new LinkedHashMap<>();
        if (raw == null || raw.isBlank()) {
            return map;
        }
        for (String entry : raw.split(",")) {
            String[] parts = entry.trim().split(":");
            if (parts.length != 2) {
                continue;
            }
            try {
                int comboId = Integer.parseInt(parts[0].trim());
                int qty = Integer.parseInt(parts[1].trim());
                if (comboId > 0 && qty > 0) {
                    map.put(comboId, Math.min(qty, maxQty));
                }
            } catch (NumberFormatException ignored) {
            }
        }
        return map;
    }

    public List<BookingComboItem> buildComboItems(Map<Integer, Integer> comboQtyMap, int maxQty) {
        List<BookingComboItem> items = new ArrayList<>();
        if (comboQtyMap == null || comboQtyMap.isEmpty()) {
            return items;
        }
        List<Combo> combos = getCombosByIds(new ArrayList<>(comboQtyMap.keySet()));
        for (Combo c : combos) {
            int qty = comboQtyMap.getOrDefault(c.getComboId(), 0);
            if (qty >= 1 && qty <= maxQty) {
                BookingComboItem item = new BookingComboItem();
                item.setCombo(c);
                item.setQuantity(qty);
                item.setUnitPrice(c.getPrice());
                item.setSubtotal(c.getPrice().multiply(BigDecimal.valueOf(qty)));
                items.add(item);
            }
        }
        return items;
    }

    private Combo mapCombo(ResultSet rs) throws SQLException {
        Combo c = new Combo();
        c.setComboId(rs.getInt("combo_id"));
        c.setComboCode(rs.getString("combo_code"));
        c.setComboName(rs.getNString("combo_name"));
        c.setComboNameEn(rs.getNString("combo_name_en"));
        c.setDescription(rs.getNString("description"));
        c.setDescriptionEn(rs.getNString("description_en"));
        c.setPrice(rs.getBigDecimal("price"));
        c.setImageUrl(rs.getString("image_url"));
        c.setBadgeText(rs.getNString("badge_text"));
        c.setStatus(rs.getBoolean("status"));
        return c;
    }
}
