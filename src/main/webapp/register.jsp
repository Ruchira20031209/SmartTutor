<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <div class="auth-shell">
        <section class="auth-intro">
            <span class="section-kicker" style="background: rgba(255,255,255,0.15); color: white;"><i class="fa-solid fa-user-plus"></i> New student</span>
            <h1 class="section-title">Create your SmartTutor student account.</h1>
            <p>Register once, then browse tutors, book lessons, and manage your own profile and payment history with the same clean interface.</p>
            <div class="demo-box">
                <strong>Password Rule</strong>
                <code>At least 12 characters, with uppercase, lowercase, number, and special character.</code>
            </div>
        </section>

        <section class="auth-panel">
            <div class="stack" style="justify-content: space-between;">
                <a class="brand" href="${pageContext.request.contextPath}/index.jsp">
                    <span class="brand-mark"><i class="fa-solid fa-graduation-cap"></i></span>
                    Smart<span>Tutor</span>
                </a>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/login.jsp">Already have an account?</a>
            </div>

            <div style="margin-top: 28px;">
                <h2 style="margin: 0 0 8px;">Student Sign Up</h2>
                <p class="muted" style="margin: 0 0 20px;">Tutors and admins are managed from the admin side. New public registrations are for students.</p>
            </div>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="notice error"><%= request.getAttribute("errorMessage") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register" method="post" id="registerForm" class="form-grid">
                <input type="hidden" name="role" value="student">
                <div class="field field--full">
                    <label for="username">Username</label>
                    <input id="username" name="username" type="text" placeholder="Choose a username" required>
                </div>
                <div class="field field--full">
                    <label for="email">Email</label>
                    <input id="email" name="email" type="email" placeholder="Enter your email" required>
                </div>
                <div class="field field--full">
                    <label for="password">Password</label>
                    <input id="password" name="password" type="password" placeholder="Create a strong password" required>
                </div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-user-check"></i> Create Account</button>
                </div>
            </form>

            <p class="muted" style="margin-top: 16px;">Already registered? <a href="${pageContext.request.contextPath}/login.jsp"><strong>Sign in here</strong></a></p>
        </section>
    </div>
</div>

<script>
    document.getElementById("registerForm").addEventListener("submit", function (event) {
        const password = document.getElementById("password").value;
        const passwordPattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{12,}$/;

        if (!passwordPattern.test(password)) {
            event.preventDefault();
            alert("Password must be at least 12 characters and include uppercase, lowercase, a number, and a special character.");
        }
    });
</script>
</body>
</html>
