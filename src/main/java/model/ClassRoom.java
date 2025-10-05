package model;

public class ClassRoom {
    private int classID;
    private int grade;
    private String division;

    public ClassRoom() {}

    public ClassRoom(int classID, int grade, String division) {
        this.classID = classID;
        this.grade = grade;
        this.division = division;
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

    public String getClassName() {
        return "Grade " + grade + " - " + division;
    }
}
