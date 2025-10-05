package model;

public class ClassInfoAll {
    private String subjectCode;
    private String subjectName;
    private int classID;
    private String grade;
    private String division;
    private String classTeacherID;

    // Getters and Setters
    public String getSubjectCode() {
        return subjectCode;
    }

    public void setSubjectCode(String subjectCode) {
        this.subjectCode = subjectCode;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }

    public int getClassID() {
        return classID;
    }

    public void setClassID(int classID) {
        this.classID = classID;
    }

    public String getGrade() {
        return grade;
    }

    public void setGrade(String grade) {
        this.grade = grade;
    }

    public String getDivision() {
        return division;
    }

    public void setDivision(String division) {
        this.division = division;
    }

    public String getClassTeacherID() {
        return classTeacherID;
    }

    public void setClassTeacherID(String classTeacherID) {
        this.classTeacherID = classTeacherID;
    }
}
