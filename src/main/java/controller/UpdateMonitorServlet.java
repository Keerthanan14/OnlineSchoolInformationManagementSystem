package controller;

import dao.StudentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import com.google.gson.JsonObject;

@WebServlet("/updateMonitor")
public class UpdateMonitorServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();

        try {
            // Get parameters from request
            String studentID = request.getParameter("studentID");
            String gender = request.getParameter("gender");
            
            System.out.println(gender);
            System.out.println(studentID);
            
            // Validate parameters
            if(studentID == null || studentID.isEmpty() || gender == null) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("error", "Missing required parameters");
                out.print(jsonResponse);
                return;
            }
            
            // Perform database update
            StudentDao studentDao = new StudentDao();
            boolean success = studentDao.updateMonitor(studentID, gender);
            
            // Prepare response
            if(success) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Monitor status updated successfully");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("error", "Failed to update monitor status");
            }
            
        } catch (SQLException | ClassNotFoundException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("error", "Database error: " + e.getMessage());
            e.printStackTrace();
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("error", "Invalid monitor parameter format");
        } finally {
            out.print(jsonResponse.toString());
            out.flush();
        }
    }
}