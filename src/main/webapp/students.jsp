<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />

<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Students</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            padding: 30px;
            margin-top:80px;
        }
        .content {
            display: flex;
            gap: 1rem;
        }
        .container {
            max-width: 1200px;
        }
        .student-card {
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
            background-color: white;
            margin-bottom: 20px;
        }
        .student-card:hover {
            transform: translateY(-5px);
        }
        .student-img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 50%;
            border: 4px solid #fff;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.15);
            margin-top: 20px;
        }
        .info-block {
            padding: 20px;
        }
        .info-label {
            font-weight: bold;
            color: #555;
        }
        .badge-subject {
            background-color: #4e73df;
            color: white;
            margin: 2px;
            font-size: 13px;
        }
    </style>
    
</head>
<body>

<!-- Hidden inputs for JavaScript usage -->
<input type="hidden" id="selectedClassID" />
<input type="hidden" id="selectedSubjectID" />

<div class="content">
    <jsp:include page="classList.jsp" />

    <div class="container">
        <c:forEach var="classData" items="${Classes}" varStatus="loop">
        
		
        
            <div class="class-content" id="class-${classData.classInfo.classID}" style="${loop.first ? 'display:block;' : 'display:none;'}">
                <h4 class="mb-3">Class: ${classData.classInfo.grade}-${classData.classInfo.division}</h4>

                <div class="row">
                    <c:forEach var="student" items="${classData.students}">
                        <div class="col-md-3">
                        	<a href="#" class="open-student-modal" data-id="${student.studentID}" style="text-decoration: none; color: inherit;">

                            <div class="card student-card text-center">
                                <img src="${student.img}" alt="Student Photo" class="student-img mx-auto d-block" />
                                <div class="info-block text-start">
                                    <div class="info-item"><span class="info-label">ID:</span> ${student.studentID}</div>
                                    <div class="info-item"><span class="info-label">Name:</span> ${student.firstName} ${student.lastName}</div>
                                    <div class="info-item"><span class="info-label">Phone:</span> ${student.phone}</div>
                                    <div class="info-item"><span class="info-label">DOB:</span> ${student.dob}</div>
                                    <div class="info-item"><span class="info-label">Address:</span> ${student.address}</div> 
                                    
                                    <!-- Initialize attendance -->
		                            <c:set var="currentAttendance" value="0" />
		                            <c:if test="${not empty student.semester6Attendance}"><c:set var="currentAttendance" value="${student.semester6Attendance}" /></c:if>
		                            <c:if test="${not empty student.semester5Attendance}"><c:set var="currentAttendance" value="${student.semester5Attendance}" /></c:if>
		                            <c:if test="${not empty student.semester4Attendance}"><c:set var="currentAttendance" value="${student.semester4Attendance}" /></c:if>
		                            <c:if test="${not empty student.semester3Attendance}"><c:set var="currentAttendance" value="${student.semester3Attendance}" /></c:if>
		                            <c:if test="${not empty student.semester2Attendance}"><c:set var="currentAttendance" value="${student.semester2Attendance}" /></c:if>
		                            <c:if test="${not empty student.semester1Attendance}"><c:set var="currentAttendance" value="${student.semester1Attendance}" /></c:if>
		
		                            <!-- Attendance bar -->
		                            <div class="info-item">
		                                <span class="info-label">Attendance:</span>
		                                <div class="progress mt-2" style="height: 16px;">
		                                    <div class="progress-bar bg-success" role="progressbar"
		                                         style="width: ${currentAttendance}%"
		                                         aria-valuenow="${currentAttendance}" aria-valuemin="0" aria-valuemax="100">
		                                        ${currentAttendance}%
		                                    </div>
		                                </div>
		                            </div>
		
		                            <!-- Subjects -->
		                            <div class="info-item mt-3">
								    <span class="info-label">Subjects:</span><br>
								
								    <c:if test="${not empty student.subject1}">
								        <span class="badge badge-subject">
								            <c:choose>
								                <c:when test="${student.subject1 == 'Information and Communication Technology'}">ICT</c:when>
								                <c:otherwise>${student.subject1}</c:otherwise>
								            </c:choose>
								        </span>
								    </c:if>
								
								    <c:if test="${not empty student.subject2}">
								        <span class="badge badge-subject">
								            <c:choose>
								                <c:when test="${student.subject2 == 'Information and Communication Technology'}">ICT</c:when>
								                <c:otherwise>${student.subject2}</c:otherwise>
								            </c:choose>
								        </span>
								    </c:if>
								
								    <c:if test="${not empty student.subject3}">
								        <span class="badge badge-subject">
								            <c:choose>
								                <c:when test="${student.subject3 == 'Information and Communication Technology'}">ICT</c:when>
								                <c:otherwise>${student.subject3}</c:otherwise>
								            </c:choose>
								        </span>
								    </c:if>
								
								    <c:if test="${not empty student.subject4}">
								        <span class="badge badge-subject">
								            <c:choose>
								                <c:when test="${student.subject4 == 'Information and Communication Technology'}">ICT</c:when>
								                <c:otherwise>${student.subject4}</c:otherwise>
								            </c:choose>
								        </span>
								    </c:if>
								</div>
                                    
                                    
                                </div>
                                
                            </div>
                        	</a>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
<!-- Student Detail Modal -->
<div class="modal fade" id="studentDetailModal" tabindex="-1" aria-labelledby="studentDetailModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="studentDetailModalLabel">Student Details</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body" id="studentModalBody">
       
      </div>
    </div>
  </div>
</div>

 <jsp:include page="studentDetails.jsp"/>