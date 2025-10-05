<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />

<div class="container content" style="margin-top: 100px;">
    <h2 class="text-center">Edit Class</h2>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>
    <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
    </c:if>

    <c:if test="${empty schoolClass}">
        <p>Class not found.</p>
        <a href="${pageContext.request.contextPath}/manageClass" class="btn btn-secondary mt-3">Back to Manage Classes</a>
    </c:if>
    <c:if test="${not empty schoolClass}">
        <form action="${pageContext.request.contextPath}/manageClass" method="post" class="mt-4">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="classID" value="${schoolClass.classID}">
            <div class="mb-3">
                <label for="grade" class="form-label">Grade</label>
                <select id="grade" name="grade" class="form-control" required>
                    <option value="">Select Grade</option>
                    <option value="12" ${schoolClass.grade == 12 ? 'selected' : ''}>Grade 12</option>
                    <option value="13" ${schoolClass.grade == 13 ? 'selected' : ''}>Grade 13</option>
                    <!-- Add more grades as needed -->
                </select>
            </div>
            <div class="mb-3">
                <label for="division" class="form-label">Division</label>
                <input type="text" id="division" name="division" class="form-control" value="${schoolClass.division}" placeholder="e.g., M1, B1" required>
            </div>
            <button type="submit" class="btn btn-primary d-block mx-auto">Update Class</button>
        </form>
    </c:if>

    <a href="${pageContext.request.contextPath}/manageClass" class="btn btn-secondary mt-3">Back to Manage Classes</a>
</div>

<div style="margin-bottom: 50px;"></div>
<jsp:include page="footer.jsp" />