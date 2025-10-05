<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Classes Management</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    /* Custom Styles */
    .classManagement {
      display: flex;
      gap: 20px;
      margin: 20px;
    }
    
    .classList {
      width: 25%;
      border-right: 1px solid #ddd;
      padding-right: 20px;
    }
    
    .classDetails {
      width: 45%;
    }
    
    .studentDetails {
      width: 30%;
    }
    
    .classList ul {
      list-style-type: none;
      padding: 0;
    }
    
    .classList h4 {
      text-align: center;
    }
    
    .classList li {
      cursor: pointer;
      padding: 8px;
      margin-bottom: 5px;
      border-radius: 5px;
    }
    
    .classList li:hover {
      background-color: #f0f0f0;
    }
    
    .studentDetails table {
      width: 100%;
    }
    
    .subject-list {
      list-style: none;
      padding-left: 0;
    }
  </style>
</head>
<body>

<div class="classManagement">
  <!-- Class List Section -->
  <div class="classList">
    <h4>Class List</h4>
    <ul>
      <h5>Available Classes</h5>
      <c:forEach items="${classes}" var="cls">
        <li onclick="location.href='classDetails?grade=${cls.gradeID}'">
          Grade ${cls.gradeID}
        </li>
      </c:forEach>
    </ul>
  </div>

  <!-- Class Details Section -->
  <div class="classDetails">
    <h4>Class Details</h4>
    <c:choose>
      <c:when test="${not empty clasz}">
        <div class="card">
          <div class="card-body">
            <h5 class="card-title">Grade ${clasz.gradeID}</h5>
            <div class="row mb-3">
              <div class="col-md-6">
                <p class="mb-1"><strong>Class Teacher:</strong></p>
                <p>${classTeacher.firstName} ${classTeacher.lastName}</p>
              </div>
              <div class="col-md-6">
                <p class="mb-1"><strong>Total Students:</strong></p>
                <p>${students.size()}</p>
              </div>
            </div>
            
            <div class="row mb-3">
              <div class="col-md-6">
                <p class="mb-1"><strong>Boy Monitor:</strong></p>
                <p>${not empty class.boyMonitorID ? class.boyMonitorID : 'N/A'}</p>
              </div>
              <div class="col-md-6">
                <p class="mb-1"><strong>Girl Monitor:</strong></p>
                <p>${not empty class.girlMonitorID ? class.girlMonitorID : 'N/A'}</p>
              </div>
            </div>

            <h6>Subjects</h6>
            <ul class="subject-list">
              <c:forEach items="${subjects}" var="subject">
                <li>
                  <strong>${subject.subjectName}</strong> - 
                  Teacher ID: ${subject.teacherID}
                </li>
              </c:forEach>
            </ul>
          </div>
        </div>
      </c:when>
      <c:otherwise>
        <div class="alert alert-info">
          Select a class from the list to view details
        </div>
      </c:otherwise>
    </c:choose>
  </div>

  <!-- Student Details Section -->
  <div class="studentDetails">
    <h4>Students</h4>
    <c:choose>
      <c:when test="${not empty students}">
        <div class="table-responsive">
          <table class="table table-hover">
            <thead class="table-light">
              <tr>
                <th>Enrollment</th>
                <th>First Name</th>
                <th>Last Name</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${students}" var="student">
                <tr data-email="${student.email}" 
                    data-phone="${student.phone}"
                    data-address="${student.address}">
                  <td>${student.enrollment}</td>
                  <td>${student.firstName}</td>
                  <td>${student.lastName}</td>
                  <td>
                    <button class="btn btn-sm btn-primary view-btn" 
                            data-bs-toggle="modal" 
                            data-bs-target="#studentDetailsModal">
                      View
                    </button>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:when>
      <c:otherwise>
        <div class="alert alert-warning">
          No students found for this class
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<!-- Student Details Modal -->
<div class="modal fade" id="studentDetailsModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Student Details</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <dl class="row">
          <dt class="col-sm-4">Enrollment ID:</dt>
          <dd class="col-sm-8" id="modalEnrollment"></dd>

          <dt class="col-sm-4">Name:</dt>
          <dd class="col-sm-8" id="modalName"></dd>

          <dt class="col-sm-4">Email:</dt>
          <dd class="col-sm-8" id="modalEmail"></dd>

          <dt class="col-sm-4">Phone:</dt>
          <dd class="col-sm-8" id="modalPhone"></dd>

          <dt class="col-sm-4">Address:</dt>
          <dd class="col-sm-8" id="modalAddress"></dd>
        </dl>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
  // Handle student view button clicks
  document.querySelectorAll('.view-btn').forEach(button => {
    button.addEventListener('click', function() {
      const row = this.closest('tr');
      document.getElementById('modalEnrollment').textContent = row.cells[0].textContent;
      document.getElementById('modalName').textContent = 
        `${row.cells[1].textContent} ${row.cells[2].textContent}`;
      document.getElementById('modalEmail').textContent = row.dataset.email;
      document.getElementById('modalPhone').textContent = row.dataset.phone;
      document.getElementById('modalAddress').textContent = row.dataset.address;
    });
  });
});
</script>
</body>
</html>