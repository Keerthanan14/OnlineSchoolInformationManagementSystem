<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- CSS section -->
<style>
    :root {
        --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --shadow-sm: 0 2px 8px rgba(0,0,0,0.08);
        --shadow-md: 0 4px 12px rgba(0,0,0,0.12);
        --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .class-list {
        max-width: 150px;
        position: sticky;
        top: 150px;
        height: fit-content;
        padding-left:10px;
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
</style>

<!-- HTML + JSP section -->
<div class="class-list">
    <div class="list-group">
        <c:forEach items="${Classes}" var="classData" varStatus="loop">
            <div class="class-item ${loop.first ? 'active' : ''}" 
                 data-classid="${classData.classInfo.classID}"
                 data-subjectid="${classData.classInfo.subjectID}">
                <h5>${classData.classInfo.grade}-${classData.classInfo.division}</h5>
                <small>${classData.students.size()} students</small>
            </div>
        </c:forEach>
    </div>
</div>

<!-- JavaScript section -->
<script>

document.addEventListener("DOMContentLoaded", function() {
    const classItems = document.querySelectorAll(".class-item");
    if (!classItems.length) return;
    // Optional hidden input fields (safe to skip if not present)
    const selectedClassInput = document.getElementById("selectedClassID");
    const selectedSubjectInput = document.getElementById("selectedSubjectID");
    classItems.forEach(item => {
        item.addEventListener("click", function() {
            // Highlight selected
            classItems.forEach(i => i.classList.remove("active"));
            this.classList.add("active");
            const classId = this.getAttribute("data-classid");
            const subjectId = this.getAttribute("data-subjectid");
            // Update hidden inputs if they exist
            if (selectedClassInput) selectedClassInput.value = classId;
            if (selectedSubjectInput) selectedSubjectInput.value = subjectId;
            // Toggle visible student list (only if target elements exist)
            const studentBlocks = document.querySelectorAll(".class-content");
            if (studentBlocks.length > 0) {
                studentBlocks.forEach(el => el.style.display = "none");
                const target = document.getElementById("class-" + classId);
                if (target) target.style.display = "block";
            }
        });
    });
});
</script>


<!-- JavaScript section -->
<script>

/*
document.addEventListener("DOMContentLoaded", function() {
    const classItems = document.querySelectorAll(".class-item");
    const selectedClassInput = document.getElementById("selectedClassID");
    const selectedSubjectInput = document.getElementById("selectedSubjectID"); // Get subject input

    classItems.forEach(item => {
        item.addEventListener("click", function() {
            classItems.forEach(i => i.classList.remove("active"));
            this.classList.add("active");

            const classId = this.getAttribute("data-classid");
            const subjectId = this.getAttribute("data-subjectid");

            selectedClassInput.value = classId; // Update hidden input value
            selectedSubjectInput.value = subjectId;

            document.querySelectorAll(".class-content").forEach(el => el.style.display = "none");
            const showDiv = document.getElementById("class-" + classId);
            if (showDiv) showDiv.style.display = "block";
        });
    });
});
*/

</script>
