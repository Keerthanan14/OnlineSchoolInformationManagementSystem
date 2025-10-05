package model;

public class TeacherSubjectInfo {
    private String teacherName;
    private String subjectName;

    public TeacherSubjectInfo(String teacherName, String subjectName) {
        this.teacherName = teacherName;
        this.subjectName = subjectName;
    }

    // Getters and Setters
    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }
}
