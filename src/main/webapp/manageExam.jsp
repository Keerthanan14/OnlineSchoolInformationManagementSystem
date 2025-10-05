<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/css/bootstrap.min.css">
    <style>
        body {
            padding-top: 20px;
            background-color: #f5f5f5;
        }
        .content {
            max-width: 90%-300px;
            margin-top:100px;
            padding:40px;
           
        }
        .tab-content {
            background-color: #fff;
            padding: 20px;
            border-radius: 0 0 5px 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .nav-tabs .nav-link.active {
            font-weight: bold;
            background-color: #fff;
        }
        
        .alert {
            margin-bottom: 20px;
        }
    </style>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 10px;
            background: #f5f5f5;
        }
        
        
        .section {
            margin-bottom: 20px;
        }
        .section h3 {
            margin: 0 0 10px 0;
        }
         input, select {
            padding: 6px;
            margin: 5px 0;
            width: 100%;
            box-sizing: border-box;
        }
         #addExam button{
           width: 100%;
         }
        
         #examList,#markExam{
             width: 80%;
             margin:10px auto;
         }
         #markExam input{
           margin:10px auto;
         }
      
         #addExam{
	        width:50%;
	        margin:10px auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        
        th, td {
            border: 1px solid #ddd;
          
        }
        
        th {
            background-color: #eeeeee;
        }
        
        .search-bar {
            margin-bottom: 10px;
        }
        
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
        }
        .exam-cards {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .card {
            background-color: #f4f4f4;
            padding: 5px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            text-align: center;
        }
        
        .card:hover {
            background-color: #e0e0e0;
        }
        
        .card.active {
            background-color: #007bff;
            color: white;
        }
        
        @media (min-width: 1400px) {
          .container {
            max-width: 1250px;
          }
        }
        
        input[type="number"] {
            width: 80px;
            text-align: center;
        }
        
        #noExamSelected {
            text-align: center;
            color: #6c757d;
            font-style: italic;
        }
        
       
       
    </style>
    <script>
        function toggleSection(id) {
            const section = document.getElementById(id);
            section.style.display = section.style.display === 'none' ? 'block' : 'none';
        }
    </script>
