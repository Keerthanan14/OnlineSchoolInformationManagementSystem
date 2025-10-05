package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import model.SchoolClass;
import model.Staff;
import model.StaffDetails;
import utils.DBConnection;

public class StaffDao extends UserDao<Staff> {

   
    protected final Connection connection;
	public StaffDao() throws SQLException, ClassNotFoundException {
        this.connection = DBConnection.getConnection();
    }
	

	public List<SchoolClass> getClassesByTeacherID(String teacherID) {
	    List<SchoolClass> classes = new ArrayList<>();
	    String sql = "SELECT * FROM class WHERE classTeacherID = ?";

	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {

	        pstmt.setString(1, teacherID);
	        ResultSet rs = pstmt.executeQuery();

	        while (rs.next()) {
	            classes.add(new SchoolClass(
	                rs.getInt("classID"),
	                rs.getInt("grade"),
	                rs.getString("division")
	            ));
	        }
	    } catch (SQLException | ClassNotFoundException e) {
	        System.err.println("Error fetching classes by teacher ID: " + e.getMessage());
	    }
	    return classes;
	}

    @Override
    public boolean create(Staff staff) throws SQLException {
        String query = "INSERT INTO staff (firstName, lastName, dob, nic, joinDate, phone, gender, address, salary) "
                     + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, staff.getFirstName());
            ps.setString(2, staff.getLastName());
            ps.setDate(3, Date.valueOf(staff.getDob()));
            ps.setString(4, staff.getNic());
            ps.setDate(5, Date.valueOf(staff.getJoinDate()));
            ps.setString(6, staff.getPhone());
            ps.setString(7, staff.getGender());
            ps.setString(8, staff.getAddress());
            ps.setBigDecimal(9, staff.getSalary());
            
            return ps.executeUpdate() > 0;
        }
    }
    
    public boolean create(Staff staff, StringBuilder generatedStaffId) throws SQLException {
        String query = "INSERT INTO staff (firstName, lastName, dob, nic, joinDate, phone, gender, address, salary) "
                     + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, staff.getFirstName());
            ps.setString(2, staff.getLastName());
            ps.setDate(3, staff.getDob() != null ? Date.valueOf(staff.getDob()) : null);
            ps.setString(4, staff.getNic());
            ps.setDate(5, staff.getJoinDate() != null ? Date.valueOf(staff.getJoinDate()) : null);
            ps.setString(6, staff.getPhone());
            ps.setString(7, staff.getGender());
            ps.setString(8, staff.getAddress());
            ps.setBigDecimal(9, staff.getSalary());
            
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        generatedStaffId.setLength(0);
                        generatedStaffId.append(rs.getString(1));
                    }
                }
            }
            return rowsAffected > 0;
        }
    }
   //use sidebar 
    public String getStaffNameById(String ID) throws SQLException {
        String query = "SELECT firstName ,lastName FROM staff WHERE staffID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, ID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("firstName") + " " + rs.getString("lastName");
            } else {
                return null;
            }

        }
    }
    @Override
    public Optional<Staff> getById(String id) throws SQLException {
        String query = "CALL GetStaffDetails(?);";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return Optional.of(mapResultSetToStaff(rs));
                }
            }
        }
        return Optional.empty();
    }
    
 // profile view
    public Optional<StaffDetails> getStaffDetails(String id) throws SQLException {
        String query = "CALL GetStaffDetails(?);";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // Construct StaffDetails object
                    StaffDetails staff = new StaffDetails(
                        rs.getString("staffID"),
                        rs.getString("firstName"),
                        rs.getString("lastName"),
                        rs.getString("dob"),
                        rs.getString("nic"),
                        rs.getString("gender"),
                        rs.getString("address"),
                        rs.getString("phone"),
                        rs.getString("email"),
                        rs.getString("username"),
                        rs.getString("password"),
                        rs.getString("ID"),
                        rs.getString("joinDate"),
                        rs.getString("subjects") // Assuming subjects is fetched as a single string from GROUP_CONCAT
                    );

                    return Optional.of(staff); // Return the constructed object inside an Optional
                }
            }
        }
        return Optional.empty(); // Return empty if no record was found
    }

    @Override
    public List<Staff> getAll() throws SQLException {
        String query = "SELECT * FROM staff";
        List<Staff> staffList = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(query);
              ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                staffList.add(mapResultSetToStaff(rs));
            }
        }
        return staffList;
    }
    private Staff mapResultSetToStaff(ResultSet rs) throws SQLException {
        return new Staff(
            null, // userID is not present in your schema
            null,
            null, // username is not present in your schema
            null, // password is not present in your schema
            null, // role is not present in your schema
            null, // img is not present in your schema
            null, // createdAt is not present in your schema
            rs.getString("staffID"),
            rs.getString("firstName"),
            rs.getString("lastName"),
            rs.getDate("dob").toLocalDate(),
            rs.getString("nic"),
            rs.getDate("joinDate").toLocalDate(),
            rs.getString("phone"),
            rs.getString("email"),
            rs.getString("gender"),
            rs.getString("address"),
            rs.getBigDecimal("salary")
        );
    }
    @Override
    public boolean update(Staff staff) throws SQLException {
        String query = "UPDATE staff SET firstName = ?, lastName = ?, dob = ?, nic = ?, joinDate = ?, phone = ?, gender = ?, address = ?, salary = ? " +
                       "WHERE staffID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setString(1, staff.getFirstName());
        	ps.setString(2, staff.getLastName());
        	ps.setDate(3, Date.valueOf(staff.getDob()));
        	ps.setString(4, staff.getNic());
        	ps.setDate(5, Date.valueOf(staff.getJoinDate()));
        	ps.setString(6, staff.getPhone());
        	ps.setString(7, staff.getGender());
        	ps.setString(8, staff.getAddress());
            ps.setBigDecimal(9, staff.getSalary());
            ps.setString(10, staff.getStaffID());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean delete(String id) throws SQLException {
        String query = "DELETE FROM staff WHERE staffID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setString(1, id);
            return ps.executeUpdate() > 0;
        }
    }
    

    public boolean assignClassTeacher(int classId, String staffId) throws SQLException {
        String query = "UPDATE class SET classTeacherID = ? WHERE classID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, staffId);
            ps.setInt(2, classId);
            return ps.executeUpdate() > 0;
        }
    }

    public void close() throws SQLException {
        if (connection != null && !connection.isClosed()) {
            System.out.println("StaffDao - Closing connection");
            connection.close();
        }
    }

}