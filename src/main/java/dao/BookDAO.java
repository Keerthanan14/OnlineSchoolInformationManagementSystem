package dao;

import model.Book;
import utils.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.io.InputStream;

public class BookDAO {

    // Add a new book with all fields including image
    public boolean addBook(Book book, InputStream imgInputStream) {
        String sql = "INSERT INTO books (title, author, isbn, publicationYear, totalCopies, " +
                     "img, availableCopies, journal, description) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, book.getTitle());
            stmt.setString(2, book.getAuthor());
            stmt.setString(3, book.getIsbn());
            stmt.setInt(4, book.getPublicationYear());
            stmt.setInt(5, book.getTotalCopies());
            
            // Handle image (can be null)
            if (book.getImg() != null && !book.getImg().isEmpty()) {
                stmt.setString(6, book.getImg());
            } else {
                stmt.setNull(6, java.sql.Types.VARCHAR);
            }
            
            stmt.setInt(7, book.getAvailableCopies());
            stmt.setString(8, book.getJournal());
            stmt.setString(9, book.getDescription());

            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Overloaded method without image for backward compatibility
    public boolean addBook(Book book) {
        return addBook(book, null);
    }

    // Update an existing book with all fields
    public boolean updateBook(Book book) {
        String sql = "UPDATE books SET title = ?, author = ?, isbn = ?, publicationYear = ?, " +
                     "totalCopies = ?, img = ?, availableCopies = ?, journal = ?, description = ? " +
                     "WHERE bookID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, book.getTitle());
            stmt.setString(2, book.getAuthor());
            stmt.setString(3, book.getIsbn());
            stmt.setInt(4, book.getPublicationYear());
            stmt.setInt(5, book.getTotalCopies());
            
            // Handle image (can be null)
            if (book.getImg() != null && !book.getImg().isEmpty()) {
                stmt.setString(6, book.getImg());
            } else {
                stmt.setNull(6, java.sql.Types.VARCHAR);
            }
            
            stmt.setInt(7, book.getAvailableCopies());
            stmt.setString(8, book.getJournal());
            stmt.setString(9, book.getDescription());
            stmt.setInt(10, book.getId());

            int rowsUpdated = stmt.executeUpdate();
            return rowsUpdated > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Delete a book by ID
    public boolean deleteBook(int id) {
        String sql = "DELETE FROM books WHERE bookID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            int rowsDeleted = stmt.executeUpdate();
            return rowsDeleted > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Additional method to handle image file storage if needed
    public boolean saveBookImage(int bookId, InputStream imageStream) {
        // Implement if you need to store images in filesystem or separate table
        // This is just a placeholder
        return false;
    }
}