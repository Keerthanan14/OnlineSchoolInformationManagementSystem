package dao;

import model.Subject;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;


public class SubjectDao {
	
	
	// Get all subjects taught by a teacher in a class
    public List<Subject> getSubjectsByTeacherInClass(String teacherID, int classID) throws SQLException, ClassNotFoundException {
        List<Subject> subjects = new ArrayList<>();
        String query = "SELECT s.subjectCode, s.subjectName FROM subject s " +
                       "JOIN subject_Teacher st ON s.subjectID = st.subjectID " +
                       "WHERE st.teacherID = ? AND st.classID = ?";
        
        try (Connection conn = DBConnection.getConnection();
        		PreparedStatement ps = conn.prepareStatement(query)) {
        	ps.setString(1, teacherID);
        	ps.setInt(2, classID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Subject subject = new Subject();
                    subject.setSubjectCode(rs.getString("subjectCode"));
                    subject.setSubjectName(rs.getString("subjectName"));
                    subjects.add(subject);
                }
            }
        }
        return subjects;
    }
    
    public boolean addSubject(Subject subject) {
        String sql = "INSERT INTO subject (subjectCode, subjectName) VALUES (?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, subject.getSubjectCode());
            pstmt.setString(2, subject.getSubjectName());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error adding subject", e);
            return false;
        }
    }

    public Subject getSubjectByCode(String subjectCode) {
        String sql = "SELECT * FROM subject WHERE subjectCode = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, subjectCode);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return new Subject(
                        rs.getInt("subjectID"),
                        rs.getString("subjectCode"),
                        rs.getString("subjectName")
                    );
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error fetching subject", e);
        }
        return null;
    }

    private void handleException(String message, Exception e) {
        System.err.println(message + ": " + e.getMessage());
        e.printStackTrace();
    }
}