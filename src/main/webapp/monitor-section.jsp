<div class="col-md">
    <div class="card h-100 border-primary">
        <div class="card-body">
            <h5 class="card-title"><i class="fas fa-user-shield me-2"></i>Representative</h5>
            <div class="row g-3">
                <c:choose>
                    <c:when test="${isClass}">
                        <c:set var="boyMonitor" value="${null}"/>
                        <c:set var="girlMonitor" value="${null}"/>
                        <c:forEach items="${students}" var="student">
                            <c:if test="${student.monitor}">
                                <c:choose>
                                    <c:when test="${student.gender eq 'Male'}">
                                        <c:set var="boyMonitor" value="${student}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="girlMonitor" value="${student}"/>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                        </c:forEach>

                        <!-- Boy Monitor -->
                        <div class="col-md-6">
                            <div class="monitor-section p-3">
                                <h6>Boy Representative</h6>
                                <div class="monitor-content">
                                    <c:choose>
                                        <c:when test="${not empty boyMonitor}">
                                            <div class="monitor-display">
                                                <div class="d-flex align-items-center gap-1">
                                                    <span>${boyMonitor.firstName} ${boyMonitor.lastName}</span>
                                                    <button class="btn btn-sm btn-outline-primary change-monitor-btn" 
                                                    		style="color: black; border: 1px solid black;"
                                                            data-gender="Male" data-studentid="${boyMonitor.studentID}">
                                                        <i class="fas fa-edit"></i> Change
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="monitor-select-container d-none">
                                                <select class="form-select monitor-select" data-gender="Male">
                                                    <option value="">Select Boy Representative</option>
                                                    <c:forEach items="${students}" var="student">
                                                        <c:if test="${student.gender eq 'Male' && !student.monitor}">
                                                            <option value="${student.studentID}">
                                                                ${student.firstName} ${student.lastName}
                                                            </option>
                                                        </c:if>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="monitor-select-container">
                                                <select class="form-select monitor-select" data-gender="Male">
                                                    <option value="">Select Boy Representative</option>
                                                    <c:forEach items="${students}" var="student">
                                                        <c:if test="${student.gender eq 'Male' && !student.monitor}">
                                                            <option value="${student.studentID}">
                                                                ${student.firstName} ${student.lastName}
                                                            </option>
                                                        </c:if>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <!-- Girl Monitor -->
                        <div class="col-md-6">
                            <div class="monitor-section p-3">
                                <h6>Girl Representative</h6>
                                <div class="monitor-content">
                                    <c:choose>
                                        <c:when test="${not empty girlMonitor}">
                                            <div class="monitor-display">
                                                <div class="d-flex align-items-center gap-2">
                                                    <span>${girlMonitor.firstName} ${girlMonitor.lastName}</span>
                                                    <button class="btn btn-sm change-monitor-btn" 
													        style="color: black; border: 1px solid black;"
													        data-gender="Female" data-studentid="${girlMonitor.studentID}">
													    <i class="fas fa-edit"></i> Change
													</button>

                                                </div>
                                            </div>
                                            <div class="monitor-select-container d-none">
                                                <select class="form-select monitor-select" data-gender="Female">
                                                    <option value="">Select Girl Representative</option>
                                                    <c:forEach items="${students}" var="student">
                                                        <c:if test="${student.gender eq 'Female' && !student.monitor}">
                                                            <option value="${student.studentID}">
                                                                ${student.firstName} ${student.lastName}
                                                            </option>
                                                        </c:if>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="monitor-select-container">
                                                <select class="form-select monitor-select" data-gender="Female">
                                                    <option value="">Select Girl Representative</option>
                                                    <c:forEach items="${students}" var="student">
                                                        <c:if test="${student.gender eq 'Female' && !student.monitor}">
                                                            <option value="${student.studentID}">
                                                                ${student.firstName} ${student.lastName}
                                                            </option>
                                                        </c:if>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:when>
                    
                </c:choose>
            </div>
        </div>
    </div>
</div>

<script>

$(document).ready(function() {
    // Handle Change button click
    $(document).on('click', '.change-monitor-btn', function(e) {
        e.preventDefault();
        const $btn = $(this);
        const $section = $btn.closest('.monitor-content');
        
        $section.find('.monitor-display').addClass('d-none');
        $section.find('.monitor-select-container').removeClass('d-none');
    });

    

    function updateSelectOptions(updatedGender, studentID) {
        // Remove selected student from other selects
        $(`.monitor-select:not([data-gender="${updatedGender}"]) option[value="${studentID}"]`).remove();
        
        // Add back previous monitor to selects
        const previousMonitor = $(`.change-monitor-btn[data-gender="${updatedGender}"]`).data('studentid');
        if (previousMonitor) {
            $(`.monitor-select[data-gender="${updatedGender}"]`).prepend(
                `<option value="${previousMonitor}">${previousMonitor.name}</option>`
            );
        }
    }
});
//Handle monitor selection
$(document).on('change', '.monitor-select', function() {
    const $select = $(this);
    const studentID = $select.val();
    const gender = $select.data('gender');
    const $section = $select.closest('.monitor-content');

    if (!studentID) return;

    $.ajax({
        type: "POST",
        url: "${pageContext.request.contextPath}/updateMonitor",
        dataType: 'json',
        data: {
            studentID: studentID,
            monitor: true,
            gender: gender
        },
        success: function(response) {
            if (response.success) {
                // Update display
                const monitorDisplay = `
                    <div class="monitor-display">
                        <div class="d-flex align-items-center gap-2">
                            <span>${response.student.firstName} ${response.student.lastName}</span>
                            <button class="btn btn-sm btn-outline-primary change-monitor-btn" 
                                    data-gender="${gender}" data-studentid="${response.student.studentID}">
                                <i class="fas fa-edit"></i> Change
                            </button>
                        </div>
                    </div>
                `;
                window.location.reload();
                

                $section.html(`
                    ${monitorDisplay}
                    ${selectContainer}
                `);
            } else {
                alert('Error: ' + response.message);
                $select.val('');
            }
        },
        error: function(xhr) {
            alert('Error updating monitor: ' + xhr.statusText);
            $select.val('');
        }
    });
});
</script>