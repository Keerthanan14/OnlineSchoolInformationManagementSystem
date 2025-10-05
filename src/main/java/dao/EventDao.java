package dao;

import model.Event;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDao {
    
    public boolean createEvent(Event event) {
        String sql = "INSERT INTO event (title, startDate, endDate, description, location, type) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setString(1, event.getTitle());
            pstmt.setDate(2, Date.valueOf(event.getStartDate()));
            pstmt.setDate(3, Date.valueOf(event.getEndDate()));
            pstmt.setString(4, event.getDescription());
            pstmt.setString(5, event.getLocation());
            pstmt.setString(6, event.getType().name());
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        event.setEventID(rs.getInt(1));
                    }
                }
                return true;
            }
            return false;
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error creating event", e);
            return false;
        }
    }

    public List<Event> getUpcomingEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT * FROM event WHERE startDate >= CURDATE() ORDER BY startDate";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                events.add(mapResultSetToEvent(rs));
            }
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error fetching upcoming events", e);
        }
        return events;
    }

    private Event mapResultSetToEvent(ResultSet rs) throws SQLException {
        return new Event(
            rs.getInt("eventID"),
            rs.getString("title"),
            rs.getDate("startDate").toLocalDate(),
            rs.getDate("endDate").toLocalDate(),
            rs.getString("description"),
            rs.getString("location"),
            rs.getTimestamp("createdAt"),
            rs.getTimestamp("updatedAt"),
            Event.EventType.valueOf(rs.getString("type"))
        );
    }

    private void handleException(String message, Exception e) {
        System.err.println(message + ": " + e.getMessage());
        e.printStackTrace();
    }
}