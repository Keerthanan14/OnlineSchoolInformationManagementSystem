<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - School Management System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- FontAwesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

    <!-- Custom CSS -->
    <style>
        /* Background Image with Overlay */
        body {
            background: url('img/login.jpg') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            margin: 0;
            position: relative;
        }

        /* Overlay Effect */
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1;
        }

        /* Centered Login Container */
        .login-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            position: relative;
            z-index: 2;
        }

        /* Glassmorphism Login Card */
        .login-card {
            width: 400px;
            padding: 30px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 15px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            text-align: center;
            
        }

        .login-card h3 {
            font-weight: bold;
            color: #fff;
            text-shadow: 1px 1px 10px rgba(0, 0, 0, 0.5);
        }

        .login-card p {
            color: #ddd;
        }

        /* Input Fields */
        .form-control {
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.4);
            transition: 0.3s;
        }

        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        .form-control:focus {
            background: rgba(255, 255, 255, 0.3);
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.5);
            border-color: #ffcc5c;
        }

        .btn-login {
            background: linear-gradient(to right, #1a1a2e, #25253a);
            border: none;
            color: white;
            font-weight: bold;
            transition: all 0.3s ease-in-out;
            border-radius: 8px;
            padding: 12px;
        }

        .btn-login:hover {
            background: linear-gradient(to right, #25253a, #1a1a2e);
            box-shadow: 0 0 10px rgba(26, 26, 46, 0.5);
            color: white;
        }

        /* Error Message */
        .alert {
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            text-align: center;
        }

        .alert-danger {
            background-color: rgba(255, 0, 0, 0.2);
            border: 1px solid rgba(255, 0, 0, 0.5);
            color: white;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .login-card {
                width: 90%;
                padding: 20px;
            }
        }

        /* Fade In Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.9);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }
    </style>
</head>
<body>

<!-- Login Section -->
<div class="login-container">
    <div class="login-card">
        <h3><i class="fas fa-user-lock"></i> Login</h3>
        <p>Enter your credentials to access your account</p>

        <!-- Error Message -->
        <%
            String error = request.getParameter("error");
            if (error != null) {
                String errorMessage = "";
                if (error.equals("invalidCredentials")) {
                    errorMessage = "Invalid username or password!";
                } else if (error.equals("serverError")) {
                    errorMessage = "An unexpected error occurred. Try again later.";
                } else if (error.equals("invalidRole")) {
                    errorMessage = "User role not recognized.";
                }
        %>
        <div class="alert alert-danger">
            <i class="fas fa-exclamation-triangle"></i> <%= errorMessage %>
        </div>
        <% } %>

        <form action="login" method="post">
            <!-- Username -->
            <div class="mb-3">
                <label class="form-label text-light"><i class="fas fa-user"></i> Username</label>
                <input type="text" name="username" class="form-control" placeholder="Enter username" required>
            </div>

            <!-- Password -->
            <div class="mb-3">
                <label class="form-label text-light"><i class="fas fa-lock"></i> Password</label>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>

            <!-- Login Button -->
            <button type="submit" class="btn btn-login w-100"><i class="fas fa-sign-in-alt"></i> Login</button>
        </form>

        <hr>

        <p class="forgot-password mt-3"><a href="#">Forgot Password?</a></p>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

