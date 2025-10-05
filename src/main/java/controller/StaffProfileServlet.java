package controller;



import dao.StaffDao;
import dao.StudentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.StaffDetails;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Optional;

@WebServlet("/staffProfile")
public class StaffProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String staffId = request.getParameter("id");

        if (staffId == null || staffId.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Staff ID is required");
            return;
        }

        try {
            StaffDao StaffDao = new StaffDao();
			Optional<StaffDetails> optionalStaff = StaffDao.getStaffDetails(staffId);
            if (optionalStaff.isPresent()) {
                StaffDetails staff = optionalStaff.get();
                request.setAttribute("staff", staff);
                request.getRequestDispatcher("/staffProfile.jsp").forward(request, response);

            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Staff not found");
            }
        } catch (SQLException e) {
            throw new ServletException("Database error while retrieving staff details", e);
        } catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    }

    // Optional: If you want to allow POST request as well
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response); // delegate to doGet
    }
}

