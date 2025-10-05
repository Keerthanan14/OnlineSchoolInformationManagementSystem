<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        .navbar {
            background-color: #f8f9fa;
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .container {
            display: flex;
            flex: 1;
        }
        .sidebar {
            width: 250px;
            background-color: #e9ecef;
            padding: 15px;
            border-right: 1px solid #ddd;
        }
        .content {
            flex: 1;
            padding: 20px;
            max-width: 600px;
            margin: 0 auto;
        }
        h1 {
            margin-bottom: 20px;
        }
        .details p {
            margin: 10px 0;
        }
        label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
        }
        span {
            width: 300px;
            display: inline-block;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .error {
            color: red;
            margin-bottom: 15px;
        }
        .buttons {
            margin-top: 20px;
        }
        .buttons input {
            padding: 8px 15px;
            margin-right: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .buttons input[type="button"] {
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <jsp:include page="navbar.jsp" />
    </div>
    <div class="container">
        <div class="sidebar">
            <jsp:include page="sidebar.jsp" />
        </div>
        <div class="content">
            <h1>Personal Details</h1>
            <c:if test="${not empty error}">
                <p class="error">${error}</p>
            </c:if>
            <div class="details">
                <c:if test="${not empty staff}">
                    <p><label>Staff ID:</label><span>${staff.staffID != null ? staff.staffID : 'Not available'}</span></p>
                    <p><label>Name:</label><span>${staff.firstName != null ? staff.firstName : ''} ${staff.lastName != null ? staff.lastName : ''}</span></p>
                    <p><label>Email:</label><span>${staff.email != null ? staff.email : 'Not provided'}</span></p>
                    <p><label>Date of Birth:</label><span>${staff.dob != null ? staff.dob : 'Not provided'}</span></p>
                    <p><label>NIC:</label><span>${staff.nic != null ? staff.nic : 'Not provided'}</span></p>
                    <p><label>Join Date:</label><span>${staff.joinDate != null ? staff.joinDate : 'Not provided'}</span></p>
                    <p><label>Phone:</label><span>${staff.phone != null ? staff.phone : 'Not provided'}</span></p>
                    <p><label>Gender:</label><span>${staff.gender != null ? staff.gender : 'Not provided'}</span></p>
                    <p><label>Address:</label><span>${staff.address != null ? staff.address : 'Not provided'}</span></p>
                    <p><label>Salary:</label><span>${staff.salary != null ? staff.salary : 'Not provided'}</span></p>
                    <p><label>Role:</label><span>${sessionScope.role != null ? sessionScope.role : 'Not provided'}</span></p>
                </c:if>
            </div>
            <div class="buttons">
                <input type="button" value="Edit Profile" onclick="window.location.href='editProfile?staffId=${staff.staffID}'">
                <input type="button" value="Back to Home" onclick="window.location.href='home.jsp'">
            </div>
            <c:if test="${not empty assignedClasses}">
                <h3>Assigned Classes</h3>
                <ul>
                    <c:forEach var="schoolClass" items="${assignedClasses}">
                        <li>${schoolClass.grade} ${schoolClass.division}</li>
                    </c:forEach>
                </ul>
            </c:if>
        </div>
    </div>
    <jsp:include page="footer.jsp" />
</body>
</html>