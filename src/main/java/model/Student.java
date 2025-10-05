package model;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.Year;

public class Student extends User {
    private String studentID;
    private String firstName;
    private String lastName;
    private LocalDate dob;
    private String nic;
    private LocalDate enrollment;
    private String phone;
    private String email;
    private String gender;
    private String address;
    private int classID;
    private boolean monitor;

    public Student(String userID,String ID, String username, String password,
                  String role, String img, Timestamp createdAt,
                  String studentID, String firstName, String lastName,
                  LocalDate dob, String nic, LocalDate enrollment,
                  String phone, String email, String gender,
                  String address, int classID, boolean monitor) {
        super(userID,ID, username, password, role, img, createdAt);
        this.studentID = studentID;
        this.firstName = firstName;
        this.lastName = lastName;
        this.dob = dob;
        this.nic = nic;
        this.enrollment = enrollment;
        this.phone = phone;
        this.email = email;
        this.gender = gender;
        this.address = address;
        this.classID = classID;
        this.monitor = monitor;
    }


	public String getFullName() {
        return firstName + " " + lastName;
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

	public LocalDate getDob() {
		return dob;
	}

	public void setDob(LocalDate dob) {
		this.dob = dob;
	}

	public String getNic() {
		return nic;
	}

	public void setNic(String nic) {
		this.nic = nic;
	}

	public LocalDate getEnrollment() {
		return enrollment;
	}

	public void setEnrollment(LocalDate enrollment) {
		this.enrollment = enrollment;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public int getClassID() {
		return classID;
	}

	public void setClassID(int classID) {
		this.classID = classID;
	}

	public boolean isMonitor() {
		return monitor;
	}

	public void setMonitor(boolean monitor) {
		this.monitor = monitor;
	}
    
  
}
