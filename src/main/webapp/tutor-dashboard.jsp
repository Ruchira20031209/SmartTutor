<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tutor Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/tutor-dashboard">
            <span class="brand-mark"><i class="fa-solid fa-user-pen"></i></span>
            Smart<span>Tutor</span>
        </a>
        <div class="header-actions">
            <a class="btn-secondary" href="${pageContext.request.contextPath}/addSubject.jsp"><i class="fa-solid fa-plus"></i> Add Subject</a>
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="split">
                <div class="panel profile-card">
                    <span class="section-kicker"><i class="fa-solid fa-id-badge"></i> Tutor profile</span>
                    <h1 style="margin: 8px 0 6px;"><%= session.getAttribute("userName") %></h1>
                    <p class="section-copy"><strong>Email:</strong> <%= session.getAttribute("userEmail") %></p>
                </div>
                <div class="panel">
                    <span class="section-kicker"><i class="fa-solid fa-chart-column"></i> Workspace summary</span>
                    <div class="metric-grid">
                        <div class="metric">
                            <div class="metric-value">${mySubjects.size()}</div>
                            <div class="metric-label">Managed subjects</div>
                        </div>
                        <div class="metric">
                            <div class="metric-value">Ready</div>
                            <div class="metric-label">Edit and delete controls fixed</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="section-head">
                <div>
                    <h2>My Subjects</h2>
                    <p>Each subject includes grade, stream, and lesson pricing.</p>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty mySubjects}">
                    <div class="empty-state">No subjects found yet. Add your first subject to get started.</div>
                </c:when>
                <c:otherwise>
                    <div class="grid-2">
                        <c:forEach var="subject" items="${mySubjects}">
                            <article class="card">
                                <div class="pill-row">
                                    <span class="tag">${subject.grade}</span>
                                    <span class="tag">${subject.stream}</span>
                                </div>
                                <h3>${subject.name}</h3>
                                <ul class="list">
                                    <c:forEach var="lesson" items="${subject.lessons}">
                                        <li>${lesson.lessonName} - LKR ${lesson.price}</li>
                                    </c:forEach>
                                </ul>
                                <div class="inline-actions">
                                    <a class="btn-secondary" href="${pageContext.request.contextPath}/editSubject?name=${subject.name}&grade=${subject.grade}&stream=${subject.stream}">Edit</a>
                                    <a class="btn-danger" href="${pageContext.request.contextPath}/deleteSubject?name=${subject.name}&grade=${subject.grade}&stream=${subject.stream}" onclick="return confirm('Delete this subject?');">Delete</a>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </main>
</div>
</body>
</html>
