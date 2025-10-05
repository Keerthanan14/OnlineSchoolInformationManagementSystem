package model;

import java.sql.Date;

public class Semester {
    private int semesterID;
    private int semester;
    private Date startDate;
    private Date endDate;

    public Semester() {}

    public Semester(int semesterID, int semester, Date startDate, Date endDate) {
        this.semesterID = semesterID;
        this.semester = semester;
        this.startDate = startDate;
        this.endDate = endDate;
    }

    public int getSemesterID() {
        return semesterID;
    }

    public void setSemesterID(int semesterID) {
        this.semesterID = semesterID;
    }

    public int getSemester() {
        return semester;
    }

    public void setSemester(int semester) {
        this.semester = semester;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }
}
