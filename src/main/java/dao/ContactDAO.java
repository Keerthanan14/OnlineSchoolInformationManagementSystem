package dao;

import model.Contact;
import utils.DBConnection;
import java.sql.*;

public class ContactDAO {
    public boolean createContact(Contact contact) throws SQLException, ClassNotFoundException {
        String sql = "INSERT INTO contacts (user_id, user_role, message) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, contact.getUserId());
            stmt.setString(2, contact.getUserRole());
            stmt.setString(3, contact.getMessage());
            
            int affectedRows = stmt.executeUpdate();
            return affectedRows > 0;
        }
    }
}