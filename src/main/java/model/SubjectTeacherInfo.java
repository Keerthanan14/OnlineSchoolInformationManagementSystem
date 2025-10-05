package model;

public class SubjectTeacherInfo {
    private String subjectName;
    private String teacherID;
    private String subjectCode;
    private String teacherName;

    // Constructor
    public SubjectTeacherInfo(String subjectName, String teacherID, String subjectCode,String teacherName) {
        this.subjectName = subjectName;
        this.teacherID = teacherID;
        this.subjectCode = subjectCode;
        this.teacherName = teacherName;
    }
    public SubjectTeacherInfo(){}
    // Getters and Setters
    public String getSubjectName() {
        return subjectName;
    }

    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }
    
    public void setTeacherName(String firstName , String lastName) {
        this.teacherName = firstName +' '+lastName;
    }

    public String getTeacherName() {
        return teacherName;
    }
    public String getTeacherID() {
        return teacherID;
    }

    public void setTeacherID(String teacherID) {
        this.teacherID = teacherID;
    }

    public String getSubjectCode() {
        return subjectCode;
    }

    public void setSubjectCode(String subjectCode) {
        this.subjectCode = subjectCode;
    }
}

