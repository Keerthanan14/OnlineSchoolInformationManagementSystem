<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.StaffDetails" %>
<% 
    String role = (String) session.getAttribute("role");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Advanced Animated Navbar</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        /* Navbar Animation */
        body{
          margin:0;
          padding:0;
        }
        .navbar {
            transition: all 0.3s ease-in-out;
            background: linear-gradient(to right, #1a1a2e, #25253a);
            height:80px;
        }
        /* Navbar brand animation */
        .navbar-brand {
            font-size: 1.9rem;
            font-weight: bold;
            letter-spacing: 1px;
            opacity: 0;
            transform: translateY(-10px);
            animation: fadeIn 0.8s forwards ease-in-out;
        }

        @keyframes fadeIn {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Navbar item hover effect */
        .navbar-nav .nav-item {
            margin-left: 15px;
            transition: transform 0.2s ease-in-out;
        }

        /* Underline animation for menu items */
        .navbar-nav .nav-item .nav-link {
            position: relative;
            display: inline-block;
            padding-bottom: 5px;
            color: #fff;
        }

        .navbar-nav .nav-item .nav-link:before {
            content: "";
            position: absolute;
            width: 0;
            height: 2px;
            background-color: #fff;
            bottom: 0;
            left: 50%;
            transition: all 0.3s ease-in-out;
            transform: translateX(-50%);
        }

        .navbar-nav .nav-item .nav-link:hover:before {
            width: 100%;
        }

        /* Dropdown animation */
        .dropdown-menu {
            display: none;
            color: #fff;
            opacity: 0;
            transform: translateY(10px);
            transition: opacity 0.3s ease-in-out, transform 0.3s ease-in-out;
        }

        .nav-item.dropdown:hover .dropdown-menu {
            display: block;
            opacity: 1;
            background: linear-gradient(to right, #1a1a2e, #25253a);
            text-align:center;
            color:white;
            transform: translateY(0);
        }

        /* Navbar scroll effect */
        .navbar.scrolled {
            background-color: rgba(0, 0, 0, 0.9) !important;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
        }

        /* Additional styling for navbar toggle */
        .navbar-toggler-icon {
            background-color: #fff;
        }	
        /* Close button hover effect */
		.btn-close:hover {
		    filter: brightness(0) saturate(100%) invert(18%) sepia(93%) saturate(7486%) hue-rotate(356deg) brightness(99%) contrast(123%);
		}

        	
        
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
        <a class="navbar-brand" href="#">School Management</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item active">
                    <a class="nav-link" href="home.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="about.jsp">About</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="contact.jsp">Contact</a>
                </li>
               
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="fas fa-user-circle"></i> User
                    </a>
                    <ul class="dropdown-menu" aria-labelledby="userDropdown">
						<% if("admin".equalsIgnoreCase(role)) { %>
						       <li><a class="nav-link" href="profile" >Profile</a></li>
						 <% } %>
                        <li><a class="nav-link" href="logout.jsp">Logout</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>




<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Navbar scroll effect
    window.addEventListener("scroll", function () {
        let navbar = document.querySelector(".navbar");
        if (window.scrollY > 50) {
            navbar.classList.add("scrolled");
        } else {
            navbar.classList.remove("scrolled");
        }
    });
</script>
<script>
function toggleImageUpload() {
    hideForms();
    document.getElementById('imageUploadForm').style.display = 'block';
}

function togglePasswordChange() {
    hideForms();
    document.getElementById('passwordChangeForm').style.display = 'block';
}

function hideForms() {
    document.getElementById('imageUploadForm').style.display = 'none';
    document.getElementById('passwordChangeForm').style.display = 'none';
}

function showMessage(message, type = 'info') {
    const msgBox = document.getElementById('messageBox');
    msgBox.className = `alert alert-${type} text-center`;
    msgBox.textContent = message;
    msgBox.style.display = 'block';

    // Auto hide after 3 seconds
    setTimeout(() => {
        msgBox.style.display = 'none';
    }, 3000);
}

</script>

</body>
</html>

