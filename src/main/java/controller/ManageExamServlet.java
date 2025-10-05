package controller;

import dao.ExamDao;
import dao.StudentDao;
import dao.SubjectTeacherDao;
import model.Exam;
import model.StudentInfo;
import model.ClassInfo;
import model.ClassRoom;
import model.Subject;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;



@WebServlet("/manageExam")
public class ManageExamServlet extends HttpServlet {
    private ExamDao examDao;
    private Gson gson = new Gson();

    @Override
    public void init() throws ServletException {
        examDao = new ExamDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String teacherID = (String) request.getSession().getAttribute("ID");
        
        try {
            List<Exam> examList = examDao.getAllExams(teacherID);
            List<Exam> gradingExamList = examDao.getMarkExams(teacherID);
            List<ClassRoom> classList = examDao.getAllClasses(teacherID);
            List<Subject> subjectList = examDao.getAllSubjects(teacherID);
            
            StudentDao studentDao = new StudentDao();
            
            for (Exam exam : gradingExamList) {
                int classID = exam.getClassID(); // Get classID from the Exam object
                System.out.println("Class ID: " + classID);
            }

            if (gradingExamList != null) {
                
            	List<Map<String, Object>> ClassDataList = new ArrayList<>();
                for (Exam exam : gradingExamList) {
                    int classID = exam.getClassID();
               
                    // Fetch details for each unique class
                    List<StudentInfo> students = studentDao.getStudentsByClass(classID);

                    // Store data in a Map
                    Map<String, Object> classData = new HashMap<>();
                    classData.put("classInfo", gradingExamList);
                    classData.put("students", students);
                    System.out.println("classInfo: " + gradingExamList);
                    System.out.println("students: " + students);
                    ClassDataList.add(classData);
                }
                request.setAttribute("Classes", ClassDataList);
                System.out.println("Classes: " + ClassDataList);
            }

            request.setAttribute("examList", examList);
            request.setAttribute("markExamList", gradingExamList);
            request.setAttribute("classList", classList);
            request.setAttribute("subjectList", subjectList);
            
            
            RequestDispatcher dispatcher = request.getRequestDispatcher("manageExam.jsp");
            dispatcher.forward(request, response);
        } catch (SQLException | ClassNotFoundException e) {
            sendJsonError(response, "Database error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String action = request.getParameter("action");

        try {
            if (action != null) {
                switch (action) {
                    case "add":
                        handleAddExam(request, response);
                        break;
                    case "update":
                        handleUpdateExam(request, response);
                        break;
                    case "delete":
                        handleDeleteExam(request, response);
                        break;
                    default:
                        session.setAttribute("message", "Invalid action");
                        session.setAttribute("messageType", "danger");
                        break;
                }
            }
            response.sendRedirect("manageExam");
        } catch (SQLException | ClassNotFoundException e) {
            session.setAttribute("message", "Error processing request: " + e.getMessage());
            session.setAttribute("messageType", "danger");
            response.sendRedirect("manageExam");
        }
    }

    private void handleAddExam(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ClassNotFoundException {
        HttpSession session = request.getSession();
        String teacherID = (String) session.getAttribute("ID");
        
        try {
            int classID = Integer.parseInt(request.getParameter("classID"));
            int subjectID = Integer.parseInt(request.getParameter("subjectID"));
            LocalDate date = LocalDate.parse(request.getParameter("date"));

            Exam newExam = new Exam();
            newExam.setClassID(classID);
            newExam.setSubjectID(subjectID);
            newExam.setDate(date);
            newExam.setTeacherID(teacherID);

            Exam addedExam = examDao.addExam(newExam);
            if (addedExam != null) {
                session.setAttribute("message", "Exam added successfully");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Failed to add exam");
                session.setAttribute("messageType", "danger");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("message", "Invalid input format");
            session.setAttribute("messageType", "danger");
        }
    }


    private void handleUpdateExam(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ClassNotFoundException {
        HttpSession session = request.getSession();
        
        try {
            int examID = Integer.parseInt(request.getParameter("examID"));
            LocalDate newDate = LocalDate.parse(request.getParameter("newDate"));

            Exam updatedExam = new Exam();
            updatedExam.setExamID(examID);
            updatedExam.setDate(newDate);

            if (examDao.updateExam(updatedExam)) {
                session.setAttribute("message", "Exam updated successfully");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Failed to update exam");
                session.setAttribute("messageType", "danger");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("message", "Invalid input format");
            session.setAttribute("messageType", "danger");
        }
    }
    
    

    private void handleDeleteExam(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ClassNotFoundException {
        HttpSession session = request.getSession();
        
        try {
            int examID = Integer.parseInt(request.getParameter("examID"));
            if (examDao.deleteExam(examID)) {
                session.setAttribute("message", "Exam deleted successfully");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Failed to delete exam");
                session.setAttribute("messageType", "danger");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("message", "Invalid exam ID");
            session.setAttribute("messageType", "danger");
        }
    }

    private void sendJsonError(HttpServletResponse response, String message) throws IOException {
        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        JsonResponse errorResponse = new JsonResponse(false, message);
        response.getWriter().print(gson.toJson(errorResponse));
    }
    private static class JsonResponse {
        boolean success;
        String error;
        Exam exam;

        public JsonResponse(boolean success, String message) {
            this.success = success;
            if (success) this.error = null;
            else this.error = message;
        }

        public JsonResponse(boolean success, String message, Exam exam) {
            this(success, message);
            this.exam = exam;
        }
    }
    
}