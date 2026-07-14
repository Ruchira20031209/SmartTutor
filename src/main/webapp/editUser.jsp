<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit User</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content">
        <div class="form-card" style="max-width: 760px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-pen"></i> Update account</span>
                    <h1>Edit User</h1>
                    <p>Update the selected ${role} account details.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/admin/userlist">Back to Admin</a>
            </div>

            <c:if test="${not empty error}">
                <div class="notice error">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/admin/editUser" method="post" class="form-grid" onsubmit="return validatePassword()">
                <input type="hidden" name="username" value="${userToEdit.username}">
                <input type="hidden" name="role" value="${role}">

                <div class="field field--full">
                    <label>Username</label>
                    <input type="text" value="${userToEdit.username}" readonly>
                </div>
                <div class="field">
                    <label for="email">Email</label>
                    <input id="email" name="email" type="email" value="${userToEdit.email}" required>
                </div>
                <div class="field">
                    <label for="password">Password</label>
                    <input id="password" name="password" type="password" value="${userToEdit.password}" required>
                </div>
                <c:if test="${role eq 'tutor'}">
                    <div class="field field--full">
                        <label for="subject">Subject</label>
                        <input id="subject" name="subject" type="text" value="${userToEdit.subject}" required>
                    </div>
                </c:if>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-floppy-disk"></i> Save Changes</button>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
    function validatePassword() {
        const password = document.getElementById("password").value;
        if (password.length < 12) {
            alert("Password must be at least 12 characters long.");
            return false;
        }
        if (!/[A-Z]/.test(password) || !/[a-z]/.test(password) || !/[0-9]/.test(password) || !/[!@#$%^&*(),.?\":{}|<>]/.test(password)) {
            alert("Password must include uppercase, lowercase, number, and special character.");
            return false;
        }
        return true;
    }
</script>
</body>
</html>
