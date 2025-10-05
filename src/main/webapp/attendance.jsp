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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mark Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://kit.fontawesome.com/a076d05399.js"></script>
    <style>
    
    
        body {
            background-color: #f4f7fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding-top: 50px;
        }
       .content{
         display: flex;
         gap: 0.5rem;
         padding: 4rem 2rem;
        }

        .container {
            max-width: 900px;
            margin:  auto;
        }
        .card-header {
            background-color: #1E2A37;
            color: white;
            font-size: 1.5rem;
            text-align: center;
            padding: 15px;
            border-radius: 10px;
        }
        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
        }
        .avatar-container {
            display: flex;
            align-items: center;
        }
        .avatar-container .name {
            margin-left: 15px;
            font-weight: bold;
            font-size: 1.1rem;
        }
        .table th, .table td {
            vertical-align: middle;
        }
        .present-checkbox {
            transform: scale(1.5);
        }
        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
            cursor: pointer;
        }
        .form-control {
            max-width: 300px;
        }
        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #1E2A37;
            border: none;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }
        .btn-submit:hover {
            background: var(--primary-gradient);
        }
        .footer {
            background: #1E2A37;
            color: white;
            padding: 15px;
            text-align: center;
            margin-top: 30px;
            border-radius: 10px 10px 0 0;
        }
        .sticky-footer {
            position: fixed;
            bottom: 0;
            width: 100%;
            z-index: 10;
        }
        .header {
            background-color: #1E2A37;
            color: white;
            padding: 15px 0;
            margin-bottom: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .header h3 {
            font-size: 2rem;
            margin: 0;
        }
        .header p {
            font-size: 1rem;
            margin-top: 5px;
        }
        .input-date-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 30px;
        }
        .input-date-container label {
            margin-right: 15px;
            font-weight: bold;
            font-size: 1.2rem;
        }
        
    </style>
</head>
<body>



    
<div class="content ">
    <!-- Class List -->
    <jsp:include page="classList.jsp" />
    
	<div class="container ">
		
	    <!-- Header Section -->
	    <div class="header text-center">
	        <h3>📋 Daily Attendance</h3>
	        <p>Mark the attendance for today below.</p>
	    </div>
		 
		<%-- Message Display --%>
		<c:if test="${not empty success}">
		    <div class="alert alert-success">${success}</div>
		    <c:remove var="success" scope="session"/>
		</c:if>
		<c:if test="${not empty error}">
		    <div class="alert alert-danger">${error}</div>
		    <c:remove var="error" scope="session"/>
		</c:if>



	    <!-- Attendance Table -->
	    <form action="MarkAttendanceServlet" method="post">
			     <input type="hidden" name="classID" id="selectedClassID" value="${Classes[0].classInfo.classID}">
			     <input type="hidden" name="subjectID" id="selectedSubjectID" value="${Classes[0].classInfo.subjectID}">
			    <!-- Date Picker -->
			    <div class="input-date-container">
			        <label for="attendanceDate">Date:</label>
			        <input type="date" id="attendanceDate" name="attendanceDate" class="form-control" required>
			    </div>
			    
						<c:forEach items="${Classes}" var="classData" varStatus="loop">
						    <div id="class-${classData.classInfo.classID}" class="class-content" style="display: ${loop.first ? 'block' : 'none'}">
						        <div class="card shadow-sm mb-4">
						            <div class="card-header">
						                Students List - ${classData.classInfo.grade}-${classData.classInfo.division}
						            </div>
						                <table class="table table-bordered table-hover">
						                    <thead class="table-light text-center">
						                        <tr>
						                            <th>Photo</th>
						                            <th>Name</th>
						                            <th>ID</th>
						                            <th>Present</th>
						                        </tr>
						                    </thead>
						                    <tbody>
						                        <c:forEach var="student" items="${classData.students}">
						                            <tr class="text-center">
						                                <td>
						                                    <img src="${student.img}" alt="Photo" class="avatar">
						                                </td>
						                                <td>${student.firstName} ${student.lastName}</td>
						                                <td>${student.studentID != null ? student.studentID : 'N/A'}</td>
						                                <td>
						                                    <input type="checkbox" name="present" value="${student.studentID}" class="form-check-input present-checkbox">
						                                </td>
						                            </tr>
						                        </c:forEach>
						                    </tbody>
						                </table>
						           
						         </div>
						    </div>
						</c:forEach>
        			

	        <!-- Submit Button -->
	        <button type="submit" class="btn-submit">Submit Attendance</button>
	    </form>
	</div>
</div>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>




<script>
    window.onload = function() {
        const dateInput = document.getElementById('attendanceDate');
        const today = new Date();
        
        // Calculate valid dates
        const validDates = [
            new Date(today), // Today
            new Date(today.setDate(today.getDate() - 1)), // Yesterday
            new Date(today.setDate(today.getDate() - 1))  // Day before yesterday
        ].map(date => date.toISOString().split('T')[0]);

        // Set date input attributes
        dateInput.min = validDates[2];
        dateInput.max = validDates[0];
        dateInput.value = validDates[0];

        // Add date validation
        dateInput.addEventListener('change', function() {
            if (!validDates.includes(this.value)) {
                alert('Please select only today, yesterday, or the day before yesterday');
                this.value = validDates[0];
            }
        });

        // Add keyboard event prevention
        dateInput.addEventListener('keydown', function(e) {
            e.preventDefault();
        });
    };
</script>

</body>
</html>
