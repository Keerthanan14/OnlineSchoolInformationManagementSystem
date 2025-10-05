<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<% 
    if(session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Classes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
    :root {
        --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --secondary-gradient: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
        --monitor-gradient: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        --shadow-sm: 0 2px 8px rgba(0,0,0,0.08);
        --shadow-md: 0 4px 12px rgba(0,0,0,0.12);
        --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    body {
        background: #f8f9fa;
        font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        overflow-x: hidden;
    }

    .class-container {
        display: flex;
        gap: 2rem;
        padding: 2rem 0;
    }

    .class-list {
        flex: 1;
        max-width: 280px;
        position: sticky;
        top: 120px;
        height: fit-content;
    }

    .class-item {
        cursor: pointer;
        transition: var(--transition);
        border: none;
        border-radius: 12px;
        padding: 1.25rem;
        margin-bottom: 0.75rem;
        background: white;
        box-shadow: var(--shadow-sm);
    }

    .class-item.active {
        background: var(--primary-gradient);
        color: white;
        transform: translateX(8px);
        box-shadow: var(--shadow-md);
    }

    .class-item h5 {
        font-weight: 600;
        margin-bottom: 0.5rem;
    }

    .class-item small {
        opacity: 0.8;
        font-size: 0.85em;
    }

    .class-details {
        flex: 2;
        min-width: 0;
    }

    .card {
        border: none;
        border-radius: 16px;
        box-shadow: var(--shadow-md);
        transition: var(--transition);
        overflow: hidden;
    }

    .card:hover {
        transform: translateY(-2px);
    }

    .card-title {
        font-weight: 700;
        color: #2d3748;
        display: flex;
        align-items: center;
        gap: 0.75rem;
    }

    .card-title i {
        font-size: 1.2em;
    }

    .nav-tabs {
        border-bottom: 2px solid #e2e8f0;
        gap: 1rem;
    }

    .nav-link {
        border: none !important;
        border-radius: 8px 8px 0 0;
        font-weight: 500;
        color: #4a5568;
        padding: 0.75rem 1.5rem;
        transition: var(--transition);
    }

    .nav-link.active {
        background: var(--primary-gradient);
        color: white !important;
        position: relative;
    }

    .nav-link.active:after {
        content: '';
        position: absolute;
        bottom: -2px;
        left: 0;
        right: 0;
        height: 2px;
        background: var(--primary-gradient);
    }

    .student-list {
        column-count: 2;
        column-gap: 2rem;
    }

    .student-list > div {
        break-inside: avoid;
        margin-bottom: 1.5rem;
    }

    .student-list h5 {
        color: #4a5568;
        padding-bottom: 0.5rem;
        border-bottom: 2px solid #e2e8f0;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .student-list .d-flex {
        padding: 0.75rem;
        border-radius: 8px;
        transition: var(--transition);
        background: white;
        box-shadow: var(--shadow-sm);
        margin-bottom: 0.75rem;
    }

    .student-list .d-flex:hover {
        transform: translateX(4px);
        box-shadow: var(--shadow-md);
    }

    .gender-badge {
        padding: 0.35em 0.7em;
        border-radius: 6px;
        font-weight: 500;
        display: inline-flex;
        align-items: center;
        gap: 0.5rem;
        background: var(--primary-gradient);
        color: white;
    }

    .monitor-section {
        background: var(--monitor-gradient);
        color: white;
        border-radius: 12px;
        padding: 1.5rem;
        box-shadow: var(--shadow-md);
    }

    .monitor-section h6 {
        font-weight: 600;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .monitor-section h6 i {
        font-size: 1.1em;
    }

    .monitor-display {
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(8px);
        border-radius: 8px;
        padding: 1rem;
    }

    .monitor-select-container select {
        background: rgba(255,255,255,0.9);
        border: none;
        border-radius: 8px;
        padding: 0.75rem;
        box-shadow: var(--shadow-sm);
    }

    @media (max-width: 992px) {
        .class-container {
            flex-direction: column;
        }
        
        .class-list {
            max-width: 100%;
            position: static;
        }
        
        .student-list {
            column-count: 1;
        }
    }
    .content{
     transition: left 0.3s ease-in-out;
    }
</style>


    <!-- jQuery FIRST -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <!-- Then Bootstrap -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
</head>
<body>
<br>
<div class="container-fluid class-container content">


    <!-- Class List -->
    <div class="class-list">
        <div class="list-group">
            <c:if test="${not empty clazz}">
                <div class="list-group-item class-item active" 
                     data-classid="${clazz.classID}">
                    <h5>${clazz.grade}-${clazz.division} (Your Class)</h5>
                    <small>${students.size()} students</small>
                </div>
                <hr>
            </c:if>
            
            <c:forEach items="${otherClasses}" var="classData">
                <div class="list-group-item class-item" 
                     data-classid="${classData.classInfo.classID}">
                    <h5>${classData.classInfo.grade}-${classData.classInfo.division}</h5>
                    <small>${classData.students.size()} students</small>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- Class Details -->
    <div class="class-details">
        <!-- Default Class (Own Class) -->
        <c:if test="${not empty clazz}">
            <div id="class-${clazz.classID}" class="class-content">
                <c:set var="currentClass" value="${clazz}" scope="request"/>
                <c:set var="students" value="${students}" scope="request"/>
                <c:set var="genderCount" value="${genderCount}" scope="request"/>
                <c:set var="otherTeachers" value="${otherTeachers}" scope="request"/>
                <c:set var="isOwnClass" value="true" scope="request"/>
                <%@ include file="class-details.jsp" %>
            </div>
        </c:if>

        <!-- Other Classes Section -->
		<c:forEach items="${otherClasses}" var="classData">
		    <div id="class-${classData.classInfo.classID}" class="class-content" style="display: none;">
		        <%-- Explicitly set ALL parameters for the class --%>
		        <c:set var="currentClass" value="${classData.classInfo}"/>
		        <c:set var="students" value="${classData.students}"/>
		        <c:set var="genderCount" value="${classData.genderCount}"/>
		        <c:set var="otherTeachers" value="${classData.otherTeachers}"/>
		        <c:set var="isOwnClass" value="false"/>
		        
		        <%-- Include details page --%>
		        <%@ include file="class-details.jsp" %>
		    </div>
		</c:forEach>
    </div>
</div>

<script>
$(document).ready(function() {
    // Show own class by default
    $('.class-content').hide();
    <c:if test="${not empty clazz}">
        $('#class-${clazz.classID}').show();
    </c:if>

    // Handle class selection
    $('.class-item').click(function() {
        $('.class-item').removeClass('active');
        $(this).addClass('active');
        const classId = $(this).data('classid');
        $('.class-content').hide();
        $('#class-' + classId).show();
    });
});

</script>

</body>
</html>