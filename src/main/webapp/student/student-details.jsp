<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Booking" %>
<%@ page import="com.Smarttutor.model.Payment" %>
<%@ page import="com.Smarttutor.service.BookingService" %>
<%@ page import="com.Smarttutor.service.PaymentService" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    String studentName = session.getAttribute("userName") == null ? "" : session.getAttribute("userName").toString();
    String studentEmail = session.getAttribute("userEmail") == null ? "" : session.getAttribute("userEmail").toString();
    List<Booking> allBookings = new BookingService().getAllBookings();
    List<Booking> studentBookings = new ArrayList<>();
    for (Booking booking : allBookings) {
        if (booking.getStudentName().equalsIgnoreCase(studentName)) {
            studentBookings.add(booking);
        }
    }
    List<Payment> studentPayments = new PaymentService().getPaymentsByStudent(studentName);
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-id-card"></i></span>
            Smart<span>Tutor</span>
        </a>
        <button class="menu-toggle" type="button"><i class="fa-solid fa-bars"></i></button>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/home.jsp">Home</a>
            <a href="${pageContext.request.contextPath}/course.jsp">Courses</a>
            <a href="${pageContext.request.contextPath}/viewTutors">Tutors</a>
            <a href="${pageContext.request.contextPath}/contact.jsp">Contact</a>
            <a class="is-active" href="${pageContext.request.contextPath}/student/student-details.jsp">Dashboard</a>
        </nav>
        <div class="header-actions">
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="split">
                <div class="panel profile-card">
                    <span class="section-kicker"><i class="fa-solid fa-user"></i> Student profile</span>
                    <h1 style="margin: 8px 0 6px;"><%= studentName %></h1>
                    <p class="section-copy"><strong>Email:</strong> <%= studentEmail %></p>
                    <div class="inline-actions" style="margin-top: 18px;">
                        <a class="btn-secondary" href="${pageContext.request.contextPath}/student/editinfo.jsp"><i class="fa-solid fa-pen"></i> Update Profile</a>
                        <a class="btn" href="${pageContext.request.contextPath}/payment"><i class="fa-solid fa-receipt"></i> View Payments</a>
                    </div>
                </div>
                <div class="panel">
                    <span class="section-kicker"><i class="fa-solid fa-chart-simple"></i> Quick stats</span>
                    <div class="metric-grid">
                        <div class="metric">
                            <div class="metric-value"><%= studentBookings.size() %></div>
                            <div class="metric-label">Booked sessions</div>
                        </div>
                        <div class="metric">
                            <div class="metric-value"><%= studentPayments.size() %></div>
                            <div class="metric-label">Payment records</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-block">
            <div class="section-head">
                <div>
                    <h2>My Booked Sessions</h2>
                    <p>Edit or cancel a session if your plans change.</p>
                </div>
            </div>

            <% if (studentBookings.isEmpty()) { %>
            <div class="empty-state">You have not booked any sessions yet.</div>
            <% } else { %>
            <div class="grid-2">
                <% for (Booking booking : studentBookings) {
                    String encodedBooking = URLEncoder.encode(booking.toCsv(), "UTF-8");
                %>
                <article class="card booking-card">
                    <div class="pill-row">
                        <span class="tag"><%= booking.getSubjectName() %></span>
                        <span class="tag"><%= booking.getPaymentMethod() %></span>
                    </div>
                    <h3><%= booking.getLessonName() %></h3>
                    <p><strong>Date:</strong> <%= booking.getBookingDate() %></p>
                    <p><strong>Time:</strong> <%= booking.getBookingTime() %></p>
                    <div class="inline-actions">
                        <a class="btn-secondary" href="${pageContext.request.contextPath}/student/editBooking.jsp?bookingData=<%= encodedBooking %>">Edit</a>
                        <a class="btn-danger" href="${pageContext.request.contextPath}/student/cancelBooking.jsp?bookingData=<%= encodedBooking %>">Cancel</a>
                    </div>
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
