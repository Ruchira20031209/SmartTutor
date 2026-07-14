<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Subject</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content">
        <div class="form-card" style="max-width: 840px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-book-medical"></i> Tutor action</span>
                    <h1>Add Subject</h1>
                    <p>Create a subject with one or more lesson entries and clear pricing.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/tutor-dashboard">Back to Dashboard</a>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="notice error"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/tutor/addSubject" method="post" id="addSubjectForm" class="form-grid">
                <div class="field field--full">
                    <label for="subjectName">Subject Name</label>
                    <input id="subjectName" name="subjectName" type="text" placeholder="Mathematics, Physics, English..." required>
                </div>
                <div class="field">
                    <label for="grade">Grade</label>
                    <select id="grade" name="grade" required>
                        <option value="">Select grade</option>
                        <option value="Grade 9">Grade 9</option>
                        <option value="Grade 10">Grade 10</option>
                        <option value="Grade 11">Grade 11</option>
                        <option value="Grade 12">Grade 12</option>
                    </select>
                </div>
                <div class="field">
                    <label for="stream">Stream</label>
                    <select id="stream" name="stream" required>
                        <option value="">Select stream</option>
                        <option value="Science">Science</option>
                        <option value="Commerce">Commerce</option>
                        <option value="Arts">Arts</option>
                        <option value="Technology">Technology</option>
                    </select>
                </div>
                <div class="field field--full">
                    <label for="lessonCount">Number of Lessons</label>
                    <input id="lessonCount" name="lessonCount" type="number" min="1" max="12" value="1" required>
                </div>
                <div class="field field--full" id="lessonFieldsContainer"></div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-floppy-disk"></i> Save Subject</button>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
    const lessonCountInput = document.getElementById("lessonCount");
    const lessonFieldsContainer = document.getElementById("lessonFieldsContainer");

    function renderLessonFields() {
        const lessonCount = Number(lessonCountInput.value || 0);
        lessonFieldsContainer.innerHTML = "";

        for (let i = 0; i < lessonCount; i += 1) {
            const wrapper = document.createElement("div");
            wrapper.className = "split";
            wrapper.innerHTML = `
                <div class="field">
                    <label for="lessonName${i}">Lesson ${i + 1} Name</label>
                    <input id="lessonName${i}" name="lessonName${i}" type="text" required>
                </div>
                <div class="field">
                    <label for="price${i}">Lesson ${i + 1} Price</label>
                    <input id="price${i}" name="price${i}" type="number" min="0" step="0.01" required>
                </div>
            `;
            lessonFieldsContainer.appendChild(wrapper);
        }
    }

    lessonCountInput.addEventListener("input", renderLessonFields);
    renderLessonFields();
</script>
</body>
</html>
