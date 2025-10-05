package controller;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


import dao.StudentDao;
import dao.SubjectTeacherDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.ClassInfo;
import model.StudentReport;

@WebServlet("/students")
public class StudentsServlet extends HttpServlet  {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String teacherID = (String) request.getSession().getAttribute("ID");
        
        if (teacherID == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {

            StudentDao studentDao = new StudentDao();
            SubjectTeacherDao teacherDao = new SubjectTeacherDao();
            
            // Find  classes where the teacher teaches 
            List<ClassInfo> classDetails = safeList(teacherDao.getClasses(teacherID));
            
           // Use a HashMap to ensure unique class entries
            Map<Integer, ClassInfo> uniqueClasses = new HashMap<>();
            for (ClassInfo classInfo : classDetails) {
                uniqueClasses.put(classInfo.getClassID(), classInfo); // Prevents duplicates
            }

            if (classDetails != null) {
                
            	List<Map<String, Object>> ClassDataList = new ArrayList<>();
                for (ClassInfo classInfo : uniqueClasses.values()) {
                    int classID = classInfo.getClassID();
                    int subjectID = 1;
               
                    // Fetch details for each unique class
                    List<StudentReport> students = safeList(studentDao.getStudentsDetails( classID, subjectID));

                    // Store data in a Map
                    Map<String, Object> classData = new HashMap<>();
                    classData.put("classInfo", classInfo);
                    classData.put("students", students);
                    ClassDataList.add(classData);
                }

                 request.setAttribute("Classes", safeList(ClassDataList));
//                System.out.println("Class found size : " + ClassDataList.size()); // Log the count  
//                System.out.println("StudentReport: " + ClassDataList);  
                
                 
            } else {
                request.setAttribute("Classes", new ArrayList<>());
            }
            
     
            request.getRequestDispatcher("/students.jsp").forward(request, response);
            request.getRequestDispatcher("/studentDetails.jsp").forward(request, response);

        } catch (SQLException | ClassNotFoundException e) {
            handleError(response, e);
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
