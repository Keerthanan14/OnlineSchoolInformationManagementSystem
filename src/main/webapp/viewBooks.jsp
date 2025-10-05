<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Book" %>
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: url('img/login.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding-top: 80px;
            min-height: 100vh;
        }

        .main-content {
            margin-top: 20px;
            margin-left: 240px;
            padding: 40px;
            width: calc(100% - 240px);
            color: white;
        }

        .card-glass {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 15px;
            animation: slideIn 1s ease-in-out;
            box-shadow: 0 0 20px rgba(0,0,0,0.3);
            overflow-x: auto;
        }

        table {
            color: white;
            min-width: 1000px;
        }

        th {
            background-color: rgba(0, 0, 0, 0.6);
            position: sticky;
            top: 0;
        }

        tr:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        .book-img {
            max-width: 60px;
            max-height: 80px;
            object-fit: cover;
            border-radius: 4px;
        }

        .action-btns {
            white-space: nowrap;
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

<!-- Main Content -->
<div class="main-content">
    <div class="card-glass">
        <a href="home.jsp" class="btn btn-back"><i class="fas fa-arrow-left"></i> Back</a>
        <h2 class="mb-4"><i class="fas fa-book-open"></i> Book List</h2>

        <div class="table-responsive">
            <table class="table table-hover table-bordered align-middle">
                <thead>
                    <tr>
                        <th>Cover</th>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Author</th>
                        <th>ISBN</th>
                        <th>Year</th>
                        <th>Journal</th>
                        <th>Total</th>
                        <th>Available</th>
                        <th colspan="2">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Book> books = (List<Book>) request.getAttribute("bookList");
                        if (books != null && !books.isEmpty()) {
                            for (Book book : books) {
                    %>
                    <tr>
                        <!-- Book Cover -->
                        <td>
                            <% if (book.getImg() != null && !book.getImg().isEmpty()) { %>
                                <img src="uploads/<%= book.getImg() %>" class="book-img" alt="Book Cover">
                            <% } else { %>
                                <i class="fas fa-book fa-2x"></i>
                            <% } %>
                        </td>
                        
                        <!-- Update Form -->
                        <form action="bookServlet" method="post">
                            <td><%= book.getId() %>
                                <input type="hidden" name="id" value="<%= book.getId() %>">
                            </td>
                            <td><input type="text" name="title" value="<%= book.getTitle() %>" class="form-control form-control-sm" required></td>
                            <td><input type="text" name="author" value="<%= book.getAuthor() %>" class="form-control form-control-sm" required></td>
                            <td><input type="text" name="isbn" value="<%= book.getIsbn() %>" class="form-control form-control-sm" required></td>
                            <td><input type="number" name="publicationYear" value="<%= book.getPublicationYear() %>" class="form-control form-control-sm" required></td>
                            <td><input type="text" name="journal" value="<%= book.getJournal() %>" class="form-control form-control-sm" required></td>
                            <td><input type="number" name="totalCopies" value="<%= book.getTotalCopies() %>" class="form-control form-control-sm" required></td>
                            <td><input type="number" name="availableCopies" value="<%= book.getAvailableCopies() %>" class="form-control form-control-sm" required></td>
                            <td class="action-btns">
                                <input type="hidden" name="description" value="<%= book.getDescription() %>">
                                <input type="hidden" name="action" value="update">
                                <button type="submit" class="btn btn-sm btn-warning"><i class="fas fa-edit"></i></button>
                            </td>
                        </form>

                        <!-- Delete Form -->
                        <td class="action-btns">
                            <form action="bookServlet" method="post" onsubmit="return confirm('Are you sure you want to delete this book?');">
                                <input type="hidden" name="id" value="<%= book.getId() %>">
                                <input type="hidden" name="action" value="delete">
                                <button type="submit" class="btn btn-sm btn-danger"><i class="fas fa-trash-alt"></i></button>
                            </form>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="11" class="text-center">No books available.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>