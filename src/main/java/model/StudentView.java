package model;

public class StudentView {
	// Personal details
    private String studentID;
    private String firstName;
    private String lastName;
    private String phone;
    private String dob;
    private String nic;
    private String enrollment;
    private String email;
    private String address;
    private String img;
    private String username;
    private String password;
    
    // Academic details - Subject 1
    private String subject1;
    private int s1_sem1_attendance;
    private int s1_sem1_marks;
    private int s1_sem2_attendance;
    private int s1_sem2_marks;
    private int s1_sem3_attendance;
    private int s1_sem3_marks;
    
    // Academic details - Subject 2
    private String subject2;
    private int s2_sem1_attendance;
    private int s2_sem1_marks;
    private int s2_sem2_attendance;
    private int s2_sem2_marks;
    private int s2_sem3_attendance;
    private int s2_sem3_marks;
    
    // Academic details - Subject 3
    private String subject3;
    private int s3_sem1_attendance;
    private int s3_sem1_marks;
    private int s3_sem2_attendance;
    private int s3_sem2_marks;
    private int s3_sem3_attendance;
    private int s3_sem3_marks;
    
    // Default constructor
    public StudentView() {
    }
    
    // Constructor for personal details
    public StudentView(String studentID, String firstName, String lastName, String phone, String dob, String nic, 
                   String enrollment, String email, String address, String img, String username, String password) {
        this.studentID = studentID;
        this.firstName = firstName;
        this.lastName = lastName;
        this.phone = phone;
        this.dob = dob;
        this.nic = nic;
        this.enrollment = enrollment;
        this.email = email;
        this.address = address;
        this.img = img;
        this.username = username;
        this.password = password;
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

    public String getNic() {
        return nic;
    }

    public void setNic(String nic) {
        this.nic = nic;
    }

    public String getEnrollment() {
        return enrollment;
    }

    public void setEnrollment(String enrollment) {
        this.enrollment = enrollment;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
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

    public String getSubject1() {
        return subject1;
    }

    public void setSubject1(String subject1) {
        this.subject1 = subject1;
    }

    public int getS1_sem1_attendance() {
        return s1_sem1_attendance;
    }

    public void setS1_sem1_attendance(int s1_sem1_attendance) {
        this.s1_sem1_attendance = s1_sem1_attendance;
    }

    public int getS1_sem1_marks() {
        return s1_sem1_marks;
    }

    public void setS1_sem1_marks(int s1_sem1_marks) {
        this.s1_sem1_marks = s1_sem1_marks;
    }

    public int getS1_sem2_attendance() {
        return s1_sem2_attendance;
    }

    public void setS1_sem2_attendance(int s1_sem2_attendance) {
        this.s1_sem2_attendance = s1_sem2_attendance;
    }

    public int getS1_sem2_marks() {
        return s1_sem2_marks;
    }

    public void setS1_sem2_marks(int s1_sem2_marks) {
        this.s1_sem2_marks = s1_sem2_marks;
    }

    public int getS1_sem3_attendance() {
        return s1_sem3_attendance;
    }

    public void setS1_sem3_attendance(int s1_sem3_attendance) {
        this.s1_sem3_attendance = s1_sem3_attendance;
    }

    public int getS1_sem3_marks() {
        return s1_sem3_marks;
    }

    public void setS1_sem3_marks(int s1_sem3_marks) {
        this.s1_sem3_marks = s1_sem3_marks;
    }

    public String getSubject2() {
        return subject2;
    }

    public void setSubject2(String subject2) {
        this.subject2 = subject2;
    }

    public int getS2_sem1_attendance() {
        return s2_sem1_attendance;
    }

    public void setS2_sem1_attendance(int s2_sem1_attendance) {
        this.s2_sem1_attendance = s2_sem1_attendance;
    }

    public int getS2_sem1_marks() {
        return s2_sem1_marks;
    }

    public void setS2_sem1_marks(int s2_sem1_marks) {
        this.s2_sem1_marks = s2_sem1_marks;
    }

    public int getS2_sem2_attendance() {
        return s2_sem2_attendance;
    }

    public void setS2_sem2_attendance(int s2_sem2_attendance) {
        this.s2_sem2_attendance = s2_sem2_attendance;
    }

    public int getS2_sem2_marks() {
        return s2_sem2_marks;
    }

    public void setS2_sem2_marks(int s2_sem2_marks) {
        this.s2_sem2_marks = s2_sem2_marks;
    }

    public int getS2_sem3_attendance() {
        return s2_sem3_attendance;
    }

    public void setS2_sem3_attendance(int s2_sem3_attendance) {
        this.s2_sem3_attendance = s2_sem3_attendance;
    }

    public int getS2_sem3_marks() {
        return s2_sem3_marks;
    }

    public void setS2_sem3_marks(int s2_sem3_marks) {
        this.s2_sem3_marks = s2_sem3_marks;
    }

    public String getSubject3() {
        return subject3;
    }

    public void setSubject3(String subject3) {
        this.subject3 = subject3;
    }

    public int getS3_sem1_attendance() {
        return s3_sem1_attendance;
    }

    public void setS3_sem1_attendance(int s3_sem1_attendance) {
        this.s3_sem1_attendance = s3_sem1_attendance;
    }

    public int getS3_sem1_marks() {
        return s3_sem1_marks;
    }

    public void setS3_sem1_marks(int s3_sem1_marks) {
        this.s3_sem1_marks = s3_sem1_marks;
    }

    public int getS3_sem2_attendance() {
        return s3_sem2_attendance;
    }

    public void setS3_sem2_attendance(int s3_sem2_attendance) {
        this.s3_sem2_attendance = s3_sem2_attendance;
    }

    public int getS3_sem2_marks() {
        return s3_sem2_marks;
    }

    public void setS3_sem2_marks(int s3_sem2_marks) {
        this.s3_sem2_marks = s3_sem2_marks;
    }

    public int getS3_sem3_attendance() {
        return s3_sem3_attendance;
    }

    public void setS3_sem3_attendance(int s3_sem3_attendance) {
        this.s3_sem3_attendance = s3_sem3_attendance;
    }

    public int getS3_sem3_marks() {
        return s3_sem3_marks;
    }

    public void setS3_sem3_marks(int s3_sem3_marks) {
        this.s3_sem3_marks = s3_sem3_marks;
    }

    @Override
    public String toString() {
        return "Student{" +
                "studentID='" + studentID + '\'' +
                ", firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", subject1='" + subject1 + '\'' +
                ", subject2='" + subject2 + '\'' +
                ", subject3='" + subject3 + '\'' +
                '}';
    }
}
