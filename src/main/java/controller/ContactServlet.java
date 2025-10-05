package controller;

import dao.ContactDAO;
import model.Contact;
import utils.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("ID");
        String userRole = (String) session.getAttribute("role");
        
        
        System.out.println("1");
        if (userId == null || userRole == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        System.out.println("2");
        String message = request.getParameter("message");
        System.out.println("3");
        if (message == null || message.trim().isEmpty()) {
        	System.out.println("4");
            request.setAttribute("error", "Message cannot be empty");
            System.out.println("5");
            request.getRequestDispatcher("contact.jsp").forward(request, response);
            System.out.println("6");
            return;
        }
        System.out.println("7");
        Contact contact = new Contact();
        contact.setUserId(userId);
        contact.setUserRole(userRole);
        contact.setMessage(message);
        System.out.println("8");
        try {
            ContactDAO contactDAO = new ContactDAO();
            boolean success = contactDAO.createContact(contact);
            
            if (success) {
                request.setAttribute("success", "Message sent successfully!");
            } else {
                request.setAttribute("error", "Failed to send message");
            }
        } catch (SQLException | ClassNotFoundException e) {
        	 System.out.println("3");
            request.setAttribute("error", "Database error: " + e.getMessage());
        }

        request.getRequestDispatcher("contact.jsp").forward(request, response);
    }
}