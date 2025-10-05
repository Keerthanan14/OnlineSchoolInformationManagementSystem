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
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.Optional;

@WebServlet("/editProfile")
public class EditProfileServlet extends HttpServlet {
    private StaffDao staffDao;

    @Override
    public void init() throws ServletException {
        try {
            staffDao = new StaffDao();
        } catch (SQLException | ClassNotFoundException e) {
            throw new ServletException("Failed to initialize StaffDao", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String staffId = request.getParameter("staffId");
        if (staffId != null) {
            try {
                Optional<Staff> staffOpt = staffDao.getById(staffId);
                if (staffOpt.isPresent()) {
                    request.setAttribute("staff", staffOpt.get());
                    request.getRequestDispatcher("/editProfile.jsp").forward(request, response);
                } else {
                    response.sendRedirect("profile?error=Staff+not+found");
                }
            } catch (SQLException e) {
                response.sendRedirect("profile?error=Database+error");
            }
        } else {
            response.sendRedirect("profile");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String staffId = request.getParameter("staffId");
        if (staffId == null) {
            staffId = (String) session.getAttribute("ID");
        }

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String dobStr = request.getParameter("dob");
        String nic = request.getParameter("nic");
        String joinDateStr = request.getParameter("joinDate");
        String phone = request.getParameter("phone");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        String salaryStr = request.getParameter("salary");

        LocalDate dob = dobStr != null && !dobStr.isEmpty() ? LocalDate.parse(dobStr) : null;
        LocalDate joinDate = joinDateStr != null && !joinDateStr.isEmpty() ? LocalDate.parse(joinDateStr) : null;
        BigDecimal salary = salaryStr != null && !salaryStr.isEmpty() ? new BigDecimal(salaryStr) : null;

        Staff staff = new Staff(
            null, staffId, null, null, null, null, null,
            staffId, firstName, lastName, dob, nic, joinDate,
            phone, null, gender, address, salary
        );

        try {
            if (staffDao.update(staff)) {
                session.setAttribute("name", staff.getFullName());
                response.sendRedirect("profile");
            } else {
                response.sendRedirect("editProfile?staffId=" + staffId + "&error=Update+failed");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("editProfile?staffId=" + staffId + "&error=Database+error");
        }
    }

    @Override
    public void destroy() {
        try {
            if (staffDao != null) {
                staffDao.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}