package model;

public class SubjectTeacher {
    private int subjectID;  // From Subject table
    private String teacherID;  // From Staff table
    private Integer classID;  // From Class table (nullable)

    public SubjectTeacher(int subjectID, String teacherID, Integer classID) {
        this.subjectID = subjectID;
        this.teacherID = teacherID;
        this.classID = classID;
    }
    public SubjectTeacher() {}
       

	public int getSubjectID() {
		return subjectID;
	}

	public void setSubjectID(int subjectID) {
		this.subjectID = subjectID;
	}

	public String getTeacherID() {
		return teacherID;
	}

	public void setTeacherID(String teacherID) {
		this.teacherID = teacherID;
	}

	public Integer getClassID() {
		return classID;
	}

	public void setClassID(Integer classID) {
		this.classID = classID;
	}

   
}