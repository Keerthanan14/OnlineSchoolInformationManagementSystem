package model;

public class Participant {
    private int participantID;
    private int eventID;
    private ParticipantType participantType;
    private TeacherGroup teacherGroup;
    private StudentGroup studentGroup;
    private Gender gender;
    private Stream stream;
    private Grade grade;
    private Division division;

    public enum ParticipantType { ALL, TEACHER, STUDENT }
    public enum TeacherGroup { ALL, CLASSTEACHERS }
    public enum StudentGroup { ALL, MONITORS }
    public enum Gender { ALL, MALE, FEMALE }
    public enum Stream { ALL, MATH, BIO, COMMERCE, ART, TECHNOLOGY, BIOTECH, ETECH }
    public enum Grade { ALL, TEN, OL, TEN_OL, AL, TWELVE, THIRTEEN }
    public enum Division { ALL, A, B, C, D, E }
    
    
    public Participant(int participantID, int eventID, ParticipantType participantType, TeacherGroup teacherGroup,
			StudentGroup studentGroup, Gender gender, Stream stream, Grade grade, Division division) {
		super();
		this.participantID = participantID;
		this.eventID = eventID;
		this.participantType = participantType;
		this.teacherGroup = teacherGroup;
		this.studentGroup = studentGroup;
		this.gender = gender;
		this.stream = stream;
		this.grade = grade;
		this.division = division;
	}
	public Participant() {
		// TODO Auto-generated constructor stub
	}
	public int getParticipantID() {
		return participantID;
	}
	public void setParticipantID(int participantID) {
		this.participantID = participantID;
	}
	public int getEventID() {
		return eventID;
	}
	public void setEventID(int eventID) {
		this.eventID = eventID;
	}
	public ParticipantType getParticipantType() {
		return participantType;
	}
	public void setParticipantType(ParticipantType participantType) {
		this.participantType = participantType;
	}
	public TeacherGroup getTeacherGroup() {
		return teacherGroup;
	}
	public void setTeacherGroup(TeacherGroup teacherGroup) {
		this.teacherGroup = teacherGroup;
	}
	public StudentGroup getStudentGroup() {
		return studentGroup;
	}
	public void setStudentGroup(StudentGroup studentGroup) {
		this.studentGroup = studentGroup;
	}
	public Gender getGender() {
		return gender;
	}
	public void setGender(Gender gender) {
		this.gender = gender;
	}
	public Stream getStream() {
		return stream;
	}
	public void setStream(Stream stream) {
		this.stream = stream;
	}
	public Grade getGrade() {
		return grade;
	}
	public void setGrade(Grade grade) {
		this.grade = grade;
	}
	public Division getDivision() {
		return division;
	}
	public void setDivision(Division division) {
		this.division = division;
	}
	

   
}