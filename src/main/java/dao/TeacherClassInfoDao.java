package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import model.ClassSubjectInfo;
import model.ClassTeacherInfo;
import model.Student;
import model.StudentCountInfo;
import model.StudentInfo;
import model.TeacherSubjectInfo;

public class TeacherClassInfoDao {

    private Connection connection;

    public TeacherClassInfoDao(Connection connection) {
        this.connection = connection;
    }

    // Method to get classes taught by the teacher
    public List<ClassSubjectInfo> getClassesTaughtByTeacher(String teacherID) throws SQLException {
        List<ClassSubjectInfo> classList = new ArrayList<>();
        
        String query = "SELECT c.classID, c.grade, c.division, s.subjectName, t.firstName AS teacherFirstName, t.lastName AS teacherLastName "
                     + "FROM subject_Teacher st "
                     + "INNER JOIN class c ON st.classID = c.classID "
                     + "INNER JOIN subject s ON st.subjectID = s.subjectID "
                     + "INNER JOIN staff t ON st.teacherID = t.staffID "
                     + "WHERE st.teacherID = ?";

        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, teacherID);

            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    int classID = resultSet.getInt("classID");
                    int grade = resultSet.getInt("grade");
                    String division = resultSet.getString("division");
                    String subjectName = resultSet.getString("subjectName");
                    String teacherFirstName = resultSet.getString("teacherFirstName");
                    String teacherLastName = resultSet.getString("teacherLastName");

                    ClassSubjectInfo info = new ClassSubjectInfo(classID, grade, division, subjectName, teacherFirstName + " " + teacherLastName);
                    classList.add(info);
                }
            }
        }
        return classList;
    }

    // Method to get the class where the teacher is the class teacher
    public ClassTeacherInfo getClassTeacherInfo(String teacherID) throws SQLException {
        String query = "SELECT c.classID, c.grade, c.division, t.firstName AS classTeacherFirstName, t.lastName AS classTeacherLastName "
                     + "FROM class c "
                     + "INNER JOIN staff t ON c.classTeacherID = t.staffID "
                     + "WHERE c.classTeacherID = ?";

        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, teacherID);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    int classID = resultSet.getInt("classID");
                    int grade = resultSet.getInt("grade");
                    String division = resultSet.getString("division");
                    String teacherFirstName = resultSet.getString("classTeacherFirstName");
                    String teacherLastName = resultSet.getString("classTeacherLastName");

                    return new ClassTeacherInfo(classID, grade, division, teacherFirstName + " " + teacherLastName);
                }
            }
        }
        return null;
    }

    // Method to get the student count (male, female, total) for a class
    public StudentCountInfo getStudentCount(int classID) throws SQLException {
        String query = "SELECT COUNT(CASE WHEN gender = 'Male' THEN 1 END) AS maleCount, "
                     + "COUNT(CASE WHEN gender = 'Female' THEN 1 END) AS femaleCount, "
                     + "COUNT(*) AS totalCount "
                     + "FROM student WHERE classID = ?";

        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setInt(1, classID);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    int maleCount = resultSet.getInt("maleCount");
                    int femaleCount = resultSet.getInt("femaleCount");
                    int totalCount = resultSet.getInt("totalCount");

                    return new StudentCountInfo(maleCount, femaleCount, totalCount);
                }
            }
        }
        return null;
    }

    // Method to get students in a class
    public List<StudentInfo> getStudentsInClass(int classID) throws SQLException {
        List<StudentInfo> studentList = new ArrayList<>();
        
        String query = "SELECT studentID, firstName, lastName, gender, monitor "
                     + "FROM student WHERE classID = ?";

        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setInt(1, classID);

            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    String studentID = resultSet.getString("studentID");
                    String firstName = resultSet.getString("firstName");
                    String lastName = resultSet.getString("lastName");
                    String gender = resultSet.getString("gender");
                    boolean monitor = resultSet.getBoolean("monitor");

                    StudentInfo student = new StudentInfo(studentID, firstName, lastName, gender, monitor);
                    studentList.add(student);
                }
            }
        }
        return studentList;
    }

    // Method to get other teachers in the class
    public List<TeacherSubjectInfo> getOtherTeachersInClass(int classID, String teacherID) throws SQLException {
        List<TeacherSubjectInfo> teacherList = new ArrayList<>();
        
        String query = "SELECT t.firstName AS teacherFirstName, t.lastName AS teacherLastName, s.subjectName "
                     + "FROM subject_Teacher st "
                     + "INNER JOIN staff t ON st.teacherID = t.staffID "
                     + "INNER JOIN subject s ON st.subjectID = s.subjectID "
                     + "WHERE st.classID = ? AND st.teacherID != ?";

        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setInt(1, classID);
            statement.setString(2, teacherID);

            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    String teacherFirstName = resultSet.getString("teacherFirstName");
                    String teacherLastName = resultSet.getString("teacherLastName");
                    String subjectName = resultSet.getString("subjectName");

                    TeacherSubjectInfo info = new TeacherSubjectInfo(teacherFirstName + " " + teacherLastName, subjectName);
                    teacherList.add(info);
                }
            }
        }
        return teacherList;
    }
}
