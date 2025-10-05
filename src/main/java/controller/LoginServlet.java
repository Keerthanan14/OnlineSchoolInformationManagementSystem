package controller;

import dao.StaffDao;
import dao.StudentDao;
import dao.UserDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.User;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
        	
        	
            UserDao<User> userDao = new UserDao<>();
            Optional<User> userOpt = userDao.authenticate(username, password);
            if (userOpt.isPresent()) {
                User user = userOpt.get();
                HttpSession session = request.getSession();
                
                // Set common user session attributes
                session.setAttribute("userID", user.getUserID());
                session.setAttribute("ID", user.getID());
                session.setAttribute("username", user.getUsername());
                session.setAttribute("role", user.getRole());
                session.setAttribute("img", user.getImg());
                

                // Handle role-specific attributes
                switch (user.getRole().toLowerCase()) {
                    case "student":
                        StudentDao studentDao = new StudentDao();
                        String name = studentDao.getStudentNameById(user.getID());
                        if (name != null) {
                            session.setAttribute("name", name);
                            response.sendRedirect("home.jsp");
                        } else {
                            response.sendRedirect("login.jsp?error=invalidRole");
                        }
                        break;
                        
                    case "admin":
                    case "teacher":
                    case "librarian":
                        StaffDao staffDao = new StaffDao();
                        String staffName = staffDao.getStaffNameById(user.getID());
                        if (staffName != null) {
                            session.setAttribute("name", staffName);
                            response.sendRedirect("home.jsp");
                        } else {
                            response.sendRedirect("login.jsp?error=invalidRole");
                        }
                        break;
                        
                    default:
                        response.sendRedirect("login.jsp?error=invalidRole");
                        break;
                }
            } else {
                response.sendRedirect("login.jsp?error=invalidCredentials");
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=serverError");
        }
    }
}