<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="navbar.jsp" />
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!-- Summary Cards (Clickable) -->
<div class="container" style="margin-top: 100px; margin-left: 280px;">
    <div class="row mb-4 justify-content-center">
        <div class="col-md-2">
            <a href="${pageContext.request.contextPath}/userDetails.jsp?role=student" class="card-link">
                <div class="card text-white" style="background-color: #007bff; cursor: pointer;">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Students</h5>
                        <p class="card-text">${studentCount}</p>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-2">
            <a href="${pageContext.request.contextPath}/userDetails.jsp?role=teacher" class="card-link">
                <div class="card text-white" style="background-color: #28a745; cursor: pointer;">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Staff</h5>
                        <p class="card-text">${staffCount}</p>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-2">
            <a href="${pageContext.request.contextPath}/userDetails.jsp?role=admin" class="card-link">
                <div class="card text-white" style="background-color: #ffc107; cursor: pointer;">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Admins</h5>
                        <p class="card-text">${adminCount}</p>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-2">
            <a href="${pageContext.request.contextPath}/userDetails.jsp?role=librarian" class="card-link">
                <div class="card text-white" style="background-color: #17a2b8; cursor: pointer;">
                    <div class="card-body text-center">
                        <h5 class="card-title">Total Librarians</h5>
                        <p class="card-text">${librarianCount}</p>
                    </div>
                </div>
            </a>
        </div>
    </div>
</div>

<jsp:include page="sidebar.jsp" />

<div class="container content">
    <h2 class="text-center">Manage Users</h2>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>
    <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
    </c:if>

    <!-- Add User Form 
    <h3 class="text-center" style="margin-top: 10px;">Add User</h3>
    <div class="row justify-content-center">
        <div class="col-md-8">
            <form action="manageUser" method="post">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label>ID</label>
                    <input type="text" name="id" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Role</label>
                    <select name="role" class="form-control" required>
                        <option value="student">Student</option>
                        <option value="teacher">Staff</option>
                        <option value="admin">Admin</option>
                        <option value="librarian">Librarian</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Image URL</label>
                    <input type="text" name="img" class="form-control">
                </div>
                <button type="submit" class="btn btn-primary d-block mx-auto">Add User</button>
            </form>
        </div>
    </div>

    <!-- Edit Modal -->
    <div class="modal" id="editModal" tabindex="-1" style="margin-top: 10px;">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Update User</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form action="manageUser" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" id="editUserId" name="userId">
                        <div class="form-group">
                            <label>ID</label>
                            <input type="text" id="editId" name="id" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Username</label>
                            <input type="text" id="editUsername" name="username" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Password</label>
                            <input type="password" id="editPassword" name="password" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Role</label>
                            <select id="editRole" name="role" class="form-control" required>
                                <option value="student">Student</option>
                                <option value="teacher">Staff</option>
                                <option value="admin">Admin</option>
                                <option value="librarian">Librarian</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Image URL</label>
                            <input type="text" id="editImg" name="img" class="form-control">
                        </div>
                        <button type="submit" class="btn btn-primary d-block mx-auto">Save Changes</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function editUser(userId, id, username, password, role, img) {
            $('#editUserId').val(userId);
            $('#editId').val(id);
            $('#editUsername').val(username);
            $('#editPassword').val(password);
            $('#editRole').val(role);
            $('#editImg').val(img);
            $('#editModal').modal('show');
        }
    </script>
</div>

<div style="margin-bottom: 50px;"></div>
