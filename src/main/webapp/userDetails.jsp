<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="dao.UserDao, model.User, java.util.List, java.util.ArrayList, java.sql.SQLException" %>
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%
    String role = request.getParameter("role");
    String search = request.getParameter("search");
    System.out.println("userDetails.jsp - Role Parameter: " + role); // Debug
    System.out.println("userDetails.jsp - Search Parameter: " + search); // Debug
    List<User> users = new ArrayList<>(); // Initialize as empty list
    if (role == null || role.trim().isEmpty()) {
        request.setAttribute("error", "Role parameter is missing or empty.");
    } else {
        try {
            System.out.println("userDetails.jsp - Creating UserDao");
            UserDao<User> userDao = new UserDao<>();
            System.out.println("userDetails.jsp - Fetching users for role: " + role);
            if (search != null && !search.trim().isEmpty()) {
                System.out.println("userDetails.jsp - Entering search block, search: " + search);
                users = userDao.searchUsersByRoleAndTerm(role, search);
                System.out.println("userDetails.jsp - Users fetched by search: " + users.size());
            } else {
                System.out.println("userDetails.jsp - Entering default block, search is empty or null");
                users = userDao.getUsersByRole(role);
                System.out.println("userDetails.jsp - Users fetched: " + users.size());
            }
            request.setAttribute("users", users);
            request.setAttribute("role", role);
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
            System.err.println("SQLException in userDetails.jsp: " + e.getMessage());
            e.printStackTrace();
            users = new ArrayList<>();
        } catch (ClassNotFoundException e) {
            request.setAttribute("error", "Driver not found: " + e.getMessage());
            System.err.println("ClassNotFoundException in userDetails.jsp: " + e.getMessage());
            e.printStackTrace();
            users = new ArrayList<>();
        } catch (Exception e) {
            request.setAttribute("error", "Unexpected error: " + e.getMessage());
            System.err.println("Unexpected error in userDetails.jsp: " + e.getMessage());
            e.printStackTrace();
            users = new ArrayList<>();
        }
    }
    request.setAttribute("users", users); // Set attribute after all logic
%>

<div class="container content" style="margin-top: 100px;">
    <h2 class="text-center">User Details - <%= role != null ? role : "Unknown" %></h2>
    <p>Debug: Role Parameter = <%= role != null ? role : "Not Provided" %></p>
    <p>Debug: Search Parameter = <%= search != null ? search : "Not Provided" %></p>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <!-- Search Form -->
    <div class="row mb-3">
        <div class="col-md-6">
            <form action="${pageContext.request.contextPath}/userDetails.jsp" method="get" class="input-group">
                <input type="hidden" name="role" value="${role}">
                <input type="text" name="search" class="form-control" placeholder="Search by ID or Username" value="${search}">
                <button type="submit" class="btn btn-primary">Search</button>
            </form>
        </div>
    </div>

    <c:if test="${empty users}">
        <p>No users found for role: ${role}</p>
    </c:if>
    <c:if test="${not empty users}">
        <table class="table">
            <thead>
                <tr>
                    <th class="text-center">ID</th>
                    <th class="text-center">Username</th>
                    <th class="text-center">Role</th>
                    <th class="text-center">Image</th>
                    <th class="text-center">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td class="text-center">${user.ID}</td>
                        <td class="text-center">${user.username}</td>
                        <td class="text-center">${user.role}</td>
                        <td class="text-center">
                            <c:choose>
                                <c:when test="${not empty user.img}">
                                    <img src="${user.img}" alt="Profile" width="50">
                                </c:when>
                                <c:otherwise>
                                    No Image
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <a href="${pageContext.request.contextPath}/User?userId=${user.userID}" class="btn btn-info btn-sm">View Details</a>
                            <button class="btn btn-warning btn-sm" onclick="editUser('${user.userID}', '${user.ID}', '${user.username}', '${user.password}', '${user.role}', '${user.img}')">Update</button>
                            <form action="manageUser" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="userId" value="${user.userID}">
                                <input type="hidden" name="role" value="${role}">
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>
    <a href="${pageContext.request.contextPath}/manageUser" class="btn btn-primary mt-3">Back to Manage Users</a>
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

<div style="margin-bottom: 50px;"></div>

