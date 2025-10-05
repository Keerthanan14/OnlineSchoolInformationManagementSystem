<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="card shadow"style="width: 80%;">
    <div class="card-body" >
        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="mb-0">
                ${currentClass.grade}-${currentClass.division}
            </h2>
        </div>

        <!-- Stats Row -->
        <div class="row g-4 mb-4">
            <!-- Class Info -->
            <div class="col-md-2">
                <div class="card h-100 border-primary">
                    <div class="card-body">
                        <h5 class="card-title"><i class="fas fa-info-circle me-2"></i>Class Info</h5>
                        <ul class="list-unstyled mb-0">
                            <li>Total Students: ${genderCount[0] + genderCount[1]}</li>
                            <li>Boys: ${genderCount[0]}</li>
                            <li>Girls: ${genderCount[1]}</li>
                        </ul>
                    </div>
                </div>
            </div>

         <!-- Monitor Section -->
			<%@ include file="monitor-section.jsp" %>
        </div>

        <!-- Tabs with Unique IDs -->
        <ul class="nav nav-tabs mb-3" id="tab-${currentClass.classID}" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" 
                        data-bs-toggle="tab" 
                        data-bs-target="#students-${currentClass.classID}" 
                        type="button">Students</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" 
                        data-bs-toggle="tab" 
                        data-bs-target="#staff-${currentClass.classID}" 
                        type="button">Teaching Staff</button>
            </li>
        </ul>

        <!-- Tab Content with Unique IDs -->
        <div class="tab-content">
            <!-- Students Tab -->
            <div class="tab-pane fade show active" id="students-${currentClass.classID}">
                <div class="student-list">
                    <!-- Boys -->
                   <div class="mb-4">
				    <h5>Boys</h5>
				    <div class="student-row">
				        <c:forEach items="${students}" var="student">
				            <c:if test="${student.gender eq 'Male'}">
				                <div class="student-box d-flex align-items-center mb-2 ps-2">
				                    <span class="me-2">${student.firstName} ${student.lastName}</span>
				                    <c:if test="${student.monitor}">
				                        <span class="badge bg-success gender-badge">
				                            <i class="fas fa-shield-alt"></i> Monitor
				                        </span>
				                    </c:if>
				                </div>
				            </c:if>
				        </c:forEach>
				    </div>
				 </div>

                    
                    <!-- Girls -->
                    <div class="mb-4">
                        <h5>Girls</h5>
                        <c:forEach items="${students}" var="student">
                            <c:if test="${student.gender eq 'Female'}">
                                <div class="d-flex align-items-center mb-2 ps-2">
                                    <span class="me-2">${student.firstName} ${student.lastName}</span>
                                    <c:if test="${student.monitor}">
                                        <span class="badge bg-success gender-badge">
                                            <i class="fas fa-shield-alt"></i> Monitor
                                        </span>
                                    </c:if>
                                </div>
                            </c:if>
                         </c:forEach>
                     </div>
                </div>
            </div>

            <!-- Staff Tab -->
            <div class="tab-pane fade" id="staff-${currentClass.classID}">
                <div class="row g-1">
                    <c:choose>
                        <c:when test="${empty otherTeachers}">
                            <div class="col-12">
                                <div class="alert alert-warning">
                                    <i class="fas fa-info-circle me-2"></i>
                                    No teaching staff assigned
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${otherTeachers}" var="teacher">
                                <div class="col-md-4 mb-3">
                                    <div class="card h-100 shadow-sm">
                                        <div class="card-body">
                                            <h5 class="card-title text-primary">
                                                <i class="fas fa-chalkboard-teacher me-2"></i>
                                                ${teacher.teacherName}
                                            </h5>
                                            <div class="text-muted">
                                                <div class="mb-1">
                                                    <i class="fas fa-book-open me-2"></i>
                                                    ${teacher.subjectName}
                                                </div>
                                                <small>
                                                    <i class="fas fa-id-card me-2"></i>
                                                    ID: ${teacher.teacherID}
                                                </small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>
