<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="navbar.jsp" />
<jsp:include page="sidebar.jsp" />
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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #1E2A37;
            --secondary-color: #8338ec;
            --light-color: #f8f9fa;
            --dark-color: #212529;
        }
        
        body {
            background-color: #f5f7fb;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .container-fluid {
            max-width: 1000px;
            margin-top: 150px;
            
            margin: 0 auto;
            padding:20px;
            position:relative;
        }
        
        .profile-container {
           
            margin: 2rem auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
            overflow: hidden;
        }
        
        .profile-header {
            background: #1E2A37;
            color: white;
            padding: 2rem;
            position: relative;
        }
        
        .profile-img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 5px solid white;
            object-fit: cover;
            background-color: #e9ecef;
            margin-right: 2rem;
        }
        
        .edit-profile-btn {
            position: absolute;
            top: 1rem;
            right: 1rem;
            background-color: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .edit-profile-btn:hover {
            background-color: rgba(255, 255, 255, 0.3);
        }
        
        .profile-name {
            font-size: 2rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        
        .profile-id {
            font-size: 1.2rem;
            opacity: 0.9;
            margin-bottom: 1rem;
        }
        
        .nav-tabs {
            border-bottom: none;
            padding: 1rem 2rem 0;
            background-color: white;
        }
        
        .nav-tabs .nav-link {
            border: none;
            color: #6c757d;
            font-weight: 500;
            padding: 1rem 1.5rem;
            border-bottom: 3px solid transparent;
        }
        
        .nav-tabs .nav-link.active {
            border: none;
            color: var(--primary-color);
            border-bottom: 3px solid var(--primary-color);
        }
        
        .tab-content {
            padding: 2rem;
        }
        
        .profile-details h5 {
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            font-weight: 600;
        }
        
        .detail-item {
            margin-bottom: 1.5rem;
        }
        
        .detail-label {
            color: #6c757d;
            font-size: 0.9rem;
            margin-bottom: 0.3rem;
        }
        
        .detail-value {
            font-weight: 500;
            color: #343a40;
        }
        
        .academic-card {
            border-radius: 10px;
            box-shadow: 0 0.25rem 0.5rem rgba(0, 0, 0, 0.05);
            margin-bottom: 1.5rem;
            overflow: hidden;
        }
        
        .academic-card-header {
            background-color: var(--light-color);
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #dee2e6;
        }
        
        .academic-card-body {
            padding: 1.5rem;
        }
        
        .semester-tabs .nav-link {
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
        }
        
        .progress {
            height: 10px;
            margin-bottom: 0.5rem;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(58, 134, 255, 0.25);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: #2a75f0;
            border-color: #2a75f0;
        }
        
        .settings-item {
            padding: 1.5rem;
            border-bottom: 1px solid #e9ecef;
        }
        
        .settings-item:last-child {
            border-bottom: none;
        }
        
        .settings-label {
            font-weight: 500;
            color: #343a40;
            margin-bottom: 0.5rem;
        }
        
        .settings-desc {
            color: #6c757d;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }

        .alert {
            border-radius: 10px;
        }
        
        #passwordRequirements {
            font-size: 0.8rem;
            color: #6c757d;
        }
        
        #passwordRequirements li.valid {
            color: #198754;
        }
        
        .attendance-bar {
            background-color: #e9ecef;
            height: 30px;
            border-radius: 5px;
            overflow: hidden;
            position: relative;
            margin-bottom: 10px;
        }
        
        .attendance-fill {
            height: 100%;
            background-color: var(--primary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 500;
        }
        
        .mark-badge {
            font-size: 0.9rem;
            padding: 0.35rem 0.65rem;
            font-weight: 600;
        }
        
        .mark-badge.excellent {
            background-color: #38b000;
            color: white;
        }
        
        .mark-badge.good {
            background-color: #9ef01a;
            color: #343a40;
        }
        
        .mark-badge.average {
            background-color: #ffbe0b;
            color: #343a40;
        }
        
        .mark-badge.poor {
            background-color: #ff5a5f;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container-fluid" style="margin-top: 100px">
        <!-- Display any success or error messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
                ${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
                ${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        
        <div class="profile-container">
            <div class="profile-header d-flex align-items-center">
                <img src="${student.img}" alt="Profile Image" class="profile-img" onerror="this.src='assets/images/default-profile.png';">
                <div>
                    <h1 class="profile-name">${student.firstName} ${student.lastName}</h1>
                    <p class="profile-id">Student ID: ${student.studentID}</p>
                    <p><i class="fas fa-envelope me-2"></i>${student.email}</p>
                    <p><i class="fas fa-phone me-2"></i>${student.phone}</p>
                </div>
                <button class="edit-profile-btn" data-bs-toggle="modal" data-bs-target="#editCredentialsModal">
                    <i class="fas fa-cog me-1"></i> Account Settings
                </button>
            </div>
            
            <ul class="nav nav-tabs" id="profileTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="personal-tab" data-bs-toggle="tab" data-bs-target="#personal" type="button" role="tab" aria-controls="personal" aria-selected="true">
                        <i class="fas fa-user me-2"></i>Personal Info
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="academic-tab" data-bs-toggle="tab" data-bs-target="#academic" type="button" role="tab" aria-controls="academic" aria-selected="false">
                        <i class="fas fa-graduation-cap me-2"></i>Academic Records
                    </button>
                </li>
            </ul>
            
            <div class="tab-content" id="profileTabsContent">
                <!-- Personal Info Tab -->
                <div class="tab-pane fade show active" id="personal" role="tabpanel" aria-labelledby="personal-tab">
                    <div class="profile-details">
                        <h5><i class="fas fa-info-circle me-2"></i>Personal Details</h5>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Full Name</div>
                                    <div class="detail-value">${student.firstName} ${student.lastName}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Date of Birth</div>
                                    <div class="detail-value">${student.dob}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">National ID</div>
                                    <div class="detail-value">${student.nic}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Username</div>
                                    <div class="detail-value">${student.username}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Phone Number</div>
                                    <div class="detail-value">${student.phone}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Email Address</div>
                                    <div class="detail-value">${student.email}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Enrollment Date</div>
                                    <div class="detail-value">${student.enrollment}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Address</div>
                                    <div class="detail-value">${student.address}</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Academic Records Tab -->
                <div class="tab-pane fade" id="academic" role="tabpanel" aria-labelledby="academic-tab">
                    <div class="profile-details">
                        <h5><i class="fas fa-book me-2"></i>Academic Performance</h5>
                        
                        <!-- Subject 1 Card -->
                        <c:if test="${not empty student.subject1}">
                            <div class="academic-card">
                                <div class="academic-card-header">
                                    <h6 class="mb-0">${student.subject1}</h6>
                                </div>
                                <div class="academic-card-body">
                                    <ul class="nav nav-tabs semester-tabs mb-3" id="subject1Tabs" role="tablist">
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link active" id="subject1-sem1-tab" data-bs-toggle="tab" data-bs-target="#subject1-sem1" type="button" role="tab">Semester 1</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link" id="subject1-sem2-tab" data-bs-toggle="tab" data-bs-target="#subject1-sem2" type="button" role="tab">Semester 2</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link" id="subject1-sem3-tab" data-bs-toggle="tab" data-bs-target="#subject1-sem3" type="button" role="tab">Semester 3</button>
                                        </li>
                                    </ul>
                                    <div class="tab-content" id="subject1TabsContent">
                                        <!-- Semester 1 -->
                                        <div class="tab-pane fade show active" id="subject1-sem1" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s1_sem1_attendance}%;">
                                                            ${student.s1_sem1_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s1_sem1_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s1_sem1_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s1_sem1_marks >= 65}">
                                                            <span class="mark-badge good">${student.s1_sem1_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s1_sem1_marks >= 50}">
                                                            <span class="mark-badge average">${student.s1_sem1_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s1_sem1_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Semester 2 -->
                                        <div class="tab-pane fade" id="subject1-sem2" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s1_sem2_attendance}%;">
                                                            ${student.s1_sem2_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s1_sem2_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s1_sem2_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s1_sem2_marks >= 65}">
                                                            <span class="mark-badge good">${student.s1_sem2_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s1_sem2_marks >= 50}">
                                                            <span class="mark-badge average">${student.s1_sem2_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s1_sem2_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Semester 3 -->
                                        <div class="tab-pane fade" id="subject1-sem3" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s1_sem3_attendance}%;">
                                                            ${student.s1_sem3_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s1_sem3_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s1_sem3_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s1_sem3_marks >= 65}">
                                                            <span class="mark-badge good">${student.s1_sem3_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s1_sem3_marks >= 50}">
                                                            <span class="mark-badge average">${student.s1_sem3_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s1_sem3_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        
                        <!-- Subject 2 Card -->
                        <c:if test="${not empty student.subject2}">
                            <div class="academic-card">
                                <div class="academic-card-header">
                                    <h6 class="mb-0">${student.subject2}</h6>
                                </div>
                                <div class="academic-card-body">
                                    <ul class="nav nav-tabs semester-tabs mb-3" id="subject2Tabs" role="tablist">
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link active" id="subject2-sem1-tab" data-bs-toggle="tab" data-bs-target="#subject2-sem1" type="button" role="tab">Semester 1</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link" id="subject2-sem2-tab" data-bs-toggle="tab" data-bs-target="#subject2-sem2" type="button" role="tab">Semester 2</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link" id="subject2-sem3-tab" data-bs-toggle="tab" data-bs-target="#subject2-sem3" type="button" role="tab">Semester 3</button>
                                        </li>
                                    </ul>
                                    <div class="tab-content" id="subject2TabsContent">
                                        <!-- Semester 1 -->
                                        <div class="tab-pane fade show active" id="subject2-sem1" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s2_sem1_attendance}%;">
                                                            ${student.s2_sem1_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s2_sem1_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s2_sem1_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s2_sem1_marks >= 65}">
                                                            <span class="mark-badge good">${student.s2_sem1_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s2_sem1_marks >= 50}">
                                                            <span class="mark-badge average">${student.s2_sem1_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s2_sem1_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Semester 2 -->
                                        <div class="tab-pane fade" id="subject2-sem2" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s2_sem2_attendance}%;">
                                                            ${student.s2_sem2_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s2_sem2_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s2_sem2_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s2_sem2_marks >= 65}">
                                                            <span class="mark-badge good">${student.s2_sem2_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s2_sem2_marks >= 50}">
                                                            <span class="mark-badge average">${student.s2_sem2_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s2_sem2_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Semester 3 -->
                                        <div class="tab-pane fade" id="subject2-sem3" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s2_sem3_attendance}%;">
                                                            ${student.s2_sem3_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s2_sem3_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s2_sem3_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s2_sem3_marks >= 65}">
                                                            <span class="mark-badge good">${student.s2_sem3_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s2_sem3_marks >= 50}">
                                                            <span class="mark-badge average">${student.s2_sem3_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s2_sem3_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                        
                        <!-- Subject 3 Card -->
                        <c:if test="${not empty student.subject3}">
                            <div class="academic-card">
                                <div class="academic-card-header">
                                    <h6 class="mb-0">${student.subject3}</h6>
                                </div>
                                <div class="academic-card-body">
                                    <ul class="nav nav-tabs semester-tabs mb-3" id="subject3Tabs" role="tablist">
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link active" id="subject3-sem1-tab" data-bs-toggle="tab" data-bs-target="#subject3-sem1" type="button" role="tab">Semester 1</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link" id="subject3-sem2-tab" data-bs-toggle="tab" data-bs-target="#subject3-sem2" type="button" role="tab">Semester 2</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link" id="subject3-sem3-tab" data-bs-toggle="tab" data-bs-target="#subject3-sem3" type="button" role="tab">Semester 3</button>
                                        </li>
                                    </ul>
                                    <div class="tab-content" id="subject3TabsContent">
                                        <!-- Semester 1 -->
                                        <div class="tab-pane fade show active" id="subject3-sem1" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s3_sem1_attendance}%;">
                                                            ${student.s3_sem1_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s3_sem1_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s3_sem1_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s3_sem1_marks >= 65}">
                                                            <span class="mark-badge good">${student.s3_sem1_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s3_sem1_marks >= 50}">
                                                            <span class="mark-badge average">${student.s3_sem1_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s3_sem1_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Semester 2 -->
                                        <div class="tab-pane fade" id="subject3-sem2" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s3_sem2_attendance}%;">
                                                            ${student.s3_sem2_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s3_sem2_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s3_sem2_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s3_sem2_marks >= 65}">
                                                            <span class="mark-badge good">${student.s3_sem2_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s3_sem2_marks >= 50}">
                                                            <span class="mark-badge average">${student.s3_sem2_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s3_sem2_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Semester 3 -->
                                        <div class="tab-pane fade" id="subject3-sem3" role="tabpanel">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <p class="mb-2">Attendance</p>
                                                    <div class="attendance-bar">
                                                        <div class="attendance-fill" style="width: ${student.s3_sem3_attendance}%;">
                                                            ${student.s3_sem3_attendance}%
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <p class="mb-2">Marks</p>
                                                    <c:choose>
                                                        <c:when test="${student.s3_sem3_marks >= 75}">
                                                            <span class="mark-badge excellent">${student.s3_sem3_marks}/100 (Excellent)</span>
                                                        </c:when>
                                                        <c:when test="${student.s3_sem3_marks >= 65}">
                                                            <span class="mark-badge good">${student.s3_sem3_marks}/100 (Good)</span>
                                                        </c:when>
                                                        <c:when test="${student.s3_sem3_marks >= 50}">
                                                            <span class="mark-badge average">${student.s3_sem3_marks}/100 (Average)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="mark-badge poor">${student.s3_sem3_marks}/100 (Needs Improvement)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Edit Credentials Modal -->
    <div class="modal fade" id="editCredentialsModal" tabindex="-1" aria-labelledby="editCredentialsModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="editCredentialsModalLabel">Update Account Credentials</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form action="StudentProfileServlet" method="post" id="updateCredentialsForm">
                        <input type="hidden" name="action" value="updateCredentials">
                        <input type="hidden" name="studentID" value="${student.studentID}">
                        
                        <div class="mb-3">
                            <label for="username" class="form-label">Username</label>
                            <input type="text" class="form-control" id="username" name="username" value="${student.username}" readonly>
                        </div>
                        
                        <div class="mb-3">
                            <label for="currentPassword" class="form-label">Current Password</label>
                            <div class="input-group">
                                <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
                                <button class="btn btn-outline-secondary toggle-password" type="button" data-target="currentPassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="newPassword" class="form-label">New Password</label>
                            <div class="input-group">
                                <input type="password" class="form-control" id="newPassword" name="newPassword" required>
                                <button class="btn btn-outline-secondary toggle-password" type="button" data-target="newPassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <div id="passwordRequirements" class="mt-2">
                                <p class="mb-1">Password must contain:</p>
                                <ul class="ps-3">
                                    <li id="length">At least 8 characters</li>
                                    <li id="uppercase">At least one uppercase letter</li>
                                    <li id="lowercase">At least one lowercase letter</li>
                                    <li id="number">At least one number</li>
                                    <li id="special">At least one special character</li>
                                </ul>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="confirmPassword" class="form-label">Confirm New Password</label>
                            <div class="input-group">
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
                                <button class="btn btn-outline-secondary toggle-password" type="button" data-target="confirmPassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <div id="passwordMatch" class="form-text"></div>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" id="saveCredentialsBtn">Save Changes</button>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        // Toggle password visibility
        const togglePasswordButtons = document.querySelectorAll('.toggle-password');
        togglePasswordButtons.forEach(button => {
            button.addEventListener('click', function() {
                const targetId = this.getAttribute('data-target');
                const passwordInput = document.getElementById(targetId);
                const icon = this.querySelector('i');
                
                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    icon.classList.remove('fa-eye');
                    icon.classList.add('fa-eye-slash');
                } else {
                    passwordInput.type = 'password';
                    icon.classList.remove('fa-eye-slash');
                    icon.classList.add('fa-eye');
                }
            });
        });
        
        // Password validation
        const newPasswordInput = document.getElementById('newPassword');
        const confirmPasswordInput = document.getElementById('confirmPassword');
        const passwordMatchDiv = document.getElementById('passwordMatch');
        
        // Password requirements check
        function checkPasswordRequirements(password) {
            document.getElementById('length').classList.toggle('valid', password.length >= 8);
            document.getElementById('uppercase').classList.toggle('valid', /[A-Z]/.test(password));
            document.getElementById('lowercase').classList.toggle('valid', /[a-z]/.test(password));
            document.getElementById('number').classList.toggle('valid', /[0-9]/.test(password));
            document.getElementById('special').classList.toggle('valid', /[^A-Za-z0-9]/.test(password));
            
            return password.length >= 8 && 
                   /[A-Z]/.test(password) && 
                   /[a-z]/.test(password) && 
                   /[0-9]/.test(password) && 
                   /[^A-Za-z0-9]/.test(password);
        }
        
        newPasswordInput.addEventListener('input', function() {
            checkPasswordRequirements(this.value);
            
            if (confirmPasswordInput.value) {
                if (this.value === confirmPasswordInput.value) {
                    passwordMatchDiv.textContent = 'Passwords match';
                    passwordMatchDiv.style.color = '#198754';
                } else {
                    passwordMatchDiv.textContent = 'Passwords do not match';
                    passwordMatchDiv.style.color = '#dc3545';
                }
            }
        });
        
        confirmPasswordInput.addEventListener('input', function() {
            if (this.value === newPasswordInput.value) {
                passwordMatchDiv.textContent = 'Passwords match';
                passwordMatchDiv.style.color = '#198754';
            } else {
                passwordMatchDiv.textContent = 'Passwords do not match';
                passwordMatchDiv.style.color = '#dc3545';
            }
        });
        
        // Form submission
        document.getElementById('saveCredentialsBtn').addEventListener('click', function() {
            const form = document.getElementById('updateCredentialsForm');
            const currentPassword = document.getElementById('currentPassword').value;
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            // Validate current password is not empty
            if (!currentPassword) {
                alert('Please enter your current password');
                return;
            }
            
            // Validate password requirements
            if (!checkPasswordRequirements(newPassword)) {
                alert('Please ensure your new password meets all the requirements');
                return;
            }
            
            // Validate passwords match
            if (newPassword !== confirmPassword) {
                alert('New password and confirmation do not match');
                return;
            }
            
            // Submit the form
            form.submit();
        });
    });
    </script>
</body>
</html>