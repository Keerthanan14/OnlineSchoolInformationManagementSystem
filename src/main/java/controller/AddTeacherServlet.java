package controller;

import dao.StaffDao;
import model.Staff;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet("/addTeacher")
public class AddTeacherServlet extends HttpServlet {
    private StaffDao staffDao;

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            staffDao = new StaffDao();
        } catch (SQLException | ClassNotFoundException e) {
            throw new ServletException("Failed to initialize StaffDao", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String sessionRole = (String) session.getAttribute("role");
        if (sessionRole == null || !sessionRole.equalsIgnoreCase("admin")) {
            response.sendRedirect("home.jsp?error=" + URLEncoder.encode("Unauthorized", "UTF-8"));
            return;
        }
        request.getRequestDispatcher("/addTeacher.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String sessionRole = (String) session.getAttribute("role");
        if (sessionRole == null || !sessionRole.equalsIgnoreCase("admin")) {
            response.sendRedirect("home.jsp?error=" + URLEncoder.encode("Unauthorized", "UTF-8"));
            return;
        }

        String firstName = request.getParameter("firstName").trim();
        String lastName = request.getParameter("lastName").trim();
        String dobStr = request.getParameter("dob");
        String nic = request.getParameter("nic").trim();
        String joinDateStr = request.getParameter("joinDate");
        String phone = request.getParameter("phone").trim();
        String gender = request.getParameter("gender").trim();
        String address = request.getParameter("address").trim();
        String salaryStr = request.getParameter("salary").trim();
        String classIdStr = request.getParameter("classId"); // Optional class assignment

        // Validate required fields
        if (firstName.isEmpty() || lastName.isEmpty() || dobStr.isEmpty() || nic.isEmpty() || joinDateStr.isEmpty() || 
            gender.isEmpty() || address.isEmpty() || salaryStr.isEmpty()) {
            response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("All required fields must be filled", "UTF-8"));
            return;
        }

        // Parse dates
        LocalDate dob;
        LocalDate joinDate;
        try {
            dob = LocalDate.parse(dobStr);
            joinDate = LocalDate.parse(joinDateStr);
        } catch (Exception e) {
            response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Invalid date format", "UTF-8"));
            return;
        }

        // Validate phone number
        if (!phone.isEmpty() && !phone.matches("\\d{10}")) {
            response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Phone number must be exactly 10 digits", "UTF-8"));
            return;
        }

        // Validate salary
        BigDecimal salary;
        try {
            salary = new BigDecimal(salaryStr);
            if (salary.compareTo(BigDecimal.ZERO) <= 0) {
                response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Salary must be a positive number", "UTF-8"));
                return;
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Invalid salary format", "UTF-8"));
            return;
        }

        Staff staff = new Staff(
            null, null, null, null, "teacher", null, null,
            null, firstName, lastName, dob, nic, joinDate, phone, null, gender, address, salary
        );

        StringBuilder generatedStaffId = new StringBuilder();
        try {
            if (staffDao.create(staff, generatedStaffId)) {
                // Optional: Assign as class teacher if classId is provided
                if (classIdStr != null && !classIdStr.isEmpty()) {
                    try {
                        int classId = Integer.parseInt(classIdStr);
                        String newStaffId = generatedStaffId.toString();
                        if (newStaffId == null || newStaffId.isEmpty()) {
                            throw new SQLException("Failed to retrieve generated staffID");
                        }
                        if (!staffDao.assignClassTeacher(classId, newStaffId)) {
                            response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Failed to assign class teacher", "UTF-8"));
                            return;
                        }
                    } catch (NumberFormatException e) {
                        response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Invalid class ID", "UTF-8"));
                        return;
                    }
                }
                response.sendRedirect("manageUser?success=" + URLEncoder.encode("Teacher added successfully", "UTF-8"));
            } else {
                response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Failed to add teacher", "UTF-8"));
            }
        } catch (SQLException e) {
            response.sendRedirect("addTeacher.jsp?error=" + URLEncoder.encode("Error: " + e.getMessage(), "UTF-8"));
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