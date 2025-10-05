package model;

public class SchoolClass {
    private int classID;
    private int grade;
    private String division;

    // Constructor
    public SchoolClass() {
        this.classID = classID;
        this.grade = grade;
        this.division = division;
    }

    public SchoolClass(int classID, int grade, String division) {
    	this.classID = classID;
        this.grade = grade;
        this.division = division;
	}

	// Getters & Setters
    public int getClassID() { return classID; }
    public void setClassID(int classID) { this.classID = classID; }

    public int getGrade() { return grade; }
    public void setGrade(int grade) { this.grade = grade; }

    public String getDivision() { return division; }
    public void setDivision(String division) { this.division = division; }

}
