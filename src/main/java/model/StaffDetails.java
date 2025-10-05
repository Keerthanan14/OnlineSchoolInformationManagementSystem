package model;

public class StaffDetails {
    private String staffID;
    private String firstName;
    private String lastName;
    private String dob;
    private String nic;
    private String gender;
    private String address;
    private String phone;
    private String email;
    private String username;
    private String password;
    private String ID;
    private String joinDate;
    private String subjects;

    // Constructor
    public StaffDetails(String staffID, String firstName, String lastName, String dob, String nic, 
                        String gender, String address, String phone, String email, String username, 
                        String password, String ID, String joinDate, String subjects) {
        this.staffID = staffID;
        this.firstName = firstName;
        this.lastName = lastName;
        this.dob = dob;
        this.nic = nic;
        this.gender = gender;
        this.address = address;
        this.phone = phone;
        this.email = email;
        this.username = username;
        this.password = password;
        this.ID = ID;
        this.joinDate = joinDate;
        this.subjects = subjects;
    }

    // Getters and Setters
    public String getStaffID() { return staffID; }
    public void setStaffID(String staffID) { this.staffID = staffID; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getDob() { return dob; }
    public void setDob(String dob) { this.dob = dob; }

    public String getNic() { return nic; }
    public void setNic(String nic) { this.nic = nic; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getID() { return ID; }
    public void setID(String ID) { this.ID = ID; }

    public String getJoinDate() { return joinDate; }
    public void setJoinDate(String joinDate) { this.joinDate = joinDate; }

    public String getSubjects() { return subjects; }
    public void setSubjects(String subjects) { this.subjects = subjects; }

    // toString method for debugging or display
    @Override
    public String toString() {
        return "StaffDetails{" +
                "staffID='" + staffID + '\'' +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", dob='" + dob + '\'' +
                ", nic='" + nic + '\'' +
                ", gender='" + gender + '\'' +
                ", address='" + address + '\'' +
                ", phone='" + phone + '\'' +
                ", email='" + email + '\'' +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", ID='" + ID + '\'' +
                ", joinDate='" + joinDate + '\'' +
                ", subjects='" + subjects + '\'' +
                '}';
    }
}
