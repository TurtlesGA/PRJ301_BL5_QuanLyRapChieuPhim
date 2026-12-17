package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Combo;
import com.svc.model.ComboOrder;
import java.math.BigDecimal;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class ComboOrderDAO {

    private static volatile boolean pickedUpEnsured = false;
    private static final SecureRandom RANDOM = new SecureRandom();
    private static final int MAX_QTY_PER_COMBO = 8;
    private static final Set<String> VALID_COUNTER_METHODS = Set.of(
            "COUNTER_CASH", "COUNTER_QR", "COUNTER_CARD"
    );
    private static final String ORDER_SELECT_SQL =
            "SELECT co.combo_order_id, co.user_id, co.order_code, co.total_amount, "
            + "co.payment_status, co.payment_method, co.created_at, "
            + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', coi.quantity), N', ') "
            + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
            + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
            + " WHERE coi.combo_order_id = co.combo_order_id) AS item_summary, "
            + "(SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', coi.quantity), N', ') "
            + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
            + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
            + " WHERE coi.combo_order_id = co.combo_order_id) AS item_summary_en "
            + "FROM ComboOrders co ";
    private final DBContext dbContext = new DBContext();
    private final BookingDAO bookingDAO = new BookingDAO();
    private final ComboDAO comboDAO = new ComboDAO();

    public ComboOrder createPendingOrder(int userId, Map<Integer, Integer> comboQtyMap, String paymentMethod)
            throws SQLException, ClassNotFoundException {
        if (comboQtyMap == null || comboQtyMap.isEmpty()) {
            return null;
        }
        bookingDAO.expireStalePendingBookings();
        Map<Integer, Combo> comboCatalog = comboDAO.getActiveComboMap();

        BigDecimal totalAmount = BigDecimal.ZERO;
        List<Integer> comboIds = new ArrayList<>();
        List<Integer> comboQtys = new ArrayList<>();
        List<BigDecimal> unitPrices = new ArrayList<>();
        List<BigDecimal> subtotals = new ArrayList<>();

        for (Map.Entry<Integer, Integer> entry : comboQtyMap.entrySet()) {
            Combo combo = comboCatalog.get(entry.getKey());
            int qty = entry.getValue() != null ? entry.getValue() : 0;
            if (combo == null || qty <= 0) {
                continue;
            }
            qty = Math.min(qty, MAX_QTY_PER_COMBO);
            BigDecimal sub = combo.getPrice().multiply(BigDecimal.valueOf(qty));
            totalAmount = totalAmount.add(sub);
            comboIds.add(combo.getComboId());
            comboQtys.add(qty);
            unitPrices.add(combo.getPrice());
            subtotals.add(sub);
        }

        if (comboIds.isEmpty()) {
            return null;
        }

        String orderCode = "FNB" + (100000 + RANDOM.nextInt(900000));
        String insertOrderSql = "INSERT INTO ComboOrders (user_id, order_code, total_amount, payment_status, payment_method) "
                + "VALUES (?, ?, ?, 'PENDING', ?)";
        String insertItemSql = "INSERT INTO ComboOrderItems (combo_order_id, combo_id, quantity, unit_price, subtotal) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int orderId = -1;
                try (PreparedStatement ps = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, userId);
                    ps.setString(2, orderCode);
                    ps.setBigDecimal(3, totalAmount);
                    ps.setString(4, paymentMethod);
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (keys.next()) {
                            orderId = keys.getInt(1);
                        }
                    }
                }
                if (orderId <= 0) {
                    throw new SQLException("Failed to create ComboOrder.");
                }
                try (PreparedStatement psItem = conn.prepareStatement(insertItemSql)) {
                    for (int i = 0; i < comboIds.size(); i++) {
                        psItem.setInt(1, orderId);
                        psItem.setInt(2, comboIds.get(i));
                        psItem.setInt(3, comboQtys.get(i));
                        psItem.setBigDecimal(4, unitPrices.get(i));
                        psItem.setBigDecimal(5, subtotals.get(i));
                        psItem.addBatch();
                    }
                    psItem.executeBatch();
                }
                conn.commit();
                return getOrderByCode(orderCode, userId);
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public ComboOrder getOrderByCode(String orderCode, int userId) {
        if (orderCode == null || orderCode.trim().isEmpty()) {
            return null;
        }
        bookingDAO.expireStalePendingBookings();
        String sql = ORDER_SELECT_SQL + "WHERE co.order_code = ? AND co.user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderCode.trim());
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapOrder(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<ComboOrder> getOrdersByUserId(int userId) {
        bookingDAO.expireStalePendingBookings();
        List<ComboOrder> list = new ArrayList<>();
        String sql = ORDER_SELECT_SQL + "WHERE co.user_id = ? ORDER BY co.created_at DESC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapOrder(rs));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private ComboOrder mapOrder(ResultSet rs) throws SQLException {
        ComboOrder co = new ComboOrder();
        co.setComboOrderId(rs.getInt("combo_order_id"));
        co.setUserId(rs.getInt("user_id"));
        co.setOrderCode(rs.getString("order_code"));
        co.setTotalAmount(rs.getBigDecimal("total_amount"));
        co.setPaymentStatus(rs.getString("payment_status"));
        co.setPaymentMethod(rs.getString("payment_method"));
        co.setCreatedAt(rs.getTimestamp("created_at"));
        co.setItemSummary(rs.getNString("item_summary"));
        co.setItemSummaryEn(rs.getNString("item_summary_en"));
        return co;
    }

    public boolean updateOrderStatus(String orderCode, int userId, String newStatus) {
        if (orderCode == null || (!"PAID".equals(newStatus) && !"CANCELLED".equals(newStatus))) {
            return false;
        }
        String sql = "UPDATE ComboOrders SET payment_status = ? "
                + "WHERE order_code = ? AND user_id = ? AND payment_status = 'PENDING'";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setString(2, orderCode.trim());
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public int expireStalePendingOrders() {
        String sql = "UPDATE ComboOrders SET payment_status = 'CANCELLED' "
                + "WHERE payment_status = 'PENDING' AND DATEDIFF(SECOND, created_at, GETDATE()) >= 600";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            return ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    public void ensurePickedUpColumn() {
        if (pickedUpEnsured) {
            return;
        }
        String sql = "IF COL_LENGTH('ComboOrders', 'picked_up') IS NULL "
                + "ALTER TABLE ComboOrders ADD picked_up BIT NOT NULL DEFAULT 0";
        try (Connection conn = dbContext.getConnection();
             Statement st = conn.createStatement()) {
            st.execute(sql);
            pickedUpEnsured = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public ComboOrder createCounterComboOrder(int staffUserId, Map<Integer, Integer> comboQtyMap, String paymentMethod)
            throws SQLException, ClassNotFoundException {
        ensurePickedUpColumn();
        if (comboQtyMap == null || comboQtyMap.isEmpty()) {
            return null;
        }
        Map<Integer, Combo> comboCatalog = comboDAO.getActiveComboMap();

        BigDecimal totalAmount = BigDecimal.ZERO;
        List<Integer> comboIds = new ArrayList<>();
        List<Integer> comboQtys = new ArrayList<>();
        List<BigDecimal> unitPrices = new ArrayList<>();
        List<BigDecimal> subtotals = new ArrayList<>();

        for (Map.Entry<Integer, Integer> entry : comboQtyMap.entrySet()) {
            Combo combo = comboCatalog.get(entry.getKey());
            int qty = entry.getValue() != null ? entry.getValue() : 0;
            if (combo == null || qty <= 0) {
                continue;
            }
            qty = Math.min(qty, MAX_QTY_PER_COMBO);
            BigDecimal sub = combo.getPrice().multiply(BigDecimal.valueOf(qty));
            totalAmount = totalAmount.add(sub);
            comboIds.add(combo.getComboId());
            comboQtys.add(qty);
            unitPrices.add(combo.getPrice());
            subtotals.add(sub);
        }

        if (comboIds.isEmpty()) {
            return null;
        }

        String resolvedMethod = (paymentMethod != null && VALID_COUNTER_METHODS.contains(paymentMethod.trim().toUpperCase()))
                ? paymentMethod.trim().toUpperCase()
                : "COUNTER_CASH";
        String orderCode = "FNB" + (100000 + RANDOM.nextInt(900000));
        String insertOrderSql = "INSERT INTO ComboOrders (user_id, order_code, total_amount, payment_status, payment_method, picked_up) "
                + "VALUES (?, ?, ?, 'PAID', ?, 1)";
        String insertItemSql = "INSERT INTO ComboOrderItems (combo_order_id, combo_id, quantity, unit_price, subtotal) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = dbContext.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int orderId = -1;
                try (PreparedStatement ps = conn.prepareStatement(insertOrderSql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, staffUserId);
                    ps.setString(2, orderCode);
                    ps.setBigDecimal(3, totalAmount);
                    ps.setString(4, resolvedMethod);
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (keys.next()) {
                            orderId = keys.getInt(1);
                        }
                    }
                }
                if (orderId <= 0) {
                    throw new SQLException("Failed to create counter ComboOrder.");
                }
                try (PreparedStatement psItem = conn.prepareStatement(insertItemSql)) {
                    for (int i = 0; i < comboIds.size(); i++) {
                        psItem.setInt(1, orderId);
                        psItem.setInt(2, comboIds.get(i));
                        psItem.setInt(3, comboQtys.get(i));
                        psItem.setBigDecimal(4, unitPrices.get(i));
                        psItem.setBigDecimal(5, subtotals.get(i));
                        psItem.addBatch();
                    }
                    psItem.executeBatch();
                }
                conn.commit();
                return getOrderByCode(orderCode, staffUserId);
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public Map<String, Object> getTodayCounterComboSales(int staffUserId) {
        ensurePickedUpColumn();
        Map<String, Object> result = new HashMap<>();
        List<Map<String, Object>> sales = new ArrayList<>();
        BigDecimal totalRevenue = BigDecimal.ZERO;
        BigDecimal cashTotal = BigDecimal.ZERO;
        BigDecimal qrTotal = BigDecimal.ZERO;
        BigDecimal cardTotal = BigDecimal.ZERO;

        String sql = "SELECT co.order_code, co.total_amount, co.payment_method, co.created_at, "
                + "(SELECT STRING_AGG(CONCAT(c.combo_name, N' x', coi.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + " WHERE coi.combo_order_id = co.combo_order_id) AS item_summary, "
                + "(SELECT STRING_AGG(CONCAT(COALESCE(c.combo_name_en, c.combo_name), N' x', coi.quantity), N', ') "
                + " WITHIN GROUP (ORDER BY coi.item_id ASC) "
                + " FROM ComboOrderItems coi JOIN Combos c ON coi.combo_id = c.combo_id "
                + " WHERE coi.combo_order_id = co.combo_order_id) AS item_summary_en "
                + "FROM ComboOrders co "
                + "WHERE CAST(co.created_at AS DATE) = CAST(GETDATE() AS DATE) "
                + "AND co.payment_status = 'PAID' AND co.payment_method LIKE 'COUNTER%' AND co.user_id = ? "
                + "ORDER BY co.created_at DESC";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staffUserId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BigDecimal amt = rs.getBigDecimal("total_amount");
                    if (amt == null) amt = BigDecimal.ZERO;
                    String pm = rs.getString("payment_method");
                    if ("COUNTER_QR".equalsIgnoreCase(pm)) {
                        qrTotal = qrTotal.add(amt);
                    } else if ("COUNTER_CARD".equalsIgnoreCase(pm)) {
                        cardTotal = cardTotal.add(amt);
                    } else {
                        cashTotal = cashTotal.add(amt);
                    }
                    totalRevenue = totalRevenue.add(amt);

                    Map<String, Object> row = new HashMap<>();
                    row.put("orderCode", rs.getString("order_code"));
                    row.put("comboSummary", rs.getNString("item_summary"));
                    row.put("comboSummaryEn", rs.getNString("item_summary_en"));
                    row.put("paymentMethod", pm);
                    row.put("totalAmount", amt);
                    row.put("createdAt", rs.getTimestamp("created_at"));
                    sales.add(row);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        result.put("sales", sales);
        result.put("count", sales.size());
        result.put("totalRevenue", totalRevenue);
        result.put("cashTotal", cashTotal);
        result.put("qrTotal", qrTotal);
        result.put("cardTotal", cardTotal);
        return result;
    }

    public boolean cancelCounterComboOrder(int staffUserId, String orderCode) {
        if (orderCode == null || orderCode.isBlank()) {
            return false;
        }
        String sql = "UPDATE ComboOrders SET payment_status = 'CANCELLED' "
                + "WHERE order_code = ? AND payment_method LIKE 'COUNTER%' "
                + "AND payment_status = 'PAID' AND user_id = ?";
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderCode.trim());
            ps.setInt(2, staffUserId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
