package controller;

import dao.StudentDao;
import model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {
    private StudentDao studentDao;

    @Override
    public void init() throws ServletException {
        super.init();
        try {
			studentDao = new StudentDao();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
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
        request.getRequestDispatcher("/addStudent.jsp").forward(request, response);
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
        LocalDate dob = LocalDate.parse(request.getParameter("dob"));
        String nic = request.getParameter("nic").trim();
        LocalDate enrollment = LocalDate.parse(request.getParameter("enrollment"));
        String phone = request.getParameter("phone").trim();
        String gender = request.getParameter("gender").trim();
        String address = request.getParameter("address").trim();
        int classID = Integer.parseInt(request.getParameter("classID"));

        if (firstName.isEmpty() || lastName.isEmpty() || nic.isEmpty() || gender.isEmpty() || address.isEmpty()) {
            response.sendRedirect("addStudent.jsp?error=" + URLEncoder.encode("All required fields must be filled", "UTF-8"));
            return;
        }

        // Validate phone number: must be exactly 10 digits if provided
        if (!phone.isEmpty() && !phone.matches("\\d{10}")) {
            response.sendRedirect("addStudent.jsp?error=" + URLEncoder.encode("Phone number must be exactly 10 digits", "UTF-8"));
            return;
        }

        Student student = new Student(
            null, null, null, null, null, null, null, // userID, ID, username, password, role, img, createdAt (handled by trigger)
            null, firstName, lastName, dob, nic, enrollment, phone, null, gender, address, classID, false
        );

        try {
            if (studentDao.create(student)) {
                response.sendRedirect("manageUser?success=" + URLEncoder.encode("Student added successfully", "UTF-8"));
            } else {
                response.sendRedirect("addStudent.jsp?error=" + URLEncoder.encode("Failed to add student", "UTF-8"));
            }
        } catch (Exception e) {
            response.sendRedirect("addStudent.jsp?error=" + URLEncoder.encode("Error: " + e.getMessage(), "UTF-8"));
        }
    }
}