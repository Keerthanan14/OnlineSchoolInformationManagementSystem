<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="container content" style="margin-top: 100px;">
    <h2 class="text-center">User Details</h2>
    <c:if test="${not empty userDetails}">
        <table class="table">
            <tr>
                <th>User ID</th>
                <td>${userDetails.userID}</td>
            </tr>
            <tr>
                <th>ID</th>
                <td>${userDetails.id}</td>
            </tr>
            <tr>
                <th>Username</th>
                <td>${userDetails.username}</td>
            </tr>
            <tr>
                <th>Role</th>
                <td>${userDetails.role}</td>
            </tr>
            <tr>
                <th>Name</th>
                <td>${userDetails.name}</td>
            </tr>
            <tr>
                <th>Phone</th>
                <td>${userDetails.phone}</td>
            </tr>
            <tr>
                <th>Address</th>
                <td>${userDetails.address}</td>
            </tr>
            <tr>
                <th>Image</th>
                <td>
                    <c:choose>
                        <c:when test="${not empty userDetails.img}">
                            <img src="${userDetails.img}" alt="Profile" width="100">
                        </c:when>
                        <c:otherwise>
                            No Image
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
            <tr>
                <th>Created At</th>
                <td>${userDetails.createdAt}</td>
            </tr>
        </table>
    </c:if>
    <c:if test="${empty userDetails}">
        <p class="text-center">User details not found.</p>
    </c:if>
    <a href="${pageContext.request.contextPath}/manageUser" class="btn btn-primary mt-3">Back to Manage Users</a>
</div>

<div style="margin-bottom: 50px;"></div>
