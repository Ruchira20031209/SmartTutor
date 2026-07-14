<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <div class="auth-shell">
        <section class="auth-intro">
            <span class="section-kicker" style="background: rgba(255,255,255,0.15); color: white;"><i class="fa-solid fa-key"></i> Password help</span>
            <h1 class="section-title">Reset access to your account.</h1>
            <p>Enter your username or email and select the correct role. SmartTutor will take you to the password update screen.</p>
        </section>

        <section class="auth-panel">
            <a class="brand" href="${pageContext.request.contextPath}/index.jsp">
                <span class="brand-mark"><i class="fa-solid fa-graduation-cap"></i></span>
                Smart<span>Tutor</span>
            </a>

            <div style="margin-top: 28px;">
                <h2 style="margin: 0 0 8px;">Forgot Password</h2>
                <p class="muted" style="margin: 0 0 20px;">Use the same role you chose while signing in.</p>
            </div>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="notice error"><%= request.getAttribute("errorMessage") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/forgotPassword" method="post" class="form-grid">
                <div class="field field--full">
                    <label for="username">Username or Email</label>
                    <input id="username" name="username" type="text" placeholder="Enter your username or email" required>
                </div>
                <div class="field field--full">
                    <label for="role">Role</label>
                    <select id="role" name="role" required>
                        <option value="" disabled selected>Select your role</option>
                        <option value="student">Student</option>
                        <option value="tutor">Tutor</option>
                        <option value="admin">Admin</option>
                    </select>
                </div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-arrow-right"></i> Continue</button>
                </div>
            </form>

            <p class="muted" style="margin-top: 16px;"><a href="${pageContext.request.contextPath}/login.jsp"><strong>Back to sign in</strong></a></p>
        </section>
    </div>
</div>
</body>
</html>
