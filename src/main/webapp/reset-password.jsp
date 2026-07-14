<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <div class="auth-shell">
        <section class="auth-intro">
            <span class="section-kicker" style="background: rgba(255,255,255,0.15); color: white;"><i class="fa-solid fa-shield-halved"></i> Final step</span>
            <h1 class="section-title">Create a fresh password.</h1>
            <p>Use a strong password so your student, tutor, or admin account stays protected.</p>
        </section>

        <section class="auth-panel">
            <a class="brand" href="${pageContext.request.contextPath}/index.jsp">
                <span class="brand-mark"><i class="fa-solid fa-graduation-cap"></i></span>
                Smart<span>Tutor</span>
            </a>

            <div style="margin-top: 28px;">
                <h2 style="margin: 0 0 8px;">Reset Password</h2>
                <p class="muted" style="margin: 0 0 20px;">Enter a new password with at least 12 characters.</p>
            </div>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="notice error"><%= request.getAttribute("errorMessage") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/resetPassword" method="post" class="form-grid">
                <div class="field field--full">
                    <label for="newPassword">New Password</label>
                    <input id="newPassword" name="newPassword" type="password" placeholder="Enter a strong password" required>
                </div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-rotate-right"></i> Update Password</button>
                </div>
            </form>
        </section>
    </div>
</div>
</body>
</html>
