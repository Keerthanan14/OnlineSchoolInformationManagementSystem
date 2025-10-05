package controller;

import dao.SchoolClassDao;
import model.SchoolClass;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/addClass")
public class AddClassServlet extends HttpServlet {
    private SchoolClassDao classDao;

    @Override
    public void init() throws ServletException {
        super.init();
        classDao = new SchoolClassDao();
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
        request.getRequestDispatcher("/addClass.jsp").forward(request, response);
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

        int grade = Integer.parseInt(request.getParameter("grade"));
        String division = request.getParameter("division").trim();

        if (grade < 1 || division.isEmpty()) {
            response.sendRedirect("addClass.jsp?error=" + URLEncoder.encode("Grade and division are required", "UTF-8"));
            return;
        }

        SchoolClass newClass = new SchoolClass(0, grade, division);
        if (classDao.addClass(newClass)) {
            response.sendRedirect("manageClass?success=" + URLEncoder.encode("Class added successfully", "UTF-8"));
        } else {
            response.sendRedirect("addClass.jsp?error=" + URLEncoder.encode("Failed to add class", "UTF-8"));
        }
    }
}