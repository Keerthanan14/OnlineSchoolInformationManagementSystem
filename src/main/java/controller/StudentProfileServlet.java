package controller;


import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.StudentDao;
import model.StudentView;

@WebServlet("/StudentProfileServlet")
public class StudentProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDao studentDao;
    
    @Override
    public void init() throws ServletException {
        super.init();
        try {
			studentDao = new StudentDao();
		} catch (ClassNotFoundException e) {
			
			e.printStackTrace();
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String studentID = (String) session.getAttribute("ID");
        
        // If student ID is not in session, check for request parameter
        if (studentID == null) {
            studentID = request.getParameter("studentID");
        }
        
        if (studentID == null || studentID.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Student ID not found. Please log in again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        try {
            // Get student details from database
            StudentView student = studentDao.getStudentAllDetails(studentID);
            
            if (student != null) {
                request.setAttribute("student", student);
                request.getRequestDispatcher("studentProfile.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Student profile not found.");
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while loading the profile: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("updateCredentials".equals(action)) {
            updateCredentials(request, response);
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            request.setAttribute("errorMessage", "Invalid action specified.");
            doGet(request, response);
        }
    }
    
    private void updateCredentials(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentID = request.getParameter("studentID");
        String username = request.getParameter("username");
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        // Validate inputs
        if (studentID == null || username == null || currentPassword == null || 
            newPassword == null || confirmPassword == null) {
            request.setAttribute("errorMessage", "All fields are required.");
            doGet(request, response);
            return;
        }
        
        // Validate that new password and confirm password match
        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "New password and confirmation do not match.");
            doGet(request, response);
            return;
        }
        
        // Validate password requirements
        if (!isValidPassword(newPassword)) {
            request.setAttribute("errorMessage", 
                "Password must be at least 8 characters long and contain uppercase, lowercase, number, and special character.");
            doGet(request, response);
            return;
        }
        
        try {
            // Validate current password
            if (!studentDao.validatePassword(studentID, currentPassword)) {
                request.setAttribute("errorMessage", "Current password is incorrect.");
                doGet(request, response);
                return;
            }
            
            // Update credentials
            boolean updateSuccess = studentDao.updateStudentCredentials(studentID, username, newPassword);
            
            if (updateSuccess) {
                request.setAttribute("successMessage", "Credentials updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update credentials. Please try again.");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while updating credentials: " + e.getMessage());
        }
        
        // Redirect back to profile page
        doGet(request, response);
    }
    
    /**
     * Validates password requirements
     * @param password The password to validate
     * @return true if password meets requirements, false otherwise
     */
    private boolean isValidPassword(String password) {
        if (password == null || password.length() < 8) {
            return false;
        }
        
        boolean hasUpper = false;
        boolean hasLower = false;
        boolean hasDigit = false;
        boolean hasSpecial = false;
        
        for (char c : password.toCharArray()) {
            if (Character.isUpperCase(c)) {
                hasUpper = true;
            } else if (Character.isLowerCase(c)) {
                hasLower = true;
            } else if (Character.isDigit(c)) {
                hasDigit = true;
            } else if (!Character.isLetterOrDigit(c)) {
                hasSpecial = true;
            }
        }
        
        return hasUpper && hasLower && hasDigit && hasSpecial;
    }
    
    @Override
    public void destroy() {
        super.destroy();
        // Clean up resources if needed
    }
}
