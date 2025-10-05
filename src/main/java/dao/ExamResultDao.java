package dao;

import model.ExamResult;
import utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExamResultDao {
	
	
    public List<ExamResult> getStudentResults(String studentID) throws SQLException, ClassNotFoundException {
        List<ExamResult> results = new ArrayList<>();
        String sql = "SELECT * FROM exam_result WHERE studentID = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentID);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                results.add(new ExamResult(
                    rs.getInt("examID"),
                    rs.getString("studentID"),
                    rs.getString("examType"),
                    rs.getString("subject"),
                    rs.getDouble("marks"),
                    rs.getDate("date").toLocalDate()
                ));
            }
        }
        return results;
    }
}