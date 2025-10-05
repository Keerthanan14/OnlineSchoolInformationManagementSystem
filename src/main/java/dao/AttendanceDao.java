package dao;

import model.Attendance;
import utils.DBConnection;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class AttendanceDao {
	
	 public void markAttendance(Attendance attendance) throws SQLException, ClassNotFoundException {
	        String query = "INSERT INTO attendance (studentID, classID,subjectID,date, status) " +
	                       "VALUES (?, ?, ?, ?, ?) " +
	                       "ON DUPLICATE KEY UPDATE status = ?";
	        
	        try (Connection conn = DBConnection.getConnection();
	             PreparedStatement ps = conn.prepareStatement(query)) {
	            
	            ps.setString(1, attendance.getStudentID());
	            ps.setInt(2, attendance.getClassID());
	            ps.setInt(3, attendance.getSubjectID());
	            ps.setDate(4, Date.valueOf(attendance.getDate()));
	            ps.setString(5, attendance.getStatus());
	            ps.setString(6, attendance.getStatus());
	            
	            ps.executeUpdate();
	        }
	    }
	
	
	
    public List<Attendance> getClassAttendance(int classID) throws SQLException, ClassNotFoundException {
        List<Attendance> attendances = new ArrayList<>();
        String sql = "SELECT * FROM attendance WHERE classID = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, classID);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                attendances.add(new Attendance(
                    rs.getInt("attendanceID"),
                    rs.getString("studentID"),
                    rs.getInt("classID"),
                    rs.getInt("subjectID"),
                    rs.getDate("date").toLocalDate(),
                    rs.getString("status")
                ));
            }
        }
        return attendances;
    }
}