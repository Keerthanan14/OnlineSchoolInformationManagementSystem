package model;

public class ClassSubjectInfo {
    private int classID;
    private int grade;
    private String division;
    private String subjectName;
    private String teacherName;

    public ClassSubjectInfo(int classID, int grade, String division, String subjectName, String teacherName) {
        this.classID = classID;
        this.grade = grade;
        this.division = division;
        this.subjectName = subjectName;
        this.teacherName = teacherName;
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

    public String getSubjectName() {
        return subjectName;
    }

    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }

    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }
}
