package model;

import java.security.Timestamp;

public class ContactMessage {
    private int messageId;
    private String senderId;
    private String senderRole;
    private String message;
    private Timestamp createdAt;
    public void setMessageId(int messageId) {
		this.messageId = messageId;
	}
	public void setSenderId(String senderId) {
		this.senderId = senderId;
	}
	public void setSenderRole(String senderRole) {
		this.senderRole = senderRole;
	}
	public void setMessage(String message) {
		this.message = message;
	}
	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}
	public void setAdminSeen(boolean adminSeen) {
		this.adminSeen = adminSeen;
	}
	public void setResponse(String response) {
		this.response = response;
	}
	private boolean adminSeen;
    private String response;
	public ContactMessage(int messageId, String senderId, String senderRole, String message, Timestamp createdAt,
			boolean adminSeen, String response) {
		super();
		this.messageId = messageId;
		this.senderId = senderId;
		this.senderRole = senderRole;
		this.message = message;
		this.createdAt = createdAt;
		this.adminSeen = adminSeen;
		this.response = response;
	}

    // Constructors, Getters and Setters
}
