package dao;


import model.ClassInfo;
import model.SubjectTeacher;
import model.SubjectTeacherInfo;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SubjectTeacherDao {
	
	private Connection connection;

    public SubjectTeacherDao(Connection connection) {
        this.connection = connection;
    }
    public SubjectTeacherDao() {}
   
    
    
    
    
    
    // redrive classes 
    public List<ClassInfo> getClasses(String teacherID) throws SQLException, ClassNotFoundException {
        List<ClassInfo> Classes = new ArrayList<>();
        String query = "CALL getTeacherSubjectClasses(?)";
        
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
        	ps.setString(1, teacherID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                	ClassInfo ClassInfo = new ClassInfo();
                	ClassInfo.setSubjectCode(rs.getString("subjectCode"));
                	ClassInfo.setClassID(rs.getInt("classID"));
                	ClassInfo.setSubjectID(rs.getInt("subjectID"));
                	ClassInfo.setGrade(rs.getString("grade"));
                	ClassInfo.setSubjectName(rs.getString("subjectName"));
                	ClassInfo.setDivision(rs.getString("division"));
                	Classes.add(ClassInfo);
                }
            }
        }
        return Classes;
    }
    
    
    
 // Get all teachers assigned to a class
    public List<SubjectTeacherInfo> getTeachersByClass(int classID) throws SQLException, ClassNotFoundException {
        List<SubjectTeacherInfo> teachers = new ArrayList<>();
        String query = "SELECT st.teacherID, s.firstName, s.lastName, su.subjectCode, su.subjectName " + 
                       "FROM subject_Teacher st " +
                       "JOIN subject su ON st.subjectID = su.subjectID " +
                       "JOIN staff s ON s.staffID = st.teacherID " +
                       "WHERE st.classID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, classID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    SubjectTeacherInfo subjectTeacher = new SubjectTeacherInfo();
                    subjectTeacher.setTeacherID(rs.getString("teacherID"));
                    subjectTeacher.setTeacherName(rs.getString("firstName"), rs.getString("lastName"));
                    subjectTeacher.setSubjectCode(rs.getString("subjectCode"));
                    subjectTeacher.setSubjectName(rs.getString("subjectName"));
                    teachers.add(subjectTeacher);
                }
            }
        }
        return teachers;
    }


    public boolean assignTeacherToSubject(SubjectTeacher assignment) {
        String sql = "INSERT INTO subject_Teacher (subjectID, teacherID, classID) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, assignment.getSubjectID());
            pstmt.setString(2, assignment.getTeacherID());
            if (assignment.getClassID() != null) {
                pstmt.setInt(3, assignment.getClassID());
            } else {
                pstmt.setNull(3, Types.INTEGER);
            }
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error assigning teacher to subject", e);
            return false;
        }
    }

    public List<SubjectTeacher> getAssignmentsForTeacher(String teacherID) {
        List<SubjectTeacher> assignments = new ArrayList<>();
        String sql = "SELECT * FROM subject_Teacher WHERE teacherID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, teacherID);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    assignments.add(new SubjectTeacher(
                        rs.getInt("subjectID"),
                        rs.getString("teacherID"),
                        rs.getInt("classID")
                    ));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            handleException("Error fetching teacher assignments", e);
        }
        return assignments;
    }

    private void handleException(String message, Exception e) {
        System.err.println(message + ": " + e.getMessage());
        e.printStackTrace();
    }
}