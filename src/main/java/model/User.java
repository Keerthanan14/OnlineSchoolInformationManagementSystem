package model;

import java.sql.Timestamp;

public  class User {
    private String userID;
    private String ID;
    private String username;
    private String password;
    private String role;
    private String img;
    private Timestamp createdAt;

    public User(String userID, String ID,String username, String password, 
               String role, String img, Timestamp createdAt) {
        this.userID = userID;
        this.ID = ID;
        this.username = username;
        this.password = password;
        this.role = role;
        this.img = img;
        this.createdAt = createdAt;
    }
    
		

	public String getUserID() {
		return userID;
	}

	public void setUserID(String userID) {
		this.userID = userID;
	}
	
	public String getID() {
		return ID;
	}

	public void setID(String ID) {
		this.ID = ID;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

    
}