<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Subject</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content">
        <div class="form-card" style="max-width: 840px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-pen-to-square"></i> Tutor action</span>
                    <h1>Edit Subject</h1>
                    <p>Update the subject name, grade, stream, and lesson pricing.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/tutor-dashboard">Back to Dashboard</a>
            </div>

            <form action="${pageContext.request.contextPath}/updateSubject" method="post" class="form-grid">
                <input type="hidden" name="originalName" value="${subject.name}">
                <input type="hidden" name="originalGrade" value="${subject.grade}">
                <input type="hidden" name="originalStream" value="${subject.stream}">

                <div class="field field--full">
                    <label for="name">Subject Name</label>
                    <input id="name" name="name" type="text" value="${subject.name}" required>
                </div>
                <div class="field">
                    <label for="grade">Grade</label>
                    <select id="grade" name="grade" required>
                        <option value="Grade 9" ${subject.grade == 'Grade 9' ? 'selected' : ''}>Grade 9</option>
                        <option value="Grade 10" ${subject.grade == 'Grade 10' ? 'selected' : ''}>Grade 10</option>
                        <option value="Grade 11" ${subject.grade == 'Grade 11' ? 'selected' : ''}>Grade 11</option>
                        <option value="Grade 12" ${subject.grade == 'Grade 12' ? 'selected' : ''}>Grade 12</option>
                    </select>
                </div>
                <div class="field">
                    <label for="stream">Stream</label>
                    <select id="stream" name="stream" required>
                        <option value="Science" ${subject.stream == 'Science' ? 'selected' : ''}>Science</option>
                        <option value="Commerce" ${subject.stream == 'Commerce' ? 'selected' : ''}>Commerce</option>
                        <option value="Arts" ${subject.stream == 'Arts' ? 'selected' : ''}>Arts</option>
                        <option value="Technology" ${subject.stream == 'Technology' ? 'selected' : ''}>Technology</option>
                    </select>
                </div>

                <div class="field field--full">
                    <label>Lesson Details</label>
                </div>
                <c:forEach var="lesson" items="${subject.lessons}" varStatus="loop">
                    <div class="field">
                        <label for="lessonName${loop.index}">Lesson Name</label>
                        <input id="lessonName${loop.index}" name="lessonName${loop.index}" type="text" value="${lesson.lessonName}" required>
                    </div>
                    <div class="field">
                        <label for="price${loop.index}">Price</label>
                        <input id="price${loop.index}" name="price${loop.index}" type="number" step="0.01" value="${lesson.price}" required>
                    </div>
                </c:forEach>

                <input type="hidden" name="lessonCount" value="${subject.lessons.size()}">

                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-save"></i> Update Subject</button>
                </div>
            </form>
        </div>
    </main>
</div>
</body>
</html>
