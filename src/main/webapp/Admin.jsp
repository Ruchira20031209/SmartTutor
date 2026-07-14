<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/admin/userlist">
            <span class="brand-mark"><i class="fa-solid fa-user-shield"></i></span>
            Smart<span>Tutor</span>
        </a>
        <div class="header-actions">
            <a class="btn-secondary" href="${pageContext.request.contextPath}/viewPayments"><i class="fa-solid fa-money-check-dollar"></i> Manage Payments</a>
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-gauge-high"></i> Admin overview</span>
                    <h1>User Management</h1>
                    <p>Review students, tutors, and admins with a cleaner layout and consistent controls.</p>
                </div>
            </div>

            <div class="metric-grid">
                <div class="metric">
                    <div class="metric-value">${users.size()}</div>
                    <div class="metric-label">Students</div>
                </div>
                <div class="metric">
                    <div class="metric-value">${tutors.size()}</div>
                    <div class="metric-label">Tutors</div>
                </div>
                <div class="metric">
                    <div class="metric-value">${admins.size()}</div>
                    <div class="metric-label">Admins</div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="panel">
                <div class="section-head">
                    <div>
                        <h2>Students</h2>
                        <p>Registered student accounts.</p>
                    </div>
                </div>
                <div class="table-wrap">
                    <table class="data-table">
                        <thead>
                        <tr>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="user" items="${users}">
                            <tr>
                                <td>${user.username}</td>
                                <td>${user.email}</td>
                                <td>
                                    <div class="inline-actions">
                                        <a class="btn-secondary" href="${pageContext.request.contextPath}/admin/editUser?username=${user.username}&role=student">Edit</a>
                                        <a class="btn-danger" href="${pageContext.request.contextPath}/admin/deleteUser?username=${user.username}&role=student" onclick="return confirm('Delete this student?');">Delete</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="panel">
                <div class="section-head">
                    <div>
                        <h2>Tutors</h2>
                        <p>Tutor records with subject expertise.</p>
                    </div>
                    <a class="btn" href="${pageContext.request.contextPath}/addTutor"><i class="fa-solid fa-user-plus"></i> Add Tutor</a>
                </div>
                <div class="table-wrap">
                    <table class="data-table">
                        <thead>
                        <tr>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Subject</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="tutor" items="${tutors}">
                            <tr>
                                <td>${tutor.username}</td>
                                <td>${tutor.email}</td>
                                <td>${tutor.subject}</td>
                                <td>
                                    <div class="inline-actions">
                                        <a class="btn-secondary" href="${pageContext.request.contextPath}/admin/editUser?username=${tutor.username}&role=tutor">Edit</a>
                                        <a class="btn-danger" href="${pageContext.request.contextPath}/admin/deleteUser?username=${tutor.username}&role=tutor" onclick="return confirm('Delete this tutor?');">Delete</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="panel">
                <div class="section-head">
                    <div>
                        <h2>Admins</h2>
                        <p>Platform administrators.</p>
                    </div>
                </div>
                <div class="table-wrap">
                    <table class="data-table">
                        <thead>
                        <tr>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="admin" items="${admins}">
                            <tr>
                                <td>${admin.username}</td>
                                <td>${admin.email}</td>
                                <td>
                                    <div class="inline-actions">
                                        <a class="btn-secondary" href="${pageContext.request.contextPath}/admin/editUser?username=${admin.username}&role=admin">Edit</a>
                                        <a class="btn-danger" href="${pageContext.request.contextPath}/admin/deleteUser?username=${admin.username}&role=admin" onclick="return confirm('Delete this admin?');">Delete</a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </section>
    </main>
</div>
</body>
</html>