</head>
<body>
    <div class="content ">
        <h1 class="text-center mb-4">Exam Management System</h1>
        
         <!-- Message Display -->
        <c:if test="${not empty message}">
            <div class="alert alert-${messageType} alert-dismissible fade show" role="alert">
                ${message}
            </div>
            <c:remove var="message" scope="session"/>
            <c:remove var="messageType" scope="session"/>
        </c:if>
        
        <!-- Navigation Tabs -->
        <ul class="nav nav-tabs" id="examTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="examList-tab" data-bs-toggle="tab" data-bs-target="#examList" 
                        type="button" role="tab" aria-controls="examList" aria-selected="true">
                    Exam List
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="addExam-tab" data-bs-toggle="tab" data-bs-target="#addExam" 
                        type="button" role="tab" aria-controls="addExam" aria-selected="false">
                    Add Exam
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="markExam-tab" data-bs-toggle="tab" data-bs-target="#markExam" 
                        type="button" role="tab" aria-controls="markExam" aria-selected="false">
                    Mark Exam
                </button>
            </li>
        </ul>
        
        <!-- Tab Content -->
        <div class="tab-content" id="examTabsContent">
            <!-- 1. EXAM LIST TAB -->
            <div class="tab-pane fade show active" id="examList" role="tabpanel" aria-labelledby="examList-tab">
               <div class="section">
		            <h3 onclick="toggleSection('examList')">📋 Exam List</h3>
		           
		            <div id="examList">
		            <h3>Existing Exams</h3>
		                <table class="table table-striped" id="examTable">
		                    <thead>
		                        <tr>
		                            <th>ID</th>
		                            <th>Class</th>
		                            <th>Semester</th>
		                            <th>Date</th>
		                            <th>Actions</th>
		                        </tr>
		                    </thead>
		                    <tbody>
		                        <c:forEach var="exam" items="${examList}">
		                            <tr>
		                                <td>${exam.examID}</td>
		                                <td>${exam.className}</td>
		                                <td>${exam.semester}</td>
		                                <td>${exam.date}</td>
		                                <td>
		                                    <!-- Edit Button -->
		                                    <button type="button" class="btn btn-warning btn-sm"
		                                        onclick="openEditModal(${exam.examID}, '${exam.date}')" title="Edit">
		                                        <i class="fas fa-edit"></i>
		                                    </button>
		                                
		                                    <!-- Delete Button -->
		                                    <button type="button" class="btn btn-danger btn-sm" 
		                                        onclick="openDeleteModal(${exam.examID})" title="Delete">
		                                        <i class="fas fa-trash-alt"></i>
		                                    </button>
		                                </td>
		                            </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
                  
            </div>
            
            <!-- 2. ADD EXAM TAB -->
            <div class="tab-pane fade" id="addExam" role="tabpanel" aria-labelledby="addExam-tab">
		      
           		 <!-- Add Exam Form -->
			        <div class="section">
			            <h3 onclick="toggleSection('addExamForm')">➕ Add Exam</h3>
			            <div id="addExamForm">
			                 <form action="manageExam" method="post">
			                    <input type="hidden" name="action" value="add">
			                    <div class="form-group">
			                        <label for="classID">Class</label>
			                        <select class="form-control" name="classID" required>
			                            <option value="" disabled selected>Select Class</option>
			                            <c:forEach var="cls" items="${classList}">
			                                <option value="${cls.classID}">${cls.grade} - ${cls.division}</option>
			                            </c:forEach>
			                        </select>
			                    </div>
			                    <div class="form-group">
			                        <label for="subjectID">Subject</label>
			                        <select class="form-control" name="subjectID" required>
			                            <option value="" disabled selected>Select Subject</option>
			                            <c:forEach var="subject" items="${subjectList}">
			                                <option value="${subject.subjectID}">${subject.subjectName}</option>
			                            </c:forEach>
			                        </select>
			                    </div>
			                    <div class="form-group">
			                        <label for="date">Date</label>
			                        <input type="date" id="examDate" name="date" class="form-control" min="" required>
			                    </div>
			                    <button type="submit" class="btn btn-primary">Add Exam</button>
			                </form>
			            </div>
			        </div>
           
            </div>
            
            <!-- 3. MARK EXAM TAB -->
            <div class="tab-pane fade" id="markExam" role="tabpanel" aria-labelledby="markExam-tab">
	            <div class="section">
		            <h3>📝 Mark Exam Result</h3>
		
		            <!-- Exam Card for Each Exam -->
		            <div class="exam-cards">
		                <c:forEach var="exam" items="${markExamList}" varStatus="examStatus">
		                    <div class="card exam-card" data-exam-id="${exam.examID}" data-class-index="${examStatus.index}" onclick="loadStudentList(${exam.examID}, ${examStatus.index})">
		                        EID${exam.examID} - ${exam.className}
		                    </div>
		                </c:forEach>
		            </div>
		
		            <!-- Student List Table -->
		            <form action="MarkResultServlet" method="post" id="markResultForm">
		                <input type="hidden" id="selectedExamID" name="examID" value="">
		                <div id="studentTableContainer">
		                    <p id="noExamSelected">Please select an exam from above to mark results</p>
		                    <table id="studentTable" style="display:none;">
		                        <thead>
		                            <tr>
		                                <th>Student ID</th>   
		                                <th>Mark</th>
		                            </tr>
		                        </thead>
		                        <tbody id="studentListTableBody">
		                            <!-- Students will be loaded here dynamically -->
		                        </tbody>
		                    </table>
		                    <button type="submit" id="saveButton" style="display:none;" class="btn btn-primary mt-3">Save Marks</button>
		                </div>
		            </form>
		        </div>
            </div>
        </div>            
    </div>
    
    <!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteExamModal" tabindex="-1" role="dialog" aria-labelledby="deleteExamModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Delete</h5>
                <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete this exam?</p>
                <p class="text-danger"><strong>This action cannot be undone.</strong></p>
            </div>
            <form action="manageExam" method="post" id="deleteForm">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="examID" id="deleteExamID">
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger">Delete</button>
                </div>
            </form>
        </div>
    </div>
</div>



<!-- Edit Exam Date Modal -->
<div class="modal fade" id="editExamModal" tabindex="-1" role="dialog" aria-labelledby="editExamModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Edit Exam Date</h5>
                <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form action="manageExam" method="post" id="editForm">
                <div class="modal-body">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="examID" id="modalExamID">
                    <div class="form-group">
                        <label for="newDate">New Exam Date</label>
                        <input type="date" class="form-control" id="newDate" name="newDate" min="" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Update</button>
                </div>
            </form>
        </div>
    </div>
