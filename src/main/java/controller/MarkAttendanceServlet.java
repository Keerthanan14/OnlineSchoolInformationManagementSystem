// MarkAttendanceServlet.java
package controller;

import dao.AttendanceDao;
import dao.StudentDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Attendance;
import model.StudentInfo;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;

@WebServlet("/MarkAttendanceServlet")
public class MarkAttendanceServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        int classID = Integer.parseInt(request.getParameter("classID"));
        int subjectID = Integer.parseInt(request.getParameter("subjectID"));
        

        try {
        	
            String[] presentStudents = request.getParameterValues("present");
            LocalDate date = LocalDate.parse(request.getParameter("attendanceDate"));

            // Get all students in class
            StudentDao studentDao = new StudentDao();
            List<StudentInfo> allStudents = studentDao.getStudentsByClass(classID);

            // Mark attendance
            AttendanceDao attendanceDao = new AttendanceDao();
            for (StudentInfo student : allStudents) {
                String status = Arrays.asList(presentStudents).contains(student.getStudentID()) 
                              ? "Present" : "Absent";
                Attendance attendance = new Attendance(
                    0, // auto-generated ID
                    student.getStudentID(),
                    classID,
                    subjectID,
                    date,
                    status
                );
                
                attendanceDao.markAttendance(attendance);
            }
            session.setAttribute("success", "Attendance marked successfully!");
            response.sendRedirect("attendance");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Error marking attendance: " + e.getMessage());
            response.sendRedirect("attendance");
        }
    }
}