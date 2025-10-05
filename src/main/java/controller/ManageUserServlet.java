package controller;

import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.User;
import model.UserDetails;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@WebServlet({"/manageUser", "/userDetails", "/roleUsers", "/User"})
public class ManageUserServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        String path = request.getServletPath();

        // Debug: Log session role
        System.out.println("Session Role: " + role + ", Path: " + path);

        if (role == null || !role.equalsIgnoreCase("admin")) {
            System.out.println("Redirecting to home.jsp: Unauthorized access");
            response.sendRedirect("home.jsp?error=Unauthorized");
            return;
        }

        try {
            UserDao<User> userDao = new UserDao<>();

            if ("/manageUser".equals(path)) {
                System.out.println("Fetching user counts for manageUser...");
                List<User> students = userDao.getUsersByRole("student");
                List<User> staff = userDao.getUsersByRole("teacher");
                List<User> admins = userDao.getUsersByRole("admin");
                List<User> librarians = userDao.getUsersByRole("librarian");

                int studentCount = userDao.getUserCountByRole("student");
                int staffCount = userDao.getUserCountByRole("teacher");
                int adminCount = userDao.getUserCountByRole("admin");
                int librarianCount = userDao.getUserCountByRole("librarian");

                request.setAttribute("students", students);
                request.setAttribute("staff", staff);
                request.setAttribute("admins", admins);
                request.setAttribute("librarians", librarians);
                request.setAttribute("studentCount", studentCount);
                request.setAttribute("staffCount", staffCount);
                request.setAttribute("adminCount", adminCount);
                request.setAttribute("librarianCount", librarianCount);
                request.getRequestDispatcher("/manageUser.jsp").forward(request, response);
            } else if ("/userDetails".equals(path)) {
                String userId = request.getParameter("userId");
                System.out.println("Fetching user details for userId: " + userId);
                if (userId == null || userId.trim().isEmpty()) {
                    response.sendRedirect("manageUser?error=Invalid user ID");
                    return;
                }

                Optional<UserDetails> userDetails = userDao.getUserDetails(userId);
                if (userDetails.isPresent()) {
                    request.setAttribute("userDetails", userDetails.get());
                    request.getRequestDispatcher("/userDetails.jsp").forward(request, response);
                } else {
                    response.sendRedirect("manageUser?error=User not found");
                }
            } else if ("/roleUsers".equals(path)) {
                String roleParam = request.getParameter("role");
                System.out.println("Fetching users for role: " + roleParam);
                if (roleParam == null || roleParam.trim().isEmpty()) {
                    response.sendRedirect("manageUser?error=Invalid role");
                    return;
                }

                List<User> users = userDao.getUsersByRole(roleParam);
                request.setAttribute("users", users);
                request.setAttribute("role", roleParam);
                request.getRequestDispatcher("/userDetails.jsp").forward(request, response);
            } else if ("/User".equals(path)) {
                String userId = request.getParameter("userId");
                System.out.println("Fetching user details for /User endpoint, userId: " + userId);
                if (userId == null || userId.trim().isEmpty()) {
                    response.sendRedirect("manageUser?error=Invalid user ID");
                    return;
                }

                Optional<UserDetails> userDetails = userDao.getUserDetails(userId);
                if (userDetails.isPresent()) {
                    request.setAttribute("userDetails", userDetails.get());
                    request.getRequestDispatcher("/viewUser.jsp").forward(request, response);
                } else {
                    response.sendRedirect("manageUser?error=User not found");
                }
            } else {
                response.sendRedirect("manageUser?error=Invalid path");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?error=Database error: " + e.getMessage());
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?error=Driver not found: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?error=Unexpected error: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        if (role == null || !role.equalsIgnoreCase("admin")) {
            System.out.println("Redirecting to home.jsp: Unauthorized access (POST)");
            response.sendRedirect("home.jsp?error=Unauthorized");
            return;
        }

        String action = request.getParameter("action");
        UserDao<User> userDao = null;
        try {
            userDao = new UserDao<>();
        } catch (Exception e) { // Catch any exception during UserDao creation
            e.printStackTrace();
            response.sendRedirect("manageUser?error=Failed to initialize UserDao: " + e.getMessage());
            return; // Stop processing if UserDao fails to initialize
        }

        // Ensure userDao is not null before proceeding
        if (userDao == null) {
            response.sendRedirect("manageUser?error=UserDao initialization failed");
            return;
        }

        try {
            if ("add".equals(action)) {
                String id = request.getParameter("id");
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String roleParam = request.getParameter("role");
                String img = request.getParameter("img");

                if (id == null || id.trim().isEmpty() || username == null || username.trim().isEmpty() ||
                    password == null || password.trim().isEmpty() || roleParam == null) {
                    response.sendRedirect("manageUser?error=All fields are required");
                    return;
                }

                User user = new User(
                    UUID.randomUUID().toString(),
                    id,
                    username,
                    password,
                    roleParam,
                    img != null ? img : "",
                    new java.sql.Timestamp(System.currentTimeMillis())
                );
                userDao.create(user);
            } else if ("updates".equals(action)) {
                String userId = request.getParameter("userId");
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String roleParam = request.getParameter("role");
                String img = request.getParameter("img");

                if (userId == null || userId.trim().isEmpty() || username == null || username.trim().isEmpty() ||
                    password == null || password.trim().isEmpty() || roleParam == null) {
                    response.sendRedirect("manageUser?error=All fields are required");
                    return;
                }

                User user = new User(
                    userId,
                    request.getParameter("id"),
                    username,
                    password,
                    roleParam,
                    img != null ? img : "",
                    new java.sql.Timestamp(System.currentTimeMillis())
                );
                userDao.updates(user);
            } else if ("delete".equals(action)) {
                String userId = request.getParameter("userId");
                if (userId != null && !userId.trim().isEmpty()) {
                    userDao.delete(userId);
                }
                response.sendRedirect("userDetails.jsp?role=" + request.getParameter("role"));
                return; // Prevent double redirect
            }
            response.sendRedirect("manageUser");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("manageUser?error=Database error: " + e.getMessage());
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("manageUser?error=Driver not found: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manageUser?error=Unexpected error: " + e.getMessage());
        }
    }
}