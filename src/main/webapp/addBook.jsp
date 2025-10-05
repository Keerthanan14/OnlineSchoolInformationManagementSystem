<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Books</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: url('img/login.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding-top: 80px;
            position: relative;
            min-height: 100vh;
        }

        .sidebar {
            width: 220px;
            color: white;
            padding: 20px;
            height: calc(100vh - 80px);
            position: fixed;
            top: 80px;
            left: 0;
            background: linear-gradient(to right, #1a1a2e, #25253a);
            overflow-y: auto;
        }

        .sidebar h4 {
            margin-bottom: 30px;
        }

        .sidebar a {
            color: white;
            text-decoration: none;
            display: block;
            margin-bottom: 15px;
            font-size: 16px;
        }

        .sidebar a:hover {
            color: #ffc107;
        }

        .form-container {
            margin-left: 240px;
            margin-top: 80px;
            padding: 20px 50px 50px;
            display: flex;
            flex-wrap: wrap;
            gap: 40px;
            justify-content: center;
        }

        .form-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 15px;
            width: 100%;
            max-width: 600px;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
            animation: slideIn 1s ease-in-out;
        }

        .form-card h2 {
            text-align: center;
            color: white;
            margin-bottom: 25px;
        }

        label {
            color: white;
            font-weight: 500;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.4);
        }

        .form-control::placeholder {
            color: #ddd;
        }

        .btn-submit {
            color: white !important;
            background: linear-gradient(to right, #1a1a2e, #25253a);
            width: 100%;
            transition: all 0.3s;
        }

        .btn-submit:hover {
            color: white !important;
            background-color: #ffc107;
        }

        .btn-back {
            margin-bottom: 20px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.4);
        }

        .btn-back:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp" />

    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Forms -->
    <div class="form-container">
        
        <!-- Add Book -->
        <div class="form-card">
            <a href="bookServlet" class="btn btn-back"><i class="fas fa-arrow-left"></i> Back to Books</a>
            <h2>Add Book</h2>
            <form action="bookServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="add">
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Title</label>
                        <input type="text" name="title" class="form-control" required>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label>Author</label>
                        <input type="text" name="author" class="form-control" required>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>ISBN</label>
                        <input type="text" name="isbn" class="form-control" required>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label>Publication Year</label>
                        <input type="number" name="publicationYear" class="form-control" required min="1900" max="2099">
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Total Copies</label>
                        <input type="number" name="totalCopies" class="form-control" required min="1">
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label>Journal</label>
                        <input type="text" name="journal" class="form-control" required>
                    </div>
                </div>
                
                <div class="mb-3">
                    <label>Book Cover Image</label>
                    <input type="file" name="img" class="form-control">
                </div>
                
                <div class="mb-3">
                    <label>Description</label>
                    <textarea name="description" class="form-control" rows="3" required></textarea>
                </div>
                
                <button type="submit" class="btn btn-submit"><i class="fas fa-plus-circle"></i> Add Book</button>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>