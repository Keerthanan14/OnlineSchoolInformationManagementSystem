package model;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

public class Contact {
    private int id;
    private String userId;
    private String userRole;
    private String message;
    private Timestamp createdAt;
    private boolean isRead;

    public Contact() {}

    public Contact(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.userId = rs.getString("user_id");
        this.userRole = rs.getString("user_role");
        this.message = rs.getString("message");
        this.createdAt = rs.getTimestamp("created_at");
        this.isRead = rs.getBoolean("is_read");
    }

    public void setId(int id) {
		this.id = id;
	}

	public void setUserId(String userId) {
		this.userId = userId;
	}

	public void setUserRole(String userRole) {
		this.userRole = userRole;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public void setRead(boolean isRead) {
		this.isRead = isRead;
	}

	// Getters and Setters
    public int getId() { return id; }
    public String getUserId() { return userId; }
    public String getUserRole() { return userRole; }
    public String getMessage() { return message; }
    public Timestamp getCreatedAt() { return createdAt; }
    public boolean isRead() { return isRead; }
}