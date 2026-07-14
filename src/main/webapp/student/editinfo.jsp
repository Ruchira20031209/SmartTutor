<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content">
        <div class="form-card" style="max-width: 760px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-user-pen"></i> Student action</span>
                    <h1>Update Profile</h1>
                    <p>Keep your student account details up to date.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/student/student-details.jsp">Back to Dashboard</a>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="notice error"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/student/updateStudentDetails" method="post" class="form-grid" onsubmit="return validatePassword()">
                <div class="field field--full">
                    <label for="username">Username</label>
                    <input id="username" name="username" type="text" value="${sessionScope.userName}" readonly>
                </div>
                <div class="field">
                    <label for="email">Email</label>
                    <input id="email" name="email" type="email" value="${sessionScope.userEmail}" required>
                </div>
                <div class="field">
                    <label for="password">Password</label>
                    <input id="password" name="password" type="password" placeholder="Enter a new strong password" required>
                </div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-floppy-disk"></i> Save Profile</button>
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
