
//Attendance.java
package model;

import java.time.LocalDate;

public class Attendance {
 private int attendanceID;
 private String studentID;
 private int classID;
 private int subjectID;
 private LocalDate date;
 private String status;
 
 
public Attendance(int attendanceID, String studentID, int classID,int subjectID, LocalDate date, String status) {
	super();
	this.attendanceID = attendanceID;
	this.studentID = studentID;
	this.classID = classID;
	this.subjectID = subjectID;
	this.date = date;
	this.status = status;
}


public int getAttendanceID() {
	return attendanceID;
}


public void setAttendanceID(int attendanceID) {
	this.attendanceID = attendanceID;
}


public String getStudentID() {
	return studentID;
}


public void setStudentID(String studentID) {
	this.studentID = studentID;
}


public int getClassID() {
	return classID;
}


public void setClassID(int classID) {
	this.classID = classID;
}


public int getSubjectID() {
	return subjectID;
}


public void setSubjectID(int subjectID) {
	this.subjectID = subjectID;
}



public LocalDate getDate() {
	return date;
}


public void setDate(LocalDate date) {
	this.date = date;
}


public String getStatus() {
	return status;
}


public void setStatus(String status) {
	this.status = status;
}

 // Constructors, Getters & Setters
}
