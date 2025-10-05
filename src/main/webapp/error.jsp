<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<html>
<head>
    <title>Error</title>
    <style>
        .error-container {
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            border: 2px solid #ff4444;
            border-radius: 5px;
            background-color: #ffe6e6;
        }
        .error-message {
            color: #cc0000;
            font-size: 1.2em;
        }
        .home-link {
            display: block;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <h1>⚠️ Error Occurred</h1>
        
        <!-- Display error message from parameter -->
        <div class="error-message">
            ${not empty param.error ? param.error : 'An unknown error occurred'}
        </div>

        <!-- Optional: Display exception details (for debugging) -->
        <% if (exception != null) { %>
            <div style="margin-top: 20px; color: #666;">
                <h3>Technical Details:</h3>
                <pre><%= exception.getMessage() %></pre>
            </div>
        <% } %>

        <a href="login.jsp" class="home-link">← Return to Login Page</a>
    </div>
</body>
</html>