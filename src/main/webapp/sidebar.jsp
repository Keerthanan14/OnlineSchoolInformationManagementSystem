<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
  <%-- Add session validation at the top --%>
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<% 
    String role = (String) session.getAttribute("role");
    String img = (String) session.getAttribute("img");
    String username = (String) session.getAttribute("username");
    String name = (String) session.getAttribute("name");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- FontAwesome (for icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link rel="stylesheet" href="css/sidbar.css">

</head>
<body>

    <!-- Hamburger Button -->
    <div id="sidebarToggle" aria-expanded="false" aria-controls="sidebar">
        <i class="fas fa-bars"></i>
    </div>

    <!-- Sidebar -->
   <div id="sidebar" class="active"aria-label="Main navigation" role="navigation">
        <!-- Profile Section -->
        <div class="profile-section">
           
           
            <img id="profilePhoto" src="<%= (img != null) ? img : "img/User.jpg" %>" alt="Profile Photo">
            <p class="text-white"><%=name%></p> 
            <p class="text-white"><%=username%></p> 
        </div>
        
        <!-- Sidebar Menu -->
        <h2 class="dashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</h2>
        <ul>
        <% if("admin".equalsIgnoreCase(role)) { %>
			   <li><a href="manageUser"><i class="fas fa-users"></i> Manage User</a></li>
			    
			    <li><a href="addTeacher"><i class="fas fa-users"></i> Add Teacher</a></li>
		<% } %>
			
		<% if("teacher".equalsIgnoreCase(role)) { %>
			    <li><a href="manageClass"><i class="fas fa-chalkboard"></i> Manage Class</a></li>
			    <li><a href="attendance"><i class="fa-user-check"></i> Attendance</a></li>
			    <li><a href="students"><i class="fas fa-users"></i> Students</a></li>
			    <li><a href="manageExam"><i class="fas fa-file-alt"></i> Manage Exam</a></li>
	
		<% } %>
			
		<% if("student".equalsIgnoreCase(role)) { %>
			    <li><a href="StudentProfileServlet"><i class="fas fa-book"></i> Profile</a></li>
		<% } %>
			
	
			
		<% if("librarian".equalsIgnoreCase(role)) { %>
			    <li>
                    <button class="dropdown-btn"><i class="fas fa-book"></i> Manage Books <i class="fas fa-caret-down"></i></button>
                    <div class="dropdown-container">
                        <a href="addBook.jsp"><i class="fas fa-plus-circle"></i> Add Book</a>
                        <a href="bookServlet"><i class="fas fa-list"></i> View Books</a>
                    </div>
                </li>
		<% } %>
			<li><a href="logout.jsp" class="logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </div>
    
    <!-- Bootstrap 5 JS -->
	<script>
			document.addEventListener("DOMContentLoaded", function () {
		    	
		        var userRole = '<%= role %>'; 
		
		        // Get all menu items
		        var menuItems = document.querySelectorAll("#sidebar ul li a");
		
		        // Hide menu items based on role
		        menuItems.forEach(item => {
		            var itemRole = item.getAttribute("data-role");
		            if (itemRole && !itemRole.includes(userRole.toLowerCase())) {
		                item.parentElement.style.display = "none";
		            }
		        });
		    });zz
	</script>
	<script src="js/sidebar.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 