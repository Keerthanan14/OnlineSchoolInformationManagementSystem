package model;

import java.time.LocalDate;
import java.sql.Timestamp;

public class Event {
    private int eventID;
    private String title;
    private LocalDate startDate;
    private LocalDate endDate;
    private String description;
    private String location;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private EventType type;

    public enum EventType {
        PROGRAM, EVENT, MEETING, SESSION
    }

    // Constructors
    public Event() {}

    public Event(int eventID, String title, LocalDate startDate, LocalDate endDate, 
                String description, String location, Timestamp createdAt, 
                Timestamp updatedAt, EventType type) {
        this.eventID = eventID;
        this.title = title;
        this.startDate = startDate;
        this.endDate = endDate;
        this.description = description;
        this.location = location;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.type = type;
    }

	public int getEventID() {
		return eventID;
	}

	public void setEventID(int eventID) {
		this.eventID = eventID;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public LocalDate getStartDate() {
		return startDate;
	}

	public void setStartDate(LocalDate startDate) {
		this.startDate = startDate;
	}

	public LocalDate getEndDate() {
		return endDate;
	}

	public void setEndDate(LocalDate endDate) {
		this.endDate = endDate;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public Timestamp getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(Timestamp updatedAt) {
		this.updatedAt = updatedAt;
	}

	public EventType getType() {
		return type;
	}

	public void setType(EventType type) {
		this.type = type;
	}

    
}

