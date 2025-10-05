<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="model.StudentReport" %>

<!-- Hidden modal content container (not visible to users) -->
<div id="modalContent" style="display:none;">
    <c:forEach var="classData" items="${Classes}">
        <c:forEach var="student" items="${classData.students}">
            <div class="student-detail" id="student-${student.studentID}">
                <div class="col-md-12 mb-4">
                    <div class="card student-card shadow rounded-4 border-0 p-4">

                        <!-- Row: Image, Info, Marks -->
                        <div class="row align-items-start mb-4">
                            <!-- Student Image -->
                            <div class="col-md-3 text-center">
                                <img src="${student.img}" alt="Student Photo"
                                     class="rounded-circle mb-2"
                                     style="width: 180px; height: 180px; object-fit: cover; border: 3px solid #dee2e6;" />
                            </div>

                            <!-- Student Info -->
                            <div class="col-md-5">
                                <h5 class="fw-bold text-primary mb-3">👤 Student Information</h5>
                                <div class="info-block text-start">
                                    <div class="info-item"><span class="fw-bold">🆔 ID:</span> ${student.studentID}</div>
                                    <div class="info-item"><span class="fw-bold">👤 Name:</span> ${student.firstName} ${student.lastName}</div>
                                    <div class="info-item"><span class="fw-bold">📞 Phone:</span> ${student.phone}</div>
                                    <div class="info-item"><span class="fw-bold">🎂 DOB:</span> ${student.dob}</div>
                                    <div class="info-item"><span class="fw-bold">🏠 Address:</span> ${student.address}</div>
                                </div>
                            </div>

                            <!-- Marks Details -->
                            <div class="col-md-4">
                                <h5 class="fw-bold text-warning">📝 Marks Details</h5>
                                <div class="marks-section">
                                    <c:forEach var="mark" items="${student.marksList}" varStatus="loop">
                                        <c:if test="${mark != null and mark > 0.0}">
                                            <div class="info-item">Semester ${loop.index + 1}: <strong>${mark}</strong></div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>

                        <!-- Row: Attendance and Subjects -->
                        <div class="row">
                            <!-- Attendance Section -->
                            <div class="col-md-8">
                                <h5 class="fw-bold text-success">📘 Attendance Details</h5>
                                <div class="attendance-section">
                                    <c:forEach var="attendance" items="${student.attendanceList}" varStatus="loop">
                                        <c:if test="${attendance != null and attendance > 0.0}">
                                            <c:set var="semNum" value="${loop.index + 1}" />
                                            <c:choose>
                                                <c:when test="${attendance >= 75}">
                                                    <c:set var="icon" value="✅" />
                                                    <c:set var="color" value="bg-success" />
                                                </c:when>
                                                <c:when test="${attendance >= 50}">
                                                    <c:set var="icon" value="⚠️" />
                                                    <c:set var="color" value="bg-warning" />
                                                </c:when>
                                                <c:otherwise>
                                                    <c:set var="icon" value="❌" />
                                                    <c:set var="color" value="bg-danger" />
                                                </c:otherwise>
                                            </c:choose>
                                            <div class="info-item mt-2">
                                                <span class="info-label">Semester ${semNum}:</span> ${icon} ${attendance}%
                                                <div class="progress mt-1" style="height: 16px;">
                                                    <div class="progress-bar ${color}" role="progressbar"
                                                         style="width: ${attendance}%" aria-valuenow="${attendance}"
                                                         aria-valuemin="0" aria-valuemax="100">
                                                        ${attendance}%
                                                    </div>
                                                </div>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                            </div>

                            <!-- Subjects Section -->
							<div class="col-md-4">
							    <h5 class="fw-bold text-info">📚 Subjects</h5>
							    <div class="subjects-section">
							        <c:forEach var="subject" items="${student.subjectList}" varStatus="loop">
							            <c:if test="${not empty subject}">
							                <div class="subject-item py-1 ps-2 border-start border-info border-3 mb-2">
							                    <c:choose>
							                        <c:when test="${subject == 'Information and Communication Technology'}">ICT</c:when>
							                        <c:otherwise>${subject}</c:otherwise>
							                    </c:choose>
							                </div>
							            </c:if>
							        </c:forEach>
							    </div>
							</div>





                        </div>

                    </div>
                </div>
            </div>
        </c:forEach>
    </c:forEach>
</div>

<!-- MODERNIZED MODAL STRUCTURE -->
<div class="modal fade" id="studentDetailModal" tabindex="-1" aria-labelledby="studentDetailModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
    <div class="modal-content rounded-4 shadow-lg">
      <div class="modal-header bg-primary text-white rounded-top">
<h5 class="modal-title text-center" id="studentDetailModalLabel">Student Details</h5>

        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body" id="studentModalBody" style="padding: 2rem;">
        <!-- Content inserted by JS -->
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".open-student-modal").forEach(card => {
        card.addEventListener("click", function (e) {
            e.preventDefault();
            const studentID = this.getAttribute("data-id");

            const modal = new bootstrap.Modal(document.getElementById("studentDetailModal"));
            const modalBody = document.getElementById("studentModalBody");

            const studentContent = document.getElementById("student-" + studentID);

            if (studentContent) {
                modalBody.innerHTML = studentContent.innerHTML;
                modal.show();
            } else {
                modalBody.innerHTML = "<p>Student details not found.</p>";
                modal.show();
            }
        });
    });
});
</script>
