<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Subject" %>
<%@ page import="com.Smarttutor.model.Tutor" %>
<%@ page import="com.Smarttutor.service.SubjectService" %>
<%@ page import="com.Smarttutor.service.TutorService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    SubjectService subjectService = new SubjectService();
    TutorService tutorService = new TutorService();
    List<Subject> subjects = subjectService.getAllSubjects();
    List<Tutor> tutors = tutorService.getTutorsSortedBySubject();
    String currentUser = session.getAttribute("userName") == null ? "Student" : session.getAttribute("userName").toString();
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-book-open-reader"></i></span>
            Smart<span>Tutor</span>
        </a>
        <button class="menu-toggle" type="button"><i class="fa-solid fa-bars"></i></button>
        <nav class="nav-links">
            <a class="is-active" href="${pageContext.request.contextPath}/home.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/course.jsp">Courses</a>
            <a href="${pageContext.request.contextPath}/viewTutors">Tutors</a>
            <a href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
            <a href="${pageContext.request.contextPath}/student/student-details.jsp">Dashboard</a>
        </nav>
        <div class="header-actions">
            <a class="btn-ghost" href="${pageContext.request.contextPath}/student/student-details.jsp"><i class="fa-solid fa-id-card"></i> My Dashboard</a>
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="hero">
            <div class="hero-card">
                <span class="section-kicker"><i class="fa-solid fa-sparkles"></i> Welcome back</span>
                <h1 class="section-title">Hi <%= currentUser %>, your next lesson is ready to be planned.</h1>
                <p class="hero-copy">
                    Explore updated subject catalogs, compare tutors by expertise, and manage your bookings and payments using the same polished SmartTutor experience across every page.
                </p>
                <div class="inline-actions" style="margin-top: 24px;">
                    <a class="btn" href="${pageContext.request.contextPath}/course.jsp"><i class="fa-solid fa-magnifying-glass"></i> Browse Courses</a>
                    <a class="btn-secondary" href="${pageContext.request.contextPath}/viewTutors"><i class="fa-solid fa-chalkboard-user"></i> Meet Tutors</a>
                </div>
                <div class="metric-grid">
                    <div class="metric">
                        <div class="metric-value"><%= subjects.size() %></div>
                        <div class="metric-label">Subjects available now</div>
                    </div>
                    <div class="metric">
                        <div class="metric-value"><%= tutors.size() %></div>
                        <div class="metric-label">Demo tutors in the system</div>
                    </div>
                    <div class="metric">
                        <div class="metric-value">1 place</div>
                        <div class="metric-label">For bookings and payments</div>
                    </div>
                </div>
            </div>

            <div class="hero-card hero-visual">
                <div class="cover-art" style="background-image:url('${pageContext.request.contextPath}/assets/header-2.jpg');">
                    <div>
                        <h3>Plan smarter study weeks</h3>
                        <p>Build a balanced routine with targeted tutoring for each subject and exam season.</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="section-head">
                <div>
                    <h2>Popular Subject Tracks</h2>
                    <p>Every subject now includes cleaner demo lessons, better structure, and clearer tutor ownership.</p>
                </div>
            </div>
            <div class="grid-3">
                <%
                    int homeSubjectCount = Math.min(6, subjects.size());
                    for (int i = 0; i < homeSubjectCount; i++) {
                        Subject subject = subjects.get(i);
                %>
                <article class="card course-card">
                    <img class="subject-art" src="${pageContext.request.contextPath}/assets/<%= subject.getImage() %>" alt="<%= subject.getName() %>">
                    <div class="pill-row">
                        <span class="tag"><%= subject.getGrade() %></span>
                        <span class="tag"><%= subject.getStream() %></span>
                    </div>
                    <h3><%= subject.getName() %></h3>
                    <p><%= subject.getLessons().size() %> lessons with bookable pricing and teacher matching.</p>
                    <a class="btn-secondary" href="${pageContext.request.contextPath}/course.jsp">See details</a>
                </article>
                <% } %>
            </div>
        </section>

        <section class="section-block">
            <div class="grid-3">
                <article class="card">
                    <h3><i class="fa-solid fa-clipboard-list"></i> Organised records</h3>
                    <p>Your dashboard shows student info, bookings, and payment history without bouncing between mismatched page styles.</p>
                </article>
                <article class="card">
                    <h3><i class="fa-solid fa-user-group"></i> Better tutor discovery</h3>
                    <p>Teachers are now listed with subject expertise and contact-ready details so students can compare options quickly.</p>
                </article>
                <article class="card">
                    <h3><i class="fa-solid fa-circle-check"></i> Consistent look and feel</h3>
                    <p>The same SmartTutor theme now runs through student, tutor, admin, and authentication pages for a cleaner project structure.</p>
                </article>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="footer-grid">
            <div>
                <h4>Study Support</h4>
                <p>Need to review bookings, update your profile, or see your payment history? Everything is linked from your dashboard.</p>
            </div>
            <div>
                <h4>Go To</h4>
                <p><a href="${pageContext.request.contextPath}/student/student-details.jsp">Student Dashboard</a></p>
                <p><a href="${pageContext.request.contextPath}/payment">Payment History</a></p>
                <p><a href="${pageContext.request.contextPath}/viewTutors">Tutor Directory</a></p>
            </div>
            <div>
                <h4>Support</h4>
                <p><i class="fa-solid fa-phone"></i> +94 41 223 7788</p>
                <p><i class="fa-solid fa-envelope"></i> support@smarttutor.lk</p>
                <p><i class="fa-solid fa-clock"></i> Mon - Sat, 8.00 AM - 7.00 PM</p>
            </div>
        </div>
    </footer>
</div>
<script src="${pageContext.request.contextPath}/script.js"></script>
</body>
</html>
