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
    <h2 class="text-center">Add New Class</h2>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>
    <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/addClass" method="post" class="mt-4">
        <div class="mb-3">
            <label for="grade" class="form-label">Grade</label>
            <select id="grade" name="grade" class="form-control" required>
                <option value="">Select Grade</option>
                <option value="12">Grade 6</option>
                <option value="13">Grade 7</option>
                <option value="12">Grade 8</option>
                <option value="13">Grade 9</option>
                <option value="12">Grade 10</option>
                <option value="13">Grade 11</option>
                <option value="12">Grade 12</option>
                <option value="13">Grade 13</option>
            </select>
        </div>
        <div class="mb-3">
            <label for="division" class="form-label">Division</label>
            <input type="text" id="division" name="division" class="form-control" placeholder="e.g., M1, B1" required>
        </div>
        <button type="submit" class="btn btn-primary d-block mx-auto">Add Class</button>
    </form>

    <a href="${pageContext.request.contextPath}/manageClass" class="btn btn-secondary mt-3">Back to Manage Classes</a>
</div>

<div style="margin-bottom: 50px;"></div>
