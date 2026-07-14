<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Tutor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content">
        <div class="form-card" style="max-width: 760px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-user-plus"></i> Admin action</span>
                    <h1>Add Tutor</h1>
                    <p>Create a new tutor profile with subject expertise and login credentials.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/admin/userlist">Back to Admin</a>
            </div>

            <c:if test="${not empty success}">
                <div class="notice success">${success}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="notice error">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/addTutor" method="post" class="form-grid" onsubmit="return validateEmail();">
                <div class="field">
                    <label for="name">Tutor Username</label>
                    <input id="name" name="name" type="text" value="${draftTutor.username}" required>
                </div>
                <div class="field">
                    <label for="email">Tutor Email</label>
                    <input id="email" name="email" type="email" value="${draftTutor.email}" required>
                </div>
                <div class="field">
                    <label for="password">Password</label>
                    <input id="password" name="password" type="password" value="${draftTutor.password}" required>
                </div>
                <div class="field">
                    <label for="subject">Primary Subject</label>
                    <input id="subject" name="subject" type="text" value="${draftTutor.subject}" placeholder="Mathematics, Physics, English..." required>
                </div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-user-check"></i> Save Tutor</button>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
    function validateEmail() {
        const email = document.getElementById("email").value;
        const pattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
        if (!pattern.test(email)) {
            alert("Please enter a valid email address.");
            return false;
        }
        return true;
    }
</script>
</body>
</html>
