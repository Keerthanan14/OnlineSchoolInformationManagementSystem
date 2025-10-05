package controller;

import dao.SchoolClassDao;
import dao.StudentDao;
import dao.SubjectDao;
import dao.SubjectTeacherDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.ClassInfo;
import model.SchoolClass;
import model.StudentInfo;
import model.Subject;
import model.SubjectTeacherInfo;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.*;

@WebServlet("/manageClass")
public class ManageClassServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String teacherID = (String) request.getSession().getAttribute("ID");
        if (teacherID == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            StudentDao studentDao = new StudentDao();
            SubjectDao subjectDao = new SubjectDao();
            SubjectTeacherDao teacherDao = new SubjectTeacherDao();

            // Find  classes where the teacher teaches 
            List<ClassInfo> classDetails = safeList(teacherDao.getClasses(teacherID));
             
            // Use a HashMap to ensure unique class entries
            Map<Integer, ClassInfo> uniqueClasses = new HashMap<>();
            for (ClassInfo classInfo : classDetails) {
                uniqueClasses.put(classInfo.getClassID(), classInfo); // Prevents duplicates
            }

            List<Map<String, Object>> ClassDataList = new ArrayList<>();
            for (ClassInfo classInfo : uniqueClasses.values()) {
                int classID = classInfo.getClassID();

               
                // Fetch details for each unique class
                List<StudentInfo> students = safeList(studentDao.getStudentsByClass(classID));
                int[] genderCount = studentDao.getGenderCount(classID);
                int monitorCount = studentDao.getMonitorCount(classID);
                List<Subject> subjects = safeList(subjectDao.getSubjectsByTeacherInClass(teacherID, classID));
                List<SubjectTeacherInfo> otherTeachers = safeList(teacherDao.getTeachersByClass(classID));

                // Store data in a Map
                Map<String, Object> classData = new HashMap<>();
                classData.put("classInfo", classInfo);
                classData.put("students", students);
                classData.put("genderCount", genderCount);
                classData.put("monitorCount", monitorCount);
                classData.put("subjects", subjects);
                classData.put("otherTeachers", otherTeachers);

                ClassDataList.add(classData);
            }
      
            // Store the details for  unique classes
            request.setAttribute("Classes", ClassDataList);

            // Forward to JSP
            request.getRequestDispatcher("/manageClass.jsp").forward(request, response);

        } catch (SQLException | ClassNotFoundException e) {
            handleError(response, e);
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");

        if (!"admin".equalsIgnoreCase(role)) {
            response.sendRedirect("manageClass?error=" + URLEncoder.encode("Unauthorized", "UTF-8"));
            return;
        }

        if ("delete".equals(action)) {
            try {
                int classID = Integer.parseInt(request.getParameter("classID"));
                SchoolClassDao classDao = new SchoolClassDao();
                if (classDao.deleteClass(classID)) {
                    response.sendRedirect("manageClass?success=" + URLEncoder.encode("Class deleted successfully", "UTF-8"));
                } else {
                    response.sendRedirect("manageClass?error=" + URLEncoder.encode("Failed to delete class", "UTF-8"));
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("manageClass?error=" + URLEncoder.encode("Invalid class ID", "UTF-8"));
            }
        } else if ("update".equals(action)) {
            try {
                int classID = Integer.parseInt(request.getParameter("classID"));
                int grade = Integer.parseInt(request.getParameter("grade"));
                String division = request.getParameter("division").trim();

                if (grade < 1 || division.isEmpty()) {
                    response.sendRedirect("manageClass?action=edit&classID=" + classID + "&error=" + URLEncoder.encode("Grade and division are required", "UTF-8"));
                    return;
                }

                SchoolClass updatedClass = new SchoolClass(classID, grade, division);
                SchoolClassDao classDao = new SchoolClassDao();
                if (classDao.updateClass(updatedClass)) {
                    response.sendRedirect("manageClass?success=" + URLEncoder.encode("Class updated successfully", "UTF-8"));
                } else {
                    response.sendRedirect("manageClass?action=edit&classID=" + classID + "&error=" + URLEncoder.encode("Failed to update class", "UTF-8"));
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("manageClass?error=" + URLEncoder.encode("Invalid class ID or grade", "UTF-8"));
            }
        }
    }

    private <T> List<T> safeList(List<T> list) {
        return list != null ? list : new ArrayList<>();
    }

    private void handleError(HttpServletResponse response, Exception e) throws IOException {
        e.printStackTrace();
        String errorMsg = URLEncoder.encode(e.getMessage(), "UTF-8");
        response.sendRedirect("error.jsp?error=" + errorMsg);
    }
}
