package model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;


public class Staff extends User {
    private String staffID;
    private String firstName;
    private String lastName;
    private LocalDate dob;
    private String nic;
    private LocalDate joinDate;
    private String phone;
    private String email;
    private String gender;
    private String address;
    private BigDecimal salary;

    public Staff(String userID,String ID, String username, String password, 
                String role, String img, Timestamp createdAt,
                String staffID, String firstName, String lastName, 
                LocalDate dob, String nic, LocalDate joinDate,
                String phone, String email, String gender,
                String address, BigDecimal salary) {
        
        super( userID,ID,username, password, role, img, createdAt);
        this.staffID = staffID;
        this.firstName = firstName;
        this.lastName = lastName;
        this.dob = dob;
        this.nic = nic;
        this.joinDate = joinDate;
        this.phone = phone;
        this.email = email;
        this.gender = gender;
        this.address = address;
        this.salary = salary;
    }

    // Staff-specific getters
    public String getFullName() {
        return firstName + " " + lastName;
    }

	public String getStaffID() {
		return staffID;
	}

	public void setStaffID(String staffID) {
		this.staffID = staffID;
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

	public LocalDate getJoinDate() {
		return joinDate;
	}

	public void setJoinDate(LocalDate joinDate) {
		this.joinDate = joinDate;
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

	public BigDecimal getSalary() {
		return salary;
	}

	public void setSalary(BigDecimal salary) {
		this.salary = salary;
	}
    
}
