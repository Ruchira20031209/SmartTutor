<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Tutors</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-chalkboard-user"></i></span>
            Smart<span>Tutor</span>
        </a>
        <div class="header-actions">
            <a class="btn-secondary" href="${pageContext.request.contextPath}/viewTutors">Full tutor directory</a>
        </div>
    </header>
    <main class="content">
        <section class="section-block">
            <div class="section-head">
                <div>
                    <h1>Available Tutors</h1>
                    <p>Quick tutor listing from the legacy teacher route.</p>
                </div>
            </div>
            <c:choose>
                <c:when test="${empty tutors}">
                    <div class="empty-state">No tutors available at the moment.</div>
                </c:when>
                <c:otherwise>
                    <div class="grid-3">
                        <c:forEach var="tutor" items="${tutors}">
                            <article class="card">
                                <h3>${tutor.name}</h3>
                                <p><strong>Email:</strong> ${tutor.email}</p>
                                <a class="btn-secondary" href="${pageContext.request.contextPath}/contact.jsp">Contact Support</a>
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
