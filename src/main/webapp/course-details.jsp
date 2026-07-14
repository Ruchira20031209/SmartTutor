<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Lesson" %>
<%@ page import="com.Smarttutor.model.Subject" %>
<%@ page import="com.Smarttutor.service.SubjectService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Details</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    String subjectName = request.getParameter("subjectName");
    String grade = request.getParameter("grade");
    String stream = request.getParameter("stream");
    SubjectService subjectService = new SubjectService();
    List<Subject> subjects = subjectService.getAllSubjects();
    Subject selectedSubject = null;

    for (Subject subject : subjects) {
        if (subject.getName().equalsIgnoreCase(subjectName)
                && subject.getGrade().equalsIgnoreCase(grade)
                && subject.getStream().equalsIgnoreCase(stream)) {
            selectedSubject = subject;
            break;
        }
    }
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-book-open"></i></span>
            Smart<span>Tutor</span>
        </a>
        <button class="menu-toggle" type="button"><i class="fa-solid fa-bars"></i></button>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/home.jsp">Home</a>
            <a class="is-active" href="${pageContext.request.contextPath}/course.jsp">Courses</a>
            <a href="${pageContext.request.contextPath}/viewTutors">Tutors</a>
            <a href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
            <a href="${pageContext.request.contextPath}/student/student-details.jsp">Dashboard</a>
        </nav>
        <div class="header-actions">
            <a class="btn-secondary" href="${pageContext.request.contextPath}/course.jsp"><i class="fa-solid fa-arrow-left"></i> Back to Courses</a>
        </div>
    </header>

    <main class="content">
        <% if (selectedSubject == null) { %>
        <div class="empty-state">
            This subject could not be found. Go back to the course list and choose another subject.
        </div>
        <% } else { %>
        <section class="hero">
            <div class="hero-card">
                <span class="section-kicker"><i class="fa-solid fa-circle-info"></i> Subject details</span>
                <h1 class="section-title"><%= selectedSubject.getName() %></h1>
                <p class="hero-copy">
                    A curated subject track for <strong><%= selectedSubject.getGrade() %></strong> in the
                    <strong><%= selectedSubject.getStream() %></strong> stream, managed by tutor
                    <strong><%= selectedSubject.getTutorEmail() %></strong>.
                </p>
                <div class="pill-row" style="margin-top: 18px;">
                    <span class="tag"><i class="fa-solid fa-school"></i> <%= selectedSubject.getGrade() %></span>
                    <span class="tag"><i class="fa-solid fa-flask"></i> <%= selectedSubject.getStream() %></span>
                    <span class="tag"><i class="fa-solid fa-layer-group"></i> <%= selectedSubject.getLessons().size() %> lessons</span>
                </div>
            </div>
            <div class="hero-card hero-visual">
                <div class="cover-art" style="background-image:url('${pageContext.request.contextPath}/assets/<%= selectedSubject.getImage() %>');">
                    <div>
                        <h3>Choose a lesson and continue to booking</h3>
                        <p>Every lesson has a clear price so students can plan before confirming.</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="split">
                <div class="panel">
                    <div class="section-head">
                        <div>
                            <h2>Lesson Outline</h2>
                            <p>Select one lesson to continue to booking.</p>
                        </div>
                    </div>
                    <div class="table-wrap">
                        <table class="data-table">
                            <thead>
                            <tr>
                                <th>Lesson</th>
                                <th>Price</th>
                            </tr>
                            </thead>
                            <tbody>
                            <% for (Lesson lesson : selectedSubject.getLessons()) { %>
                            <tr>
                                <td><%= lesson.getLessonName() %></td>
                                <td>LKR <%= String.format("%.2f", lesson.getPrice()) %></td>
                            </tr>
                            <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="form-card">
                    <div class="section-head">
                        <div>
                            <h2>Continue to Booking</h2>
                            <p>Pick the lesson you want to schedule now.</p>
                        </div>
                    </div>
                    <form action="${pageContext.request.contextPath}/bookLesson.jsp" method="get" class="form-grid">
                        <input type="hidden" name="subjectName" value="<%= selectedSubject.getName() %>">
                        <input type="hidden" name="lessonName" id="lessonName" value="<%= selectedSubject.getLessons().get(0).getLessonName() %>">
                        <input type="hidden" name="lessonPrice" id="lessonPrice" value="<%= selectedSubject.getLessons().get(0).getPrice() %>">

                        <div class="field field--full">
                            <label for="lessonSelect">Choose Lesson</label>
                            <select id="lessonSelect">
                                <% for (Lesson lesson : selectedSubject.getLessons()) { %>
                                <option value="<%= lesson.getLessonName() %>"
                                        data-lesson-name="<%= lesson.getLessonName() %>"
                                        data-lesson-price="<%= lesson.getPrice() %>">
                                    <%= lesson.getLessonName() %> - LKR <%= String.format("%.2f", lesson.getPrice()) %>
                                </option>
                                <% } %>
                            </select>
                        </div>
                        <div class="notice success">
                            Selected lesson: <strong id="lessonLabel"><%= selectedSubject.getLessons().get(0).getLessonName() %></strong><br>
                            Price: <strong>LKR <span id="lessonPriceLabel"><%= selectedSubject.getLessons().get(0).getPrice() %></span></strong>
                        </div>
                        <div class="field field--full">
                            <button class="btn full-width" type="submit"><i class="fa-solid fa-calendar-check"></i> Continue to Booking</button>
                        </div>
                    </form>
                </div>
            </div>
        </section>
        <% } %>
    </main>
</div>
<script src="${pageContext.request.contextPath}/script.js"></script>
</body>
</html>