</div>
    
   
    
   <!-- Scripts at the end of body -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JavaScript -->
    <script>
	    document.addEventListener('DOMContentLoaded', function() {
	        // Tab navigation persistence
	        const triggerTabList = [].slice.call(document.querySelectorAll('#examTabs button'));
	        triggerTabList.forEach(function (triggerEl) {
	            triggerEl.addEventListener('click', function (event) {
	                event.preventDefault();
	                // Store active tab in session storage
	                sessionStorage.setItem('activeExamTab', this.getAttribute('id'));
	            });
	        });
	        
	        // Restore active tab from session storage
	        const activeTab = sessionStorage.getItem('activeExamTab');
	        if (activeTab) {
	            const tab = document.querySelector('#' + activeTab);
	            if (tab) {
	                const bsTab = new bootstrap.Tab(tab);
	                bsTab.show();
	            }
	        }     
    </script>
    <script>
// Set minimum date to today for all date inputs
function setMinDates() {
    const today = new Date();
    const yyyy = today.getFullYear();
    let mm = today.getMonth() + 1; // Months start at 0
    let dd = today.getDate();
    
    // Add leading zeros if needed
    if (dd < 10) dd = '0' + dd;
    if (mm < 10) mm = '0' + mm;
    
    const todayStr = yyyy + '-' + mm + '-' + dd;
    
    // Set min attribute for all date inputs
    document.getElementById('examDate').min = todayStr;
    document.getElementById('newDate').min = todayStr;
}

function openEditModal(examID, currentDate) {
    document.getElementById('modalExamID').value = examID;
    
    // Set the date value
    const dateInput = document.getElementById('newDate');
    dateInput.value = currentDate;
    
    // Check if the current date is in the past
    const today = new Date();
    today.setHours(0, 0, 0, 0); // Set to beginning of day for comparison
    const examDate = new Date(currentDate);
    
    // If date is in the past, set to today
    if (examDate < today) {
        const yyyy = today.getFullYear();
        let mm = today.getMonth() + 1;
        let dd = today.getDate();
        
        if (dd < 10) dd = '0' + dd;
        if (mm < 10) mm = '0' + mm;
        
        dateInput.value = yyyy + '-' + mm + '-' + dd;
    }
    
    var myModal = new bootstrap.Modal(document.getElementById('editExamModal'));
    myModal.show();
}

function openDeleteModal(examID) {
    document.getElementById('deleteExamID').value = examID;
    var deleteModal = new bootstrap.Modal(document.getElementById('deleteExamModal'));
    deleteModal.show();
}

// Global variable to store classes data
let classesData = [];

// When document is ready, initialize the classes data
document.addEventListener('DOMContentLoaded', function() {
    // Set minimum dates when page loads
    setMinDates();
    
    // Initialize the classes data from the server-side attribute
    <c:if test="${not empty Classes}">
        classesData = [
            <c:forEach var="classData" items="${Classes}" varStatus="status">
                {
                    classInfo: [
                        <c:forEach var="examInfo" items="${classData.classInfo}" varStatus="examStatus">
                            {
                                examID: ${examInfo.examID},
                                classID: ${examInfo.classID},
                                className: "${examInfo.className}"
                            }<c:if test="${!examStatus.last}">,</c:if>
                        </c:forEach>
                    ],
                    students: [
                        <c:forEach var="student" items="${classData.students}" varStatus="studentStatus">
                            {
                                studentID: "${student.studentID}"
                            }<c:if test="${!studentStatus.last}">,</c:if>
                        </c:forEach>
                    ]
                }<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ];
        console.log("Classes data loaded:", classesData);
    </c:if>
    
    // For older Bootstrap 4 compatibility
    $('#editExamModal').on('hidden.bs.modal', function () {
        console.log('Modal closed');
    });
    
    // Add active class handling for exam cards
    const examCards = document.querySelectorAll('.exam-card');
    examCards.forEach(card => {
        card.addEventListener('click', function() {
            examCards.forEach(c => c.classList.remove('active'));
            this.classList.add('active');
        });
    });
});

// Function to load student list for a selected exam
function loadStudentList(examID, classIndex) {
    console.log("Loading students for exam ID: " + examID + ", class index: " + classIndex);
    
    // Store the selected exam ID in the hidden input
    document.getElementById('selectedExamID').value = examID;
    
    // Get the table body and clear previous content
    const tableBody = document.getElementById('studentListTableBody');
    tableBody.innerHTML = '';
    
    // Make sure we have valid data
    if (classesData && classesData[classIndex] && classesData[classIndex].students) {
        const students = classesData[classIndex].students;
        
        // Create rows for each student
        students.forEach(student => {
            const row = document.createElement('tr');
            row.className = 'text-center';
            
            // Student ID cell
            const idCell = document.createElement('td');
            idCell.textContent = student.studentID || 'N/A';
            row.appendChild(idCell);
            
           
            
            // Mark input cell
            const markCell = document.createElement('td');
            const markInput = document.createElement('input');
            markInput.type = 'number';
            markInput.name = `marks[${student.studentID}]`;
            markInput.min = '0';
            markInput.max = '100';
            markInput.className = 'form-control';
            markCell.appendChild(markInput);
            row.appendChild(markCell);
            
            // Add the row to the table
            tableBody.appendChild(row);
        });
        
        // Show the table and save button
        document.getElementById('studentTable').style.display = 'table';
        document.getElementById('saveButton').style.display = 'block';
        document.getElementById('noExamSelected').style.display = 'none';
    } else {
        console.error("No student data found for the selected class index:", classIndex);
        document.getElementById('studentTable').style.display = 'none';
        document.getElementById('saveButton').style.display = 'none';
        document.getElementById('noExamSelected').style.display = 'block';
    }
}
</script>
</body>
</html>