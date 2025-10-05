package dao;

import model.Participant;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ParticipantDao {
    
    public boolean createParticipantCriteria(int eventID, Participant criteria) {
        String sql = "INSERT INTO participant (eventID, participantType, teacherGroup, "
                   + "studentGroup, gender, stream, grade, division) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, eventID);
            pstmt.setString(2, criteria.getParticipantType().name());
            pstmt.setString(3, criteria.getTeacherGroup() != null ? criteria.getTeacherGroup().name() : null);
            pstmt.setString(4, criteria.getStudentGroup() != null ? criteria.getStudentGroup().name() : null);
            pstmt.setString(5, criteria.getGender() != null ? criteria.getGender().name() : null);
            pstmt.setString(6, criteria.getStream() != null ? criteria.getStream().name() : null);
            pstmt.setString(7, criteria.getGrade() != null ? criteria.getGrade().name() : null);
            pstmt.setString(8, criteria.getDivision() != null ? criteria.getDivision().name() : null);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error creating participant criteria", e);
            return false;
        }
    }

    public List<Participant> getCriteriaForEvent(int eventID) {
        List<Participant> criteriaList = new ArrayList<>();
        String sql = "SELECT * FROM participant WHERE eventID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, eventID);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    criteriaList.add(mapResultSetToParticipant(rs));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error fetching participant criteria", e);
        }
        return criteriaList;
    }

    private Participant mapResultSetToParticipant(ResultSet rs) throws SQLException {
        Participant criteria = new Participant();
        criteria.setParticipantID(rs.getInt("participantID"));
        criteria.setEventID(rs.getInt("eventID"));
        criteria.setParticipantType(Participant.ParticipantType.valueOf(rs.getString("participantType")));
        // Map other enums similarly
        return criteria;
    }

    private void handleException(String message, Exception e) {
        System.err.println(message + ": " + e.getMessage());
        e.printStackTrace();
    }
}