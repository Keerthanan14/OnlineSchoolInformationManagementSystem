package model;

import java.time.LocalDate;

public class ExamResult {
    private int examID;
    private String studentID;
    private String examType;
    private String subject;
    private double marks;
    private LocalDate date;
	public ExamResult(int examID, String studentID, String examType, String subject, double marks, LocalDate date) {
		super();
		this.examID = examID;
		this.studentID = studentID;
		this.examType = examType;
		this.subject = subject;
		this.marks = marks;
		this.date = date;
	}
	public int getExamID() {
		return examID;
	}
	public void setExamID(int examID) {
		this.examID = examID;
	}
	public String getStudentID() {
		return studentID;
	}
	public void setStudentID(String studentID) {
		this.studentID = studentID;
	}
	public String getExamType() {
		return examType;
	}
	public void setExamType(String examType) {
		this.examType = examType;
	}
	public String getSubject() {
		return subject;
	}
	public void setSubject(String subject) {
		this.subject = subject;
	}
	public double getMarks() {
		return marks;
	}
	public void setMarks(double marks) {
		this.marks = marks;
	}
	public LocalDate getDate() {
		return date;
	}
	public void setDate(LocalDate date) {
		this.date = date;
	}

    // Constructors, Getters & Setters
    
}