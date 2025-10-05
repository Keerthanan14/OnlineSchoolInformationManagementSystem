<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="dao.SchoolClassDao, model.ClassInfo, java.util.List, java.util.Map, java.util.ArrayList" %>
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />
<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%
    // Ensure Classes attribute is available
    List<Map<String, Object>> classes = null;
    Object attr = request.getAttribute("Classes");
    if (attr instanceof List) {
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> tempList = (List<Map<String, Object>>) attr;
        classes = tempList;
    }
    if (classes == null) {
        classes = new ArrayList<>();
        request.setAttribute("Classes", classes);
    }
%>

<div class="container content" style="margin-top: 100px;">
    <h2 class="text-center">Manage Classes</h2>
    <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>

    <c:if test="${sessionScope.role == 'admin'}">
        <a href="${pageContext.request.contextPath}/addClass" class="btn btn-primary mb-3">Add New Class</a>
    </c:if>

    <c:if test="${empty Classes}">
        <p>No classes found.</p>
    </c:if>
    <c:if test="${not empty Classes}">
        <table class="table">
            <thead>
                <tr>
                    <th class="text-center">Class ID</th>
                    <th class="text-center">Grade</th>
                    <th class="text-center">Division</th>
                    <th class="text-center">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="classData" items="${Classes}">
                    <c:set var="classInfo" value="${classData.classInfo}" />
                    <tr>
                        <td class="text-center">${classInfo.classID}</td>
                        <td class="text-center">${classInfo.grade}</td>
                        <td class="text-center">${classInfo.division}</td>
                        <td class="text-center">
                            <a href="${pageContext.request.contextPath}/manageClass?action=edit&classID=${classInfo.classID}" class="btn btn-warning btn-sm">Edit</a>
                            <form action="manageClass" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="classID" value="${classInfo.classID}">
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <a href="${pageContext.request.contextPath}/manageUser" class="btn btn-secondary mt-3">Back to Manage Users</a>
</div>

<div style="margin-bottom: 50px;"></div>
