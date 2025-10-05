package dao;

import model.ClassInfo;
import model.Student;
import model.StudentCountInfo;
import model.StudentInfo;
import model.StudentReport;
import model.StudentView;
import utils.DBConnection;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.Year;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;
import java.util.Optional;

import com.mysql.cj.jdbc.CallableStatement;

public class StudentDao extends UserDao<Student> {

	public StudentDao() throws SQLException, ClassNotFoundException {
		
	}
    

	// Get all students in a class
    public List<StudentInfo> getStudentsByClass(int classID) throws SQLException, ClassNotFoundException {
        List<StudentInfo> students = new ArrayList<>();
        String query = "SELECT s.studentID,s.firstName,s.lastName,s.gender,s.monitor,u.img  FROM student s , user u  WHERE classID = ? and s.studentID=u.ID";
        
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {
        	ps.setInt(1, classID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                	StudentInfo student = new StudentInfo();
                    student.setStudentID(rs.getString("studentID"));
                    student.setFirstName(rs.getString("firstName"));
                    student.setLastName(rs.getString("lastName"));
                    student.setGender(rs.getString("gender"));
                    student.setMonitor(rs.getBoolean("monitor"));
                    student.setImg(rs.getString("img"));
                    students.add(student);
                }
            }
        }
        return students;
    }
    
 // Get student count info (male, female, total) for a class
    public StudentCountInfo getStudentCountInfo(int classID) throws SQLException, ClassNotFoundException {
        int[] genderCounts = getGenderCount(classID);
        int maleCount = genderCounts[0];
        int femaleCount = genderCounts[1];
        int totalCount = maleCount + femaleCount;
        return new StudentCountInfo(maleCount, femaleCount, totalCount);
    }

    
 // Get all students in a class
    public List<StudentReport> getStudentsDetails(int classID, int subjectID) throws SQLException, ClassNotFoundException {
        List<StudentReport> students = new ArrayList<>();
        String query = "CALL getClassSubjectStudentReport(?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, classID);
            ps.setInt(2, subjectID);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    StudentReport student = new StudentReport();

                    student.setStudentID(rs.getString("studentID"));
                    student.setFirstName(rs.getString("firstName"));
                    student.setLastName(rs.getString("lastName"));
                    student.setPhone(rs.getString("phone"));
                    student.setDob(rs.getString("dob"));
                    student.setAddress(rs.getString("address"));
                    student.setImg(rs.getString("img"));

                    student.setSemester1Attendance(rs.getDouble("semester1_attendance"));
                    student.setSemester1Marks(rs.getDouble("semester1_marks"));
                    student.setSemester2Attendance(rs.getDouble("semester2_attendance"));
                    student.setSemester2Marks(rs.getDouble("semester2_marks"));
                    student.setSemester3Attendance(rs.getDouble("semester3_attendance"));
                    student.setSemester3Marks(rs.getDouble("semester3_marks"));
                    student.setSemester4Attendance(rs.getDouble("semester4_attendance"));
                    student.setSemester4Marks(rs.getDouble("semester4_marks"));
                    student.setSemester5Attendance(rs.getDouble("semester5_attendance"));
                    student.setSemester5Marks(rs.getDouble("semester5_marks"));
                    student.setSemester6Attendance(rs.getDouble("semester6_attendance"));
                    student.setSemester6Marks(rs.getDouble("semester6_marks"));

                    student.setSubject1(rs.getString("subject1"));
                    student.setSubject2(rs.getString("subject2"));
                    student.setSubject3(rs.getString("subject3"));
                    student.setSubject4(rs.getString("subject4"));

                    students.add(student);
                }
            }
        }

        return students;
    }

    
 // Get count of boys and girls in the class
    public int[] getGenderCount(int classID) throws SQLException {
        int[] genderCount = new int[2]; // [0] = boys count, [1] = girls count
        String query = "SELECT gender FROM student WHERE classID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setInt(1, classID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    if ("Male".equalsIgnoreCase(rs.getString("gender"))) {
                        genderCount[0]++;
                    } else if ("Female".equalsIgnoreCase(rs.getString("gender"))) {
                        genderCount[1]++;
                    }
                }
            }
        }
        return genderCount;
    }
    
 // Get the count of monitors in the class
    public int getMonitorCount(int classID) throws SQLException {
        String query = "SELECT COUNT(*) FROM student WHERE classID = ? AND monitor = true";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setInt(1, classID);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
	
    @Override
    public boolean create(Student student) throws SQLException {
        String query = "INSERT INTO student (firstName, lastName, dob, nic, enrollment, phone, gender, address, classID, monitor) " +
                      "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, student.getFirstName());
            ps.setString(2, student.getLastName());
            ps.setDate(3, Date.valueOf(student.getDob()));
            ps.setString(4, student.getNic());
            ps.setDate(5, Date.valueOf(student.getEnrollment()));
            ps.setString(6, student.getPhone());
            ps.setString(7, student.getGender());
            ps.setString(8, student.getAddress());
            ps.setInt(9, student.getClassID());
            ps.setBoolean(10, student.isMonitor());
            
            return ps.executeUpdate() > 0;
        }
    }
   
    
    //use for sidebar
    public String getStudentNameById(String ID) throws SQLException {
        String sql = "SELECT firstName ,lastName FROM student WHERE studentID = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, ID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("firstName") + " " + rs.getString("lastName");
            } else {
                return null;
            }

        }
    }
    

 // Original method that updates all fields
    @Override
    public boolean update(Student student) throws SQLException {
        String query = "UPDATE student SET firstName = ?, lastName = ?, dob = ?, nic = ?, enrollment = ?, phone = ?, email = ?, gender = ?, address = ?, classID = ?, monitor = ? WHERE studentID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, student.getFirstName());
            ps.setString(2, student.getLastName());
            ps.setDate(3, Date.valueOf(student.getDob()));
            ps.setString(4, student.getNic());
            ps.setDate(5, Date.valueOf(student.getEnrollment()));
            ps.setString(6, student.getPhone());
            ps.setString(7, student.getEmail());
            ps.setString(8, student.getGender());
            ps.setString(9, student.getAddress());
            ps.setInt(10, student.getClassID());
            ps.setBoolean(11, student.isMonitor());
            ps.setString(12, student.getStudentID());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateMonitor(String studentID,String gender) throws SQLException {
        String query = "CALL updateMonitor(?,?);";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, studentID);
            ps.setString(2, gender);
            int rowsAffected = ps.executeUpdate();
            
            if (rowsAffected == 0) {
                throw new SQLException("No student found with ID: " + studentID);
                
            }
            return rowsAffected > 0;
        } catch (SQLException e) {
            connection.rollback();
            throw e;
        }
    }

    
    public boolean updateClass(String studentID, boolean monitor) throws SQLException {
        String query = "UPDATE student SET monitor = ? WHERE studentID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setBoolean(1, monitor);
            ps.setString(2, studentID);
            return ps.executeUpdate() > 0;
        }
    }
    
    /**
     * Retrieves all details for a student including personal info and academic records
     * @param studentID The student ID
     * @return StudentView object with all details or null if not found
     * @throws ClassNotFoundException 
     */
    public StudentView getStudentAllDetails(String studentID) throws ClassNotFoundException {
        StudentView student = null;
        Connection connection = null;
        CallableStatement cstmt = null;
        
        try {
            connection = DBConnection.getConnection(); // Assuming you have a DBConnection utility class
            
            // Call the stored procedure
            String sql = "{CALL getStudentAllSubjectsReport(?)}";
            cstmt = (CallableStatement) connection.prepareCall(sql);
            cstmt.setString(1, studentID);
            
            ResultSet rs = cstmt.executeQuery();
            
            if (rs.next()) {
                student = new StudentView();
                
                // Set personal details
                student.setStudentID(rs.getString("studentID"));
                student.setFirstName(rs.getString("firstName"));
                student.setLastName(rs.getString("lastName"));
                student.setPhone(rs.getString("phone"));
                student.setDob(rs.getString("dob"));
                student.setNic(rs.getString("nic"));
                student.setEnrollment(rs.getString("enrollment"));
                student.setEmail(rs.getString("email"));
                student.setAddress(rs.getString("address"));
                student.setImg(rs.getString("img"));
                student.setUsername(rs.getString("username"));
                student.setPassword(rs.getString("password"));
                
                // Set Subject 1 details
                student.setSubject1(rs.getString("subject1"));
                student.setS1_sem1_attendance(rs.getInt("s1_sem1_attendance"));
                student.setS1_sem1_marks(rs.getInt("s1_sem1_marks"));
                student.setS1_sem2_attendance(rs.getInt("s1_sem2_attendance"));
                student.setS1_sem2_marks(rs.getInt("s1_sem2_marks"));
                student.setS1_sem3_attendance(rs.getInt("s1_sem3_attendance"));
                student.setS1_sem3_marks(rs.getInt("s1_sem3_marks"));
                
                // Set Subject 2 details
                student.setSubject2(rs.getString("subject2"));
                student.setS2_sem1_attendance(rs.getInt("s2_sem1_attendance"));
                student.setS2_sem1_marks(rs.getInt("s2_sem1_marks"));
                student.setS2_sem2_attendance(rs.getInt("s2_sem2_attendance"));
                student.setS2_sem2_marks(rs.getInt("s2_sem2_marks"));
                student.setS2_sem3_attendance(rs.getInt("s2_sem3_attendance"));
                student.setS2_sem3_marks(rs.getInt("s2_sem3_marks"));
                
                // Set Subject 3 details
                student.setSubject3(rs.getString("subject3"));
                student.setS3_sem1_attendance(rs.getInt("s3_sem1_attendance"));
                student.setS3_sem1_marks(rs.getInt("s3_sem1_marks"));
                student.setS3_sem2_attendance(rs.getInt("s3_sem2_attendance"));
                student.setS3_sem2_marks(rs.getInt("s3_sem2_marks"));
                student.setS3_sem3_attendance(rs.getInt("s3_sem3_attendance"));
                student.setS3_sem3_marks(rs.getInt("s3_sem3_marks"));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (cstmt != null) cstmt.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return student;
    }
    
    /**
     * Updates student credentials (username and password)
     * @param studentID The student ID
     * @param username The new username
     * @param password The new password (will be hashed)
     * @return true if update successful, false otherwise
     * @throws ClassNotFoundException 
     */
    public boolean updateStudentCredentials(String studentID, String username, String password) throws ClassNotFoundException {
        Connection connection = null;
        PreparedStatement pstmt = null;
        boolean result = false;
        
        try {
            connection = DBConnection.getConnection();
            
            // Hash the password before storing
            String hashedPassword = hashPassword(password);
            
            String sql = "UPDATE user SET username = ?, password = ? WHERE ID = ?";
            pstmt = connection.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, hashedPassword);
            pstmt.setString(3, studentID);
            
            int rowsAffected = pstmt.executeUpdate();
            result = (rowsAffected > 0);
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return result;
    }
    
    /**
     * Validates if the provided current password matches the stored password
     * @param studentID The student ID
     * @param currentPassword The current password to validate
     * @return true if password is valid, false otherwise
     * @throws ClassNotFoundException 
     */
    public boolean validatePassword(String studentID, String currentPassword) throws ClassNotFoundException {
        Connection connection = null;
        PreparedStatement pstmt = null;
        boolean isValid = false;
        
        try {
            connection = DBConnection.getConnection();
            
            String sql = "SELECT password FROM user WHERE ID = ?";
            pstmt = connection.prepareStatement(sql);
            pstmt.setString(1, studentID);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                String storedPassword = rs.getString("password");
               
                isValid = currentPassword.equals(storedPassword);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return isValid;
    }
    
    /**
     * Hashes a password using SHA-256
     * @param password The plain text password
     * @return The hashed password in Base64 format
     */
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedBytes = md.digest(password.getBytes());
            return Base64.getEncoder().encodeToString(hashedBytes);
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            // Fallback to plain text if hashing fails (not recommended for production)
            return password;
        }
    }

    @Override
    public boolean delete(String ID) throws SQLException {
        String query1 = "DELETE FROM student WHERE studentID = ?"; // Delete from student table
        String query2 = "DELETE FROM user WHERE ID = ?"; // Delete from user table
        
        // Start a transaction
        try {
            connection.setAutoCommit(false); // Disable auto-commit for transaction management
            
            // First, delete from the student table
            try (PreparedStatement ps1 = connection.prepareStatement(query1)) {
                ps1.setString(1, ID); // Set the student ID to delete
                int rowsAffected1 = ps1.executeUpdate();
                
                if (rowsAffected1 > 0) {
                    // If student was successfully deleted, proceed to delete the user
                    try (PreparedStatement ps2 = connection.prepareStatement(query2)) {
                        ps2.setString(1, ID); // Set the user ID to delete (can be the same as student ID)
                        int rowsAffected2 = ps2.executeUpdate();
                        
                        // If the user was successfully deleted, commit the transaction
                        if (rowsAffected2 > 0) {
                            connection.commit(); // Commit the transaction if both deletions were successful
                            return true; // Both deletions were successful
                        } else {
                            connection.rollback(); // Rollback if user deletion fails
                            return false;
                        }
                    }
                } else {
                    connection.rollback(); // Rollback if student deletion fails
                    return false;
                }
            } catch (SQLException e) {
                connection.rollback(); // Rollback in case of any errors
                throw e; // Rethrow the exception after rollback
            } finally {
                connection.setAutoCommit(true); // Reset auto-commit to true
            }
        } catch (SQLException e) {
            // Handle any other exceptions
            e.printStackTrace();
            return false;
        }
    }
    // Get all classes for the dropdown in addStudent.jsp
    public List<ClassInfo> getAllClasses() throws SQLException, ClassNotFoundException {
        List<ClassInfo> classes = new ArrayList<>();
        String query = "SELECT classID, grade, division FROM class";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ClassInfo cls = new ClassInfo(); // Assuming ClassInfo has setters
                cls.setClassID(rs.getInt("classID"));
                cls.setGrade(rs.getString("grade"));
                cls.setDivision(rs.getString("division"));
                classes.add(cls);
            }
        }
        return classes;
    }



}