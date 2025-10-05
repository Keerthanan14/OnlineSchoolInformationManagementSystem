package dao;

import model.User;
import model.UserDetails;
import utils.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;



public  class UserDao<T extends User> implements GenericDao<T> {
    protected final Connection connection;

    public UserDao() throws SQLException, ClassNotFoundException {
        this.connection = DBConnection.getConnection();
    }
    
    public Optional<User> authenticate(String username, String password) throws SQLException {
    
        
        String sql = "SELECT * FROM user WHERE username = ? AND password = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                User user = new User(
                    rs.getString("userID"),
                    rs.getString("ID"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("role"),
                    rs.getString("img"),
                    rs.getTimestamp("createdAt")
                );
                return Optional.of(user);
            }
            return Optional.empty();
        }
    }

    @Override
    
    public boolean create(T entity) throws SQLException, ClassNotFoundException {
        String query = "INSERT INTO user (userID, ID, username, password, role, img, createdAt) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, entity.getUserID());
            ps.setString(2, entity.getID());
            ps.setString(3, entity.getUsername());
            ps.setString(4, entity.getPassword());
            ps.setString(5, entity.getRole());
            ps.setString(6, entity.getImg());
            ps.setTimestamp(7, entity.getCreatedAt());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public Optional<T> getById(String id) throws SQLException {
        String query = "SELECT * FROM user WHERE userID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // Map the ResultSet to a User object (you will need to implement this)
                    T user = mapResultSetToUser(rs);
                    return Optional.of(user);
                } else {
                    return Optional.empty();
                }
            }
        }
    }

	 @Override
	    public List<T> getAll() throws SQLException {
	        String query = "SELECT * FROM user";
	        List<T> users = new ArrayList<>();
	        try (PreparedStatement ps = connection.prepareStatement(query);
	             ResultSet rs = ps.executeQuery()) {
	            while (rs.next()) {
	                T user = mapResultSetToUser(rs);
	                users.add(user);
	            }
	        }
	        return users;
	    }

	 public List<T> getUsersByRole(String role) throws SQLException, ClassNotFoundException {
	        String query = "SELECT * FROM user WHERE LOWER(role) = LOWER(?)";
	        List<T> users = new ArrayList<>();
	        try (Connection conn = DBConnection.getConnection();
	             PreparedStatement ps = conn.prepareStatement(query)) {
	            ps.setString(1, role);
	            try (ResultSet rs = ps.executeQuery()) {
	                while (rs.next()) {
	                    T user = mapResultSetToUser(rs);
	                    users.add(user);
	                }
	            }
	        }
	        return users;
	    }

	    public List<T> searchUsersByRoleAndTerm(String role, String searchTerm) throws SQLException, ClassNotFoundException {
	        String query = "SELECT * FROM user WHERE LOWER(role) = LOWER(?) AND (ID LIKE ? OR username LIKE ?)";
	        List<T> users = new ArrayList<>();
	        try (Connection conn = DBConnection.getConnection();
	             PreparedStatement ps = conn.prepareStatement(query)) {
	            ps.setString(1, role);
	            ps.setString(2, "%" + searchTerm + "%");
	            ps.setString(3, "%" + searchTerm + "%");
	            System.out.println("UserDao - Executing search query for role: " + role + ", searchTerm: " + searchTerm);
	            try (ResultSet rs = ps.executeQuery()) {
	                while (rs.next()) {
	                    T user = mapResultSetToUser(rs);
	                    users.add(user);
	                }
	            }
	            System.out.println("UserDao - Search results: " + users.size() + " users found");
	        }
	        return users;
	    }

	    public int getUserCountByRole(String role) throws SQLException, ClassNotFoundException {
	        String query = "SELECT COUNT(*) FROM user WHERE LOWER(role) = LOWER(?)";
	        try (Connection conn = DBConnection.getConnection();
	             PreparedStatement ps = conn.prepareStatement(query)) {
	            ps.setString(1, role);
	            try (ResultSet rs = ps.executeQuery()) {
	                if (rs.next()) {
	                    return rs.getInt(1);
	                }
	            }
	        }
	        return 0;
	    }
	@Override
	public boolean update(T entity) throws SQLException {
		
		return false;
	}
	
	
	
    public boolean updates(T entity) throws SQLException, ClassNotFoundException {
        String query = "UPDATE user SET username = ?, password = ?, role = ?, img = ?, createdAt = ? WHERE userID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, entity.getUsername());
            ps.setString(2, entity.getPassword());
            ps.setString(3, entity.getRole());
            ps.setString(4, entity.getImg());
            ps.setTimestamp(5, entity.getCreatedAt());
            ps.setString(6, entity.getUserID());
            return ps.executeUpdate() > 0;
        }
    }

	@Override
    public boolean delete(String id) throws SQLException {
        String query = "DELETE FROM user WHERE userID = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
        	ps.setString(1, id);
            return ps.executeUpdate() > 0;
        }
    }
	private T mapResultSetToUser(ResultSet rs) throws SQLException {
        // You can customize this based on your User, Student, or Staff classes
        String userID = rs.getString("userID");
        String ID = rs.getString("ID");
        String username = rs.getString("username");
        String password = rs.getString("password");
        String role = rs.getString("role");
        String img = rs.getString("img");
        Timestamp createdAt = rs.getTimestamp("createdAt");

        // Return an instance of User or its subclass
        return (T) new User(userID,ID, username, password, role, img, createdAt);
    }
	

	public boolean updateImage(User user) throws SQLException {
	    String query = "UPDATE user SET img = ? WHERE userID = ?";

	    try (PreparedStatement ps = connection.prepareStatement(query)) {

	        // Set the image and userID for the WHERE clause
	    	ps.setString(1, user.getImg());
	    	ps.setString(2, user.getUserID());

	        return ps.executeUpdate() > 0;
	    }
	}

	public boolean updatePassword(User user) throws SQLException {
	    String query = "UPDATE user SET password = ? WHERE ID = ?";

	    try (PreparedStatement ps = connection.prepareStatement(query)) {

	        // Set the password and userID for the WHERE clause
	    	ps.setString(1, user.getPassword());
	    	ps.setString(2, user.getID());

	        return ps.executeUpdate() > 0;
	    }
	}
	
	public Optional<UserDetails> getUserDetails(String userId) throws SQLException, ClassNotFoundException {
        String query = "SELECT u.*, s.firstName AS studentFirstName, s.lastName AS studentLastName, s.phone AS studentPhone, s.address, " +
                      "st.firstName AS staffFirstName, st.lastName AS staffLastName, st.phone AS staffPhone " +
                      "FROM user u " +
                      "LEFT JOIN student s ON u.ID = s.studentID " +
                      "LEFT JOIN staff st ON u.ID = st.staffID " +
                      "WHERE u.userID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    UserDetails details = new UserDetails();
                    details.setUserID(rs.getString("userID"));
                    details.setId(rs.getString("ID"));
                    details.setUsername(rs.getString("username"));
                    details.setRole(rs.getString("role"));
                    details.setImg(rs.getString("img"));
                    details.setCreatedAt(rs.getTimestamp("createdAt"));
                    
                    if ("student".equalsIgnoreCase(rs.getString("role"))) {
                        String firstName = rs.getString("studentFirstName");
                        String lastName = rs.getString("studentLastName");
                        details.setName((firstName != null ? firstName : "") + " " + (lastName != null ? lastName : ""));
                        details.setPhone(rs.getString("studentPhone"));
                        details.setAddress(rs.getString("address"));
                    } else if ("teacher".equalsIgnoreCase(rs.getString("role")) || 
                              "admin".equalsIgnoreCase(rs.getString("role")) || 
                              "librarian".equalsIgnoreCase(rs.getString("role"))) {
                        String firstName = rs.getString("staffFirstName");
                        String lastName = rs.getString("staffLastName");
                        details.setName((firstName != null ? firstName : "") + " " + (lastName != null ? lastName : ""));
                        details.setPhone(rs.getString("staffPhone"));
                    }
                    return Optional.of(details);
                }
            }
        }
        return Optional.empty();
    }

}
