package controller;

import dao.StaffDao;
import dao.UserDao;
import model.SchoolClass;
import model.Staff;
import model.UserDetails;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private StaffDao staffDao;
    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            staffDao = new StaffDao();
            userDao = new UserDao();
        } catch (SQLException | ClassNotFoundException e) {
            throw new ServletException("Failed to initialize DAOs", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("ID"); // Should be staffID (e.g., ST2401)
        String staffIdParam = request.getParameter("staffId"); // Fallback from URL
        String sessionRole = (String) session.getAttribute("role");

        // Debug: Print session and parameter
        System.out.println("ProfileServlet - Logged in user ID from session: " + userId);
        System.out.println("ProfileServlet - staffId from parameter: " + staffIdParam);
        System.out.println("ProfileServlet - Logged in role: " + sessionRole);

        String staffId = staffIdParam != null ? staffIdParam : userId;

        // Check if user is logged in
        if (staffId == null || sessionRole == null) {
            System.out.println("ProfileServlet - No valid staffId or role found, redirecting to login");
            response.sendRedirect("login.jsp?error=" + URLEncoder.encode("Please log in to view your profile", "UTF-8"));
            return;
        }

        try {
            // Fetch staff details
            System.out.println("ProfileServlet - Fetching staff with ID: " + staffId);
            Optional<Staff> staffOpt = staffDao.getById(staffId);
            if (staffOpt.isEmpty()) {
                System.out.println("ProfileServlet - No staff found for ID: " + staffId);
                request.setAttribute("error", "User not found for ID: " + staffId);
                request.getRequestDispatcher("/profile.jsp").forward(request, response);
                return;
            }
            Staff staff = staffOpt.get();
            System.out.println("ProfileServlet - Fetched staff: " + (staff != null ? staff.getFullName() : "null"));

            // Fetch assigned classes (if the user is a teacher), initialize to empty list if null
            List<SchoolClass> assignedClasses = new ArrayList<>();
            if ("teacher".equalsIgnoreCase(sessionRole)) {
                assignedClasses = staffDao.getClassesByTeacherID(staffId);
                System.out.println("ProfileServlet - Assigned classes: " + assignedClasses);
            }

            // Set attributes for the JSP
            request.setAttribute("staff", staff);
            request.setAttribute("assignedClasses", assignedClasses);
            System.out.println("ProfileServlet - Forwarding to profile.jsp with staff: " + staff);

            // Forward to profile JSP
            request.getRequestDispatcher("/profile.jsp").forward(request, response);

        } catch (SQLException e) {
            System.out.println("ProfileServlet - SQLException: " + e.getMessage());
            response.sendRedirect("home.jsp?error=" + URLEncoder.encode("Error fetching profile: " + e.getMessage(), "UTF-8"));
        }
    }

    @Override
    public void destroy() {
        try {
            if (staffDao != null) {
                staffDao.close();
            }
        } catch (SQLException e) {
            System.err.println("Error closing connection: " + e.getMessage());
        }
    }
}