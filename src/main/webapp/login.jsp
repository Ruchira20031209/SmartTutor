<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <div class="auth-shell">
        <section class="auth-intro">
            <span class="section-kicker" style="background: rgba(255,255,255,0.15); color: white;"><i class="fa-solid fa-lock"></i> Secure access</span>
            <h1 class="section-title">Welcome back to SmartTutor.</h1>
            <p>Use your student, tutor, or admin account to continue with bookings, subject management, and payment tracking.</p>
            <div class="demo-box">
                <strong>Demo Accounts</strong>
                <code>Student: kavindu.s / Student@12345!</code>
                <code>Tutor: amara.silva / Teach@12345!</code>
                <code>Admin: admin / Admin@12345!</code>
            </div>
        </section>

        <section class="auth-panel">
            <div class="stack" style="justify-content: space-between;">
                <a class="brand" href="${pageContext.request.contextPath}/index.jsp">
                    <span class="brand-mark"><i class="fa-solid fa-graduation-cap"></i></span>
                    Smart<span>Tutor</span>
                </a>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/index.jsp">Back to site</a>
            </div>

            <div style="margin-top: 28px;">
                <h2 style="margin: 0 0 8px;">Sign In</h2>
                <p class="muted" style="margin: 0 0 20px;">Choose the correct role to enter the matching dashboard.</p>
            </div>

            <c:if test="${not empty sessionScope.registerSuccess}">
                <div class="notice success">${sessionScope.registerSuccess}</div>
                <c:remove var="registerSuccess" scope="session"/>
            </c:if>

            <c:if test="${not empty errorMessage}">
                <div class="notice error">${errorMessage}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post" class="form-grid">
                <div class="field field--full">
                    <label for="username">Username or Email</label>
                    <input id="username" name="username" type="text" placeholder="Enter username or email" required>
                </div>
                <div class="field field--full">
                    <label for="password">Password</label>
                    <input id="password" name="password" type="password" placeholder="Enter password" required>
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
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-right-to-bracket"></i> Sign In</button>
                </div>
            </form>

            <div class="inline-actions" style="margin-top: 18px; justify-content: space-between;">
                <a class="btn-ghost" href="${pageContext.request.contextPath}/forgot-password.jsp">Forgot your password?</a>
                <a class="btn-secondary" href="${pageContext.request.contextPath}/register.jsp">Create student account</a>
            </div>
        </section>
    </div>
</div>
</body>
</html>
