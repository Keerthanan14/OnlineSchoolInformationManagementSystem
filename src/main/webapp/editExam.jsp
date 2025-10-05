<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Exam</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>Edit Exam</h2>

        <!-- Fetch the exam details -->
        <c:set var="examID" value="${param.examID}" />
        <c:forEach var="exam" items="${examList}">
            <c:if test="${exam.examID == examID}">
                <!-- Edit Exam Form -->
                <form action="manageExam" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="examID" value="${exam.examID}">
                    <div class="form-group">
                        <label for="classID">Class</label>
                        <select class="form-control" name="classID" required>
                            <option value="" disabled>Select Class</option>
                            <c:forEach var="cls" items="${classList}">
                                <option value="${cls.classID}" ${cls.classID == exam.classID ? 'selected' : ''}>${cls.grade} - ${cls.division}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="subjectID">Subject</label>
                        <select class="form-control" name="subjectID" required>
                            <option value="" disabled>Select Subject</option>
                            <c:forEach var="subject" items="${subjectList}">
                                <option value="${subject.subjectID}" ${subject.subjectID == exam.subjectID ? 'selected' : ''}>${subject.subjectName}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="semester">Semester</label>
                        <select class="form-control" name="semester" required>
                            <option value="" disabled>Select Semester</option>
                            <c:forEach var="semester" items="${semesterList}">
                                <option value="${semester.semester}" ${semester.semester == exam.semester ? 'selected' : ''}>${semester.semester}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-primary">Update Exam</button>
                </form>
            </c:if>
        </c:forEach>

    </div>

    <!-- Bootstrap JS (optional, but recommended for form actions) -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
