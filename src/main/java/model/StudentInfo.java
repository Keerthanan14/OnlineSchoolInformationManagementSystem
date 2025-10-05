package model;

public class StudentInfo {
    private String studentID;
    private String firstName;
    private String lastName;
    private String gender;
    private String img;
    private boolean monitor;
    

    public StudentInfo(String studentID, String firstName, String lastName, String gender, boolean monitor) {
        this.studentID = studentID;
        this.firstName = firstName;
        this.lastName = lastName;
        this.gender = gender;
        this.monitor = monitor;
    }
    public StudentInfo() {
      
    }

    // Getters and Setters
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

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public boolean isMonitor() {
        return monitor;
    }

    public void setMonitor(boolean monitor) {
        this.monitor = monitor;
    }
    public String getImg() {
        return img;
    }
	public void setImg(String img) {
		 this.img = img;
	}
}
