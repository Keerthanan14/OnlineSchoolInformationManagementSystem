package dao;

import model.SchoolClass;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SchoolClassDao {
    
    

    // Create a new class
    public boolean addClass(SchoolClass schoolClass) {
        String sql = "INSERT INTO class (grade, division) VALUES (?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, schoolClass.getGrade());
            pstmt.setString(2, String.valueOf(schoolClass.getDivision()));
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException | ClassNotFoundException e) {
            System.err.println("Error adding class: " + e.getMessage());
            return false;
        }
    }

    // Get class by ID
    public static SchoolClass getClassById(int classID) {
        String sql = "SELECT * FROM class WHERE classID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, classID);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return new SchoolClass(
                    rs.getInt("classID"),
                    rs.getInt("grade"),
                    rs.getString("division")
                );
            }
        } catch (SQLException | ClassNotFoundException e) {
            System.err.println("Error fetching class: " + e.getMessage());
        }
        return null;
    }

    // Get all classes
    public List<SchoolClass> getAllClasses() {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM class";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                classes.add(new SchoolClass(
                    rs.getInt("classID"),
                    rs.getInt("grade"),
                    rs.getString("division")
                ));
            }
        } catch (SQLException | ClassNotFoundException e) {
            System.err.println("Error fetching classes: " + e.getMessage());
        }
        return classes;
    }

    // Update class information
    public boolean updateClass(SchoolClass schoolClass) {
        String sql = "UPDATE class SET grade = ?, division = ? WHERE classID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, schoolClass.getGrade());
            pstmt.setString(2, String.valueOf(schoolClass.getDivision()));
            pstmt.setInt(3, schoolClass.getClassID());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException | ClassNotFoundException e) {
            System.err.println("Error updating class: " + e.getMessage());
            return false;
        }
    }

    // Delete a class
    public boolean deleteClass(int classID) {
        String sql = "DELETE FROM class WHERE classID = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, classID);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException | ClassNotFoundException e) {
            System.err.println("Error deleting class: " + e.getMessage());
            return false;
        }
    }

    // Get classes by grade level
    public List<SchoolClass> getClassesByGrade(int grade) {
        List<SchoolClass> classes = new ArrayList<>();
        String sql = "SELECT * FROM class WHERE grade = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, grade);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                classes.add(new SchoolClass(
                    rs.getInt("classID"),
                    rs.getInt("grade"),
                    rs.getString("division")
                ));
            }
        } catch (SQLException | ClassNotFoundException e) {
            System.err.println("Error fetching classes by grade: " + e.getMessage());
        }
        return classes;
    }



	
}