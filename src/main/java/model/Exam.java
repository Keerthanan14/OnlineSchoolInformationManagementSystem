package model;

import java.time.LocalDate;

public class Exam {
    private int examID;
    private int classID;
    private int subjectID;
    private int semester;
    private String teacherID;
    private LocalDate date;
    private boolean finished;
    private boolean isMarked;

    // Optional: for joined display
    private String className;
    private String subjectName;
    

    public Exam() {}

    public Exam(int examID, int classID, int subjectID, int semester,String teacherID ,LocalDate date ,boolean finished ,boolean isMarked) {
        this.examID = examID;
        this.classID = classID;
        this.subjectID = subjectID;
        this.semester = semester;
        this.teacherID = teacherID;
        this.date = date;
        this.finished = finished;
        this.isMarked = isMarked;
    }

    // Getters and Setters

    public int getExamID() {
        return examID;
    }

    public void setExamID(int examID) {
        this.examID = examID;
    }

    public int getClassID() {
        return classID;
    }

    public void setClassID(int classID) {
        this.classID = classID;
    }

    public int getSubjectID() {
        return subjectID;
    }

    public void setSubjectID(int subjectID) {
        this.subjectID = subjectID;
    }

    public int getSemester() {
        return semester;
    }

    public void setSemester(int semester) {
        this.semester = semester;
    }
    public String getTeacherID() {
        return teacherID;
    }

    public void setTeacherID(String teacherID) {
        this.teacherID = teacherID;
    }
    
    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }
    
    public boolean getFinished() {
        return finished;
    }

    public void setFinished(boolean finished) {
        this.finished = finished;
    }
    
    public boolean getIsMarked() {
        return isMarked;
    }

    public void setIsMarked(boolean isMarked) {
        this.isMarked = isMarked;
    }

    public String getClassName() {
        return className;
    }

    public void setClassName(String className) {
        this.className = className;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }
}
