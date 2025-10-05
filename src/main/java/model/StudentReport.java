package model;

import java.util.Arrays;
import java.util.List;

public class StudentReport {
    private String studentID;
    private String firstName;
    private String lastName;
    private String phone;
    private String dob;
    private String address;
    private String img;

    private Double semester1Attendance;
    private Double semester1Marks;
    private Double semester2Attendance;
    private Double semester2Marks;
    private Double semester3Attendance;
    private Double semester3Marks;
    private Double semester4Attendance;
    private Double semester4Marks;
    private Double semester5Attendance;
    private Double semester5Marks;
    private Double semester6Attendance;
    private Double semester6Marks;

    private String subject1;
    private String subject2;
    private String subject3;
    private String subject4;
	public StudentReport(String studentID, String firstName, String lastName, String phone, String dob, String address,
			String img, Double semester1Attendance, Double semester1Marks, Double semester2Attendance,
			Double semester2Marks, Double semester3Attendance, Double semester3Marks, Double semester4Attendance,
			Double semester4Marks, Double semester5Attendance, Double semester5Marks, Double semester6Attendance,
			Double semester6Marks, String subject1, String subject2, String subject3, String subject4) {
		this.studentID = studentID;
		this.firstName = firstName;
		this.lastName = lastName;
		this.phone = phone;
		this.dob = dob;
		this.address = address;
		this.img = img;
		this.semester1Attendance = semester1Attendance;
		this.semester1Marks = semester1Marks;
		this.semester2Attendance = semester2Attendance;
		this.semester2Marks = semester2Marks;
		this.semester3Attendance = semester3Attendance;
		this.semester3Marks = semester3Marks;
		this.semester4Attendance = semester4Attendance;
		this.semester4Marks = semester4Marks;
		this.semester5Attendance = semester5Attendance;
		this.semester5Marks = semester5Marks;
		this.semester6Attendance = semester6Attendance;
		this.semester6Marks = semester6Marks;
		this.subject1 = subject1;
		this.subject2 = subject2;
		this.subject3 = subject3;
		this.subject4 = subject4;
	}
	public StudentReport() {
		
	}
	public String getStudentID() {
		return studentID;
	}
	public void setStudentID(String studentID) {
		this.studentID = studentID;
	}
	public String getFirstName() {
		return firstName;
	}
	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}
	public String getLastName() {
		return lastName;
	}
	public void setLastName(String lastName) {
		this.lastName = lastName;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getDob() {
		return dob;
	}
	public void setDob(String dob) {
		this.dob = dob;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getImg() {
		return img;
	}
	public void setImg(String img) {
		this.img = img;
	}
	public Double getSemester1Attendance() {
		return semester1Attendance;
	}
	public void setSemester1Attendance(Double semester1Attendance) {
		this.semester1Attendance = semester1Attendance;
	}
	public Double getSemester1Marks() {
		return semester1Marks;
	}
	public void setSemester1Marks(Double semester1Marks) {
		this.semester1Marks = semester1Marks;
	}
	public Double getSemester2Attendance() {
		return semester2Attendance;
	}
	public void setSemester2Attendance(Double semester2Attendance) {
		this.semester2Attendance = semester2Attendance;
	}
	public Double getSemester2Marks() {
		return semester2Marks;
	}
	public void setSemester2Marks(Double semester2Marks) {
		this.semester2Marks = semester2Marks;
	}
	public Double getSemester3Attendance() {
		return semester3Attendance;
	}
	public void setSemester3Attendance(Double semester3Attendance) {
		this.semester3Attendance = semester3Attendance;
	}
	public Double getSemester3Marks() {
		return semester3Marks;
	}
	public void setSemester3Marks(Double semester3Marks) {
		this.semester3Marks = semester3Marks;
	}
	public Double getSemester4Attendance() {
		return semester4Attendance;
	}
	public void setSemester4Attendance(Double semester4Attendance) {
		this.semester4Attendance = semester4Attendance;
	}
	public Double getSemester4Marks() {
		return semester4Marks;
	}
	public void setSemester4Marks(Double semester4Marks) {
		this.semester4Marks = semester4Marks;
	}
	public Double getSemester5Attendance() {
		return semester5Attendance;
	}
	public void setSemester5Attendance(Double semester5Attendance) {
		this.semester5Attendance = semester5Attendance;
	}
	public Double getSemester5Marks() {
		return semester5Marks;
	}
	public void setSemester5Marks(Double semester5Marks) {
		this.semester5Marks = semester5Marks;
	}
	public Double getSemester6Attendance() {
		return semester6Attendance;
	}
	public void setSemester6Attendance(Double semester6Attendance) {
		this.semester6Attendance = semester6Attendance;
	}
	public Double getSemester6Marks() {
		return semester6Marks;
	}
	public void setSemester6Marks(Double semester6Marks) {
		this.semester6Marks = semester6Marks;
	}
	public String getSubject1() {
		return subject1;
	}
	public void setSubject1(String subject1) {
		this.subject1 = subject1;
	}
	public String getSubject2() {
		return subject2;
	}
	public void setSubject2(String subject2) {
		this.subject2 = subject2;
	}
	public String getSubject3() {
		return subject3;
	}
	public void setSubject3(String subject3) {
		this.subject3 = subject3;
	}
	public String getSubject4() {
		return subject4;
	}
	public void setSubject4(String subject4) {
		this.subject4 = subject4;
	}
	public List<Double> getAttendanceList() {
	    return Arrays.asList(
	        getSemester1Attendance(),
	        getSemester2Attendance(),
	        getSemester3Attendance(),
	        getSemester4Attendance(),
	        getSemester5Attendance(),
	        getSemester6Attendance()
	    );
	}
	public List<Double> getMarksList() {
	    return Arrays.asList(
	    	getSemester1Marks(),
	        getSemester2Marks(),
	        getSemester3Marks(),
	        getSemester4Marks(),
	        getSemester5Marks(),
	        getSemester6Marks()
	    );
	}
	
	public List<String> getSubjectList() {
	    return Arrays.asList(
	    		getSubject1(),
	    		getSubject2(),
	    		getSubject3(),
	    		getSubject4()
	    );
	}

    
}

