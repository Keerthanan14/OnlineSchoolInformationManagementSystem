package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet; 
import utils.DBConnection;

public class Book {
    private int id;
    private String title;
    private String author;
    private String isbn;
    private int publicationYear;
    private int totalCopies;
    private String img;
    private int availableCopies;
    private String journal;
    private String description;

    // Empty constructor
    public Book() {
    }

    // Full constructor
    public Book(int id, String title, String author, String isbn, int publicationYear, int totalCopies, String img,
                int availableCopies, String journal, String description) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.isbn = isbn;
        this.publicationYear = publicationYear;
        this.totalCopies = totalCopies;
        this.img = img;
        this.availableCopies = availableCopies;
        this.journal = journal;
        this.description = description;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public int getPublicationYear() {
        return publicationYear;
    }

    public void setPublicationYear(int publicationYear) {
        this.publicationYear = publicationYear;
    }

    public int getTotalCopies() {
        return totalCopies;
    }

    public void setTotalCopies(int totalCopies) {
        this.totalCopies = totalCopies;
    }

    public int getAvailableCopies() {
        return availableCopies;
    }

    public void setAvailableCopies(int availableCopies) {
        this.availableCopies = availableCopies;
    }
    
    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public static List<Book> getBookList() {
        List<Book> bookList = new ArrayList<>();
        String query = "SELECT * FROM books";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             java.sql.ResultSet rs = stmt.executeQuery()) {  // Use java.sql.ResultSet

            while (rs.next()) {
                Book book = new Book(
                    rs.getInt("bookID"),
                    rs.getString("title"),
                    rs.getString("author"),
                    rs.getString("isbn"),
                    rs.getInt("publicationYear"),
                    rs.getInt("totalCopies"),
                    rs.getString("img"),
                    rs.getInt("availableCopies"),
                    rs.getString("journal"),  // Changed from "journal" to "journal"
                    rs.getString("description")
                );
                bookList.add(book);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Consider adding proper error logging here
        }
        return bookList;
    }

	/**
	 * @return the img
	 */
	public String getImg() {
		return img;
	}

	/**
	 * @param img the img to set
	 */
	public void setImg(String img) {
		this.img = img;
	}

	/**
	 * @return the journal
	 */
	public String getJournal() {
		return journal;
	}

	/**
	 * @param Journal the journal to set
	 */
	public void setJournal(String journal) {
		this.journal = journal;
	}
}
