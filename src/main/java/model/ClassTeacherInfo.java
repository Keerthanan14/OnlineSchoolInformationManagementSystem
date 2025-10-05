package model;

public class ClassTeacherInfo {
    private int classID;
    private int grade;
    private String division;
    private String classTeacherName;

    public ClassTeacherInfo(int classID, int grade, String division, String classTeacherName) {
        this.classID = classID;
        this.grade = grade;
        this.division = division;
        this.classTeacherName = classTeacherName;
    }

    // Getters and Setters
    public int getClassID() {
        return classID;
    }

    public void setClassID(int classID) {
        this.classID = classID;
    }

    public int getGrade() {
        return grade;
    }

    public void setGrade(int grade) {
        this.grade = grade;
    }

    public String getDivision() {
        return division;
    }

    public void setDivision(String division) {
        this.division = division;
    }

    public String getClassTeacherName() {
        return classTeacherName;
    }

    public void setClassTeacherName(String classTeacherName) {
        this.classTeacherName = classTeacherName;
    }
}
