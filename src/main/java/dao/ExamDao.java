package dao;

import model.Exam;
import model.ClassRoom;
import model.Subject;
import model.Semester;
import utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExamDao {

    // Add Exam
    public Exam addExam(Exam exam) throws SQLException, ClassNotFoundException {
        String sql = "INSERT INTO exam (classID, subjectID,date,teacherID) VALUES (?, ?, ?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, exam.getClassID());
            ps.setInt(2, exam.getSubjectID());
            ps.setDate(3, Date.valueOf(exam.getDate()));
            ps.setString(4, exam.getTeacherID());
            ps.executeUpdate();
        }
		return exam;
    }

    // Update Exam
    public boolean updateExam(Exam exam) throws SQLException, ClassNotFoundException {
        String sql = "UPDATE exam SET date=? WHERE examID=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(exam.getDate()));   // Set date first
            ps.setInt(2, exam.getExamID());                // Then examID
            ps.executeUpdate();
        }
		return true;
    }


    // Delete Exam
    public boolean deleteExam(int examID) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM exam WHERE examID=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, examID);
            ps.executeUpdate();
        }
		return true;
    }

    // List all Exams (with joined class + subject names)
    public List<Exam> getAllExams(String teacherID) throws SQLException, ClassNotFoundException {
        List<Exam> exams = new ArrayList<>();
        String sql = "SELECT e.examID, e.classID, e.subjectID, e.semester, e.date, e.isMarked,e.finished," +
	                 "c.grade, c.division, s.subjectName " +
	                 "FROM exam e " +
	                 "JOIN class c ON e.classID = c.classID " +
	                 "JOIN subject s ON e.subjectID = s.subjectID " +
	                 "WHERE e.teacherID = ? AND e.date >= CURDATE() AND e.finished = 0";

        try (Connection con = DBConnection.getConnection();
        	     PreparedStatement ps = con.prepareStatement(sql)) {
        	    ps.setString(1, teacherID);      	   
        	    try (ResultSet rs = ps.executeQuery()) { // Properly closing ResultSet
        	        while (rs.next()) {
        	    	
        	            Exam exam = new Exam();
        	            exam.setExamID(rs.getInt("examID"));
        	            exam.setClassID(rs.getInt("classID"));
        	            exam.setSubjectID(rs.getInt("subjectID"));
        	            exam.setSemester(rs.getInt("semester"));
        	            exam.setDate(rs.getDate("date").toLocalDate());            
        	            String className = rs.getInt("grade") + rs.getString("division");
        	            exam.setClassName(className);
        	            exam.setSubjectName(rs.getString("subjectName"));
        	            exam.setIsMarked(rs.getBoolean("isMarked"));
        	            exam.setFinished(rs.getBoolean("finished"));
        	            exams.add(exam);
        	        }
        	    }
        	}
        return exams;
    }
    
    public List<Exam> getMarkExams(String teacherID) throws SQLException, ClassNotFoundException {
        List<Exam> exams = new ArrayList<>();
        String sql = "SELECT e.examID, e.classID, e.isMarked, e.finished, c.grade, c.division " +
                "FROM exam e " +
                "JOIN class c ON e.classID = c.classID " +
                "WHERE e.teacherID = ? AND e.finished = 1 AND isMarked = 0";


        try (Connection con = DBConnection.getConnection();
        	     PreparedStatement ps = con.prepareStatement(sql)) {
        	    ps.setString(1, teacherID);      	   
        	    try (ResultSet rs = ps.executeQuery()) { // Properly closing ResultSet
        	        while (rs.next()) {
        	    	
        	            Exam exam = new Exam();
        	            exam.setExamID(rs.getInt("examID"));
        	            exam.setClassID(rs.getInt("classID"));         
        	            String className = rs.getInt("grade") + rs.getString("division");
        	            exam.setClassName(className);
        	            exam.setIsMarked(rs.getBoolean("isMarked"));
        	            exam.setFinished(rs.getBoolean("finished"));
        	            exams.add(exam);
        	        }
        	    }
        	}
        return exams;
    }

    // Get all Classes
    public List<ClassRoom> getAllClasses(String teacherID) throws SQLException, ClassNotFoundException {
        List<ClassRoom> classes = new ArrayList<>();
        String sql = "SELECT DISTINCT c.classID, c.grade, c.division " +
                     "FROM class c " +
                     "JOIN subject_teacher st ON c.classID = st.classID " +
                     "WHERE st.teacherID = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, teacherID);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ClassRoom cls = new ClassRoom();
                    cls.setClassID(rs.getInt("classID"));
                    cls.setGrade(rs.getInt("grade"));
                    cls.setDivision(rs.getString("division"));
                    classes.add(cls);
                }
            }
        }
        return classes;
    }


    // Get all Subjects
    public List<Subject> getAllSubjects(String teacherID) throws SQLException, ClassNotFoundException {
           List<Subject> subjects = new ArrayList<>();
        String sql = "SELECT DISTINCT s.subjectID, s.subjectName " +
                     "FROM subject s " +
                     "JOIN subject_teacher st ON s.subjectID = st.subjectID " +
                     "WHERE st.teacherID = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, teacherID);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Subject sub = new Subject();
                    sub.setSubjectID(rs.getInt("subjectID"));
                    sub.setSubjectName(rs.getString("subjectName"));
                    subjects.add(sub);
                }
            }
        }
        return subjects;
    }
}
