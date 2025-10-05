<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="dao.StaffDao" %>
<%@ page import="model.SchoolClass" %>
<%@ page import="java.sql.SQLException" %>
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Teacher</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    .mt-4 {
    	width:50%;
    	margin:0 auto;
    }
    .mt-3{
   	  margin:0 auto;
   	  margin-left:300px;
    }
    </style>
</head>
<body>
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />

<div class="container content" style="margin-top: 100px;">
    <h2 class="text-center">Add New Teacher</h2>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>
    <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/addTeacher" method="post" class="mt-4" onsubmit="return validateForm()">
        <div class="mb-3">
            <label for="firstName" class="form-label">First Name</label>
            <input type="text" id="firstName" name="firstName" class="form-control" required>
        </div>
        <div class="mb-3">
            <label for="lastName" class="form-label">Last Name</label>
            <input type="text" id="lastName" name="lastName" class="form-control" required>
        </div>
        <div class="mb-3">
            <label for="dob" class="form-label">Date of Birth</label>
            <input type="date" id="dob" name="dob" class="form-control" required>
        </div>
        <div class="mb-3">
            <label for="nic" class="form-label">NIC</label>
            <input type="text" id="nic" name="nic" class="form-control" required>
        </div>
        <div class="mb-3">
            <label for="joinDate" class="form-label">Join Date</label>
            <input type="date" id="joinDate" name="joinDate" class="form-control" required>
        </div>
        <div class="mb-3">
            <label for="phone" class="form-label">Phone</label>
            <input type="text" id="phone" name="phone" class="form-control" pattern="[0-9]{10}" title="Phone number must be exactly 10 digits" oninput="validatePhone()">
            <small id="phoneError" class="form-text text-danger" style="display:none;">Phone number must be exactly 10 digits.</small>
        </div>
        <div class="mb-3">
            <label for="gender" class="form-label">Gender</label>
            <select id="gender" name="gender" class="form-control" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
            </select>
        </div>
        <div class="mb-3">
            <label for="address" class="form-label">Address</label>
            <textarea id="address" name="address" class="form-control" required></textarea>
        </div>
        <div class="mb-3">
            <label for="salary" class="form-label">Salary</label>
            <input type="number" id="salary" name="salary" class="form-control" step="0.01" min="0" required>
            <small class="form-text text-muted">Enter salary as a positive number (e.g., 50000.00)</small>
        </div>
        <div class="mb-3">
            <label for="classId" class="form-label">Assign as Class Teacher (Optional)</label>
            <select id="classId" name="classId" class="form-control">
                <option value="">None</option>
               
            </select>
        </div>
        <button type="submit" class="btn btn-primary d-block mx-auto">Add Teacher</button>
    </form>

    <a href="${pageContext.request.contextPath}/manageUser" class="btn btn-secondary mt-3">Back to Manage Users</a>
</div>

<div style="margin-bottom: 50px;"></div>


<script>
    function validatePhone() {
        const phoneInput = document.getElementById('phone');
        const phoneError = document.getElementById('phoneError');
        const phoneValue = phoneInput.value;

        if (phoneValue && !/^\d{10}$/.test(phoneValue)) {
            phoneError.style.display = 'block';
            phoneInput.setCustomValidity('Phone number must be exactly 10 digits');
        } else {
            phoneError.style.display = 'none';
            phoneInput.setCustomValidity('');
        }
    }

    function validateForm() {
        const phoneInput = document.getElementById('phone');
        const phoneValue = phoneInput.value;

        if (phoneValue && !/^\d{10}$/.test(phoneValue)) {
            document.getElementById('phoneError').style.display = 'block';
            phoneInput.setCustomValidity('Phone number must be exactly 10 digits');
            return false;
        }
        return true;
    }
</script>
</body>
</html>