<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Tutor" %>
<%@ page import="com.Smarttutor.service.TutorService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tutors</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    List<Tutor> tutorsList = (List<Tutor>) request.getAttribute("tutorsList");
    if (tutorsList == null) {
        tutorsList = new TutorService().getTutorsSortedBySubject();
    }
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-chalkboard-user"></i></span>
            Smart<span>Tutor</span>
        </a>
        <button class="menu-toggle" type="button"><i class="fa-solid fa-bars"></i></button>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/home.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/course.jsp">Courses</a>
            <a class="is-active" href="${pageContext.request.contextPath}/viewTutors">Tutors</a>
            <a href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
            <a href="${pageContext.request.contextPath}/student/student-details.jsp">Dashboard</a>
        </nav>
        <div class="header-actions">
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-user-group"></i> Teacher directory</span>
                    <h1>Browse Tutors</h1>
                    <p>Tutors are sorted by subject area to make browsing easier for students.</p>
                </div>
            </div>

            <% if (tutorsList == null || tutorsList.isEmpty()) { %>
            <div class="empty-state">No tutors are available right now.</div>
            <% } else { %>
            <div class="grid-3">
                <% for (Tutor tutor : tutorsList) {
                    String initial = tutor.getName() == null || tutor.getName().isEmpty()
                            ? "T" : tutor.getName().substring(0, 1).toUpperCase();
                %>
                <article class="card">
                    <div class="stack">
                        <div class="avatar-badge"><%= initial %></div>
                        <div>
                            <h3 style="margin-bottom: 4px;"><%= tutor.getName() %></h3>
                            <p><strong>Specialty:</strong> <%= tutor.getSubject() == null || tutor.getSubject().isBlank() ? "General Tutoring" : tutor.getSubject() %></p>
                        </div>
                    </div>
                    <p><strong>Email:</strong> <%= tutor.getEmail() %></p>
                    <div class="pill-row">
                        <span class="tag"><i class="fa-solid fa-star"></i> 4.8 Demo Rating</span>
                        <span class="tag"><i class="fa-solid fa-clock"></i> Flexible Slots</span>
                    </div>
                    <a class="btn-secondary" href="${pageContext.request.contextPath}/contact.jsp"><i class="fa-solid fa-envelope"></i> Contact Support to Connect</a>
                </article>
                <% } %>
            </div>
            <% } %>
        </section>
    </main>
</div>
<script src="${pageContext.request.contextPath}/script.js"></script>
</body>
</html>
