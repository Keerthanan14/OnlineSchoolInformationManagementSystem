<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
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
        form p {
            margin: 10px 0;
        }
        label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
        }
        input[type="text"], input[type="date"], input[type="number"] {
            width: 300px;
            padding: 5px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        input[type="submit"], input[type="button"] {
            padding: 8px 15px;
            margin-right: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        input[type="submit"] {
            background-color: #28a745;
            color: white;
        }
        input[type="button"] {
            background-color: #dc3545;
            color: white;
        }
        .error {
            color: red;
            margin-bottom: 15px;
            display: none;
        }
    </style>
    <script>
        function validatePhone(input) {
            const phone = input.value.replace(/\D/g, ''); // Remove non-digits
            const errorMsg = input.nextElementSibling;
            if (phone.length === 10 && /^\d{10}$/.test(phone)) {
                errorMsg.style.display = 'none';
                input.setCustomValidity('');
            } else {
                errorMsg.style.display = 'block';
                input.setCustomValidity('Please enter a valid 10-digit phone number.');
            }
            input.value = phone; // Update input to only digits
        }
    </script>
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
            <h1>Edit Profile</h1>
            <c:if test="${not empty error}">
                <p class="error">${error}</p>
            </c:if>
            <form action="editProfile" method="post">
                <input type="hidden" name="staffId" value="${staff.staffID}">
                <p>
                    <label>First Name:</label>
                    <input type="text" name="firstName" value="${staff.firstName}" required>
                </p>
                <p>
                    <label>Last Name:</label>
                    <input type="text" name="lastName" value="${staff.lastName}" required>
                </p>
                <p>
                    <label>Date of Birth:</label>
                    <input type="date" name="dob" value="<c:if test='${not empty staff.dob}'>${staff.dob}</c:if>">
                </p>
                <p>
                    <label>NIC:</label>
                    <input type="text" name="nic" value="${staff.nic}">
                </p>
                <p>
                    <label>Join Date:</label>
                    <input type="date" name="joinDate" value="<c:if test='${not empty staff.joinDate}'>${staff.joinDate}</c:if>">
                </p>
                <p>
                    <label>Phone:</label>
                    <input type="text" name="phone" value="${staff.phone}" required pattern="^\d{10}$" maxlength="10" oninput="validatePhone(this)">
                    <span class="error">Please enter a valid 10-digit phone number.</span>
                </p>
                <p>
                    <label>Gender:</label>
                    <input type="text" name="gender" value="${staff.gender}" required>
                </p>
                <p>
                    <label>Address:</label>
                    <input type="text" name="address" value="${staff.address}" required>
                </p>
                <p>
                    <label>Salary:</label>
                    <input type="number" step="0.01" name="salary" value="${staff.salary}">
                </p>
                <input type="submit" value="Save Changes">
                <input type="button" value="Cancel" onclick="window.location.href='profile'">
            </form>
        </div>
    </div>
    <jsp:include page="footer.jsp" />
</body>
</html>