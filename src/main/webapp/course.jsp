<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Subject" %>
<%@ page import="com.Smarttutor.service.SubjectService" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Courses</title>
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
            <a class="btn-ghost" href="${pageContext.request.contextPath}/payment"><i class="fa-solid fa-receipt"></i> Payments</a>
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-layer-group"></i> Subject catalogue</span>
                    <h1>Browse Courses</h1>
                    <p>Search by subject name or filter by grade and stream.</p>
                </div>
            </div>

            <div class="form-card">
                <div class="form-grid">
                    <div class="field">
                        <label for="courseSearch">Search Subject</label>
                        <input id="courseSearch" type="text" placeholder="Type Mathematics, English, Chemistry...">
                    </div>
                    <div class="field">
                        <label for="gradeFilter">Grade</label>
                        <select id="gradeFilter">
                            <option value="">All grades</option>
                            <option value="grade 9">Grade 9</option>
                            <option value="grade 10">Grade 10</option>
                            <option value="grade 11">Grade 11</option>
                            <option value="grade 12">Grade 12</option>
                        </select>
                    </div>
                    <div class="field">
                        <label for="streamFilter">Stream</label>
                        <select id="streamFilter">
                            <option value="">All streams</option>
                            <option value="science">Science</option>
                            <option value="commerce">Commerce</option>
                            <option value="arts">Arts</option>
                            <option value="technology">Technology</option>
                        </select>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="grid-3" id="courseGrid">
                <% for (Subject subject : subjects) {
                    String detailUrl = request.getContextPath()
                            + "/course-details.jsp?subjectName=" + URLEncoder.encode(subject.getName(), "UTF-8")
                            + "&grade=" + URLEncoder.encode(subject.getGrade(), "UTF-8")
                            + "&stream=" + URLEncoder.encode(subject.getStream(), "UTF-8");
                %>
                <article class="card course-card course-item"
                         data-name="<%= subject.getName().toLowerCase() %>"
                         data-grade="<%= subject.getGrade().toLowerCase() %>"
                         data-stream="<%= subject.getStream().toLowerCase() %>">
                    <img class="subject-art" src="${pageContext.request.contextPath}/assets/<%= subject.getImage() %>" alt="<%= subject.getName() %>">
                    <div class="pill-row">
                        <span class="tag"><i class="fa-solid fa-school"></i> <%= subject.getGrade() %></span>
                        <span class="tag"><i class="fa-solid fa-bookmark"></i> <%= subject.getStream() %></span>
                    </div>
                    <h3><%= subject.getName() %></h3>
                    <p><strong>Tutor:</strong> <%= subject.getTutorEmail() %></p>
                    <p><%= subject.getLessons().size() %> lessons with ready-to-book pricing.</p>
                    <a class="btn-secondary" href="<%= detailUrl %>"><i class="fa-solid fa-circle-info"></i> View Details</a>
                </article>
                <% } %>
            </div>
            <div class="empty-state hidden" id="courseEmpty">
                No subjects matched your search. Try a different grade or stream filter.
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="footer-grid">
            <div>
                <h4>Need help choosing?</h4>
                <p>Browse tutor profiles to compare who teaches each subject before booking your first lesson.</p>
            </div>
            <div>
                <h4>Next Steps</h4>
                <p><a href="${pageContext.request.contextPath}/viewTutors">Open Tutor Directory</a></p>
                <p><a href="${pageContext.request.contextPath}/student/student-details.jsp">Check My Dashboard</a></p>
            </div>
            <div>
                <h4>Support</h4>
                <p><i class="fa-solid fa-phone"></i> +94 41 223 7788</p>
                <p><i class="fa-solid fa-envelope"></i> support@smarttutor.lk</p>
            </div>
        </div>
    </footer>
</div>

<script src="${pageContext.request.contextPath}/script.js"></script>
<script>
    const courseSearch = document.getElementById("courseSearch");
    const gradeFilter = document.getElementById("gradeFilter");
    const streamFilter = document.getElementById("streamFilter");
    const courseItems = document.querySelectorAll(".course-item");
    const courseEmpty = document.getElementById("courseEmpty");

    function filterCourses() {
        const searchText = courseSearch.value.trim().toLowerCase();
        const selectedGrade = gradeFilter.value;
        const selectedStream = streamFilter.value;
        let visibleCount = 0;

        courseItems.forEach((item) => {
            const matchesSearch = item.dataset.name.includes(searchText);
            const matchesGrade = !selectedGrade || item.dataset.grade === selectedGrade;
            const matchesStream = !selectedStream || item.dataset.stream === selectedStream;
            const shouldShow = matchesSearch && matchesGrade && matchesStream;
            item.classList.toggle("hidden", !shouldShow);
            if (shouldShow) visibleCount += 1;
        });

        courseEmpty.classList.toggle("hidden", visibleCount !== 0);
    }

    courseSearch.addEventListener("input", filterCourses);
    gradeFilter.addEventListener("change", filterCourses);
    streamFilter.addEventListener("change", filterCourses);
</script>
</body>
</html>
