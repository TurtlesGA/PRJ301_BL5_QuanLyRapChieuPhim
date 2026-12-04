package com.svc.dao;

import com.svc.context.DBContext;
import com.svc.model.Room;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    private final DBContext dbContext = new DBContext();

    public List<Room> getAllRooms() {
        String sql = "SELECT room_id, room_name, room_type, total_rows, total_cols, status "
                + "FROM Rooms WHERE status = 1 ORDER BY room_id ASC";
        List<Room> rooms = new ArrayList<>();
        try (Connection conn = dbContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setRoomName(rs.getNString("room_name"));
                room.setRoomType(rs.getString("room_type"));
                room.setTotalRows(rs.getInt("total_rows"));
                room.setTotalCols(rs.getInt("total_cols"));
                room.setStatus(rs.getBoolean("status"));
                rooms.add(room);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return rooms;
    }
}
