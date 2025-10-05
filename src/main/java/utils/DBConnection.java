package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String dbURL = "jdbc:mysql://localhost:3306/newOnlineschool";
    private static final String dbUser = "root";
    private static final String dbPassword = "2025";

    // Get the database connection
    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        try {
            // Register the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(dbURL, dbUser, dbPassword);
        } catch (ClassNotFoundException | SQLException e) {
            // Handle potential exceptions during connection
            System.out.println("Error while connecting to the database: " + e.getMessage());
            throw e;
        }
    }

    // Optional: A method to close the connection (Use with try-with-resources in your DAOs)
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                System.out.println("Error closing the connection: " + e.getMessage());
            }
        }
    }
}
