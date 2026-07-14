<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Subject" %>
<%@ page import="com.Smarttutor.service.SubjectService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SmartTutor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    SubjectService subjectService = new SubjectService();
    List<Subject> subjects = subjectService.getAllSubjects();
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/index.jsp">
            <span class="brand-mark"><i class="fa-solid fa-graduation-cap"></i></span>
            Smart<span>Tutor</span>
        </a>
        <button class="menu-toggle" type="button"><i class="fa-solid fa-bars"></i></button>
        <nav class="nav-links">
            <a class="is-active" href="${pageContext.request.contextPath}/index.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/course.jsp">Subjects</a>
            <a href="${pageContext.request.contextPath}/viewTutors">Tutors</a>
            <a href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
        </nav>
        <div class="header-actions">
            <a class="btn-ghost" href="${pageContext.request.contextPath}/register.jsp">Create Account</a>
            <a class="btn" href="${pageContext.request.contextPath}/login.jsp">Sign In</a>
        </div>
    </header>

    <main class="content">
        <section class="hero">
            <div class="hero-card">
                <span class="section-kicker"><i class="fa-solid fa-bolt"></i> Learn with confidence</span>
                <h1 class="section-title">Book trusted tutors, discover better study plans, and manage lessons in one place.</h1>
                <p class="hero-copy">
                    SmartTutor connects students with experienced teachers for Mathematics, Science, English, ICT, and exam preparation.
                    Browse subjects, compare tutors, and keep your bookings and payments organized from one dashboard.
                </p>
                <div class="inline-actions" style="margin-top: 24px;">
                    <a class="btn" href="${pageContext.request.contextPath}/register.jsp"><i class="fa-solid fa-user-plus"></i> Start as a Student</a>
                    <a class="btn-secondary" href="${pageContext.request.contextPath}/login.jsp"><i class="fa-solid fa-right-to-bracket"></i> Use Demo Login</a>
                </div>
                <div class="metric-grid">
                    <div class="metric">
                        <div class="metric-value"><%= subjects.size() %>+</div>
                        <div class="metric-label">Curated subject tracks</div>
                    </div>
                    <div class="metric">
                        <div class="metric-value">Flexible</div>
                        <div class="metric-label">Online and home sessions</div>
                    </div>
                    <div class="metric">
                        <div class="metric-value">Simple</div>
                        <div class="metric-label">Bookings, edits, and payments</div>
                    </div>
                </div>
            </div>

            <div class="hero-visual hero-card">
                <div class="cover-art" style="background-image:url('${pageContext.request.contextPath}/assets/header.png');">
                    <div>
                        <h3>Structured support for every grade</h3>
                        <p>Grade-focused subjects, lesson pricing, and teacher dashboards ready to use.</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block" id="subjects">
            <div class="section-head">
                <div>
                    <h2>Featured Subjects</h2>
                    <p>Cleaned and populated with realistic demo lessons, tutors, and grade streams.</p>
                </div>
                <a class="btn-secondary" href="${pageContext.request.contextPath}/course.jsp">View all subjects</a>
            </div>
            <div class="grid-4">
                <%
                    int featured = Math.min(4, subjects.size());
                    for (int i = 0; i < featured; i++) {
                        Subject subject = subjects.get(i);
                %>
                <article class="card course-card">
                    <img class="subject-art" src="${pageContext.request.contextPath}/assets/<%= subject.getImage() %>" alt="<%= subject.getName() %>">
                    <div class="pill-row">
                        <span class="tag"><i class="fa-solid fa-layer-group"></i> <%= subject.getGrade() %></span>
                        <span class="tag"><i class="fa-solid fa-flask"></i> <%= subject.getStream() %></span>
                    </div>
                    <h3><%= subject.getName() %></h3>
                    <p><%= subject.getLessons().size() %> guided lessons with bookable schedules.</p>
                </article>
                <% } %>
            </div>
        </section>

        <section class="section-block">
            <div class="grid-3">
                <article class="card">
                    <span class="section-kicker"><i class="fa-solid fa-user-check"></i> Verified profiles</span>
                    <h3>Teacher details students can trust</h3>
                    <p>Each tutor is listed with a clear subject area and contact-ready profile so learners can choose with confidence.</p>
                </article>
                <article class="card">
                    <span class="section-kicker"><i class="fa-solid fa-calendar-check"></i> Flexible booking</span>
                    <h3>Simple lesson scheduling</h3>
                    <p>Students can select a lesson, confirm date and time, then manage edits or cancellations directly from their dashboard.</p>
                </article>
                <article class="card">
                    <span class="section-kicker"><i class="fa-solid fa-wallet"></i> Clean admin flow</span>
                    <h3>Track payments and users</h3>
                    <p>Admins can review student, tutor, and payment records from one consistent management area.</p>
                </article>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="footer-grid">
            <div>
                <h4>SmartTutor</h4>
                <p>Home and online tutoring support for Sri Lankan students, with practical demo data for subjects, teachers, bookings, and payments.</p>
            </div>
            <div>
                <h4>Quick Links</h4>
                <p><a href="${pageContext.request.contextPath}/course.jsp">Browse Subjects</a></p>
                <p><a href="${pageContext.request.contextPath}/viewTutors">Meet Tutors</a></p>
                <p><a href="${pageContext.request.contextPath}/login.jsp">Student Login</a></p>
            </div>
            <div>
                <h4>Contact</h4>
                <p><i class="fa-solid fa-phone"></i> +94 41 223 7788</p>
                <p><i class="fa-solid fa-envelope"></i> hello@smarttutor.lk</p>
                <p><i class="fa-solid fa-location-dot"></i> Matara, Sri Lanka</p>
            </div>
        </div>
    </footer>
</div>
<script src="${pageContext.request.contextPath}/script.js"></script>
</body>
</html>
