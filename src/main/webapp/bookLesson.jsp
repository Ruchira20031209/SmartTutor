<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Lesson</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    String subjectName = request.getParameter("subjectName");
    String lessonName = request.getParameter("lessonName");
    String lessonPrice = request.getParameter("lessonPrice");
    String currentUser = session.getAttribute("userName") == null ? "Student" : session.getAttribute("userName").toString();
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-calendar-days"></i></span>
            Smart<span>Tutor</span>
        </a>
        <div class="header-actions">
            <a class="btn-ghost" href="${pageContext.request.contextPath}/course.jsp"><i class="fa-solid fa-arrow-left"></i> Back to Courses</a>
        </div>
    </header>

    <main class="content">
        <% if (subjectName == null || lessonName == null || lessonPrice == null) { %>
        <div class="empty-state">
            Choose a course lesson first, then continue here to confirm your booking.
        </div>
        <% } else { %>
        <section class="split">
            <div class="panel booking-card">
                <span class="section-kicker"><i class="fa-solid fa-file-signature"></i> Booking summary</span>
                <h1 style="margin: 8px 0 6px;">Confirm Your Lesson</h1>
                <p class="section-copy">Review the lesson details before selecting a date, time, and payment method.</p>
                <div class="card">
                    <h3>Student</h3>
                    <p><%= currentUser %></p>
                </div>
                <div class="card">
                    <h3>Subject</h3>
                    <p><%= subjectName %></p>
                </div>
                <div class="card">
                    <h3>Lesson</h3>
                    <p><%= lessonName %></p>
                </div>
                <div class="card">
                    <h3>Price</h3>
                    <p>LKR <%= lessonPrice %></p>
                </div>
            </div>

            <div class="form-card">
                <div class="section-head">
                    <div>
                        <h2>Schedule the Session</h2>
                        <p>The payment record will be created automatically after you confirm.</p>
                    </div>
                </div>

                <form action="${pageContext.request.contextPath}/bookLesson" method="post" class="form-grid">
                    <input type="hidden" name="subjectName" value="<%= subjectName %>">
                    <input type="hidden" name="lessonName" value="<%= lessonName %>">
                    <input type="hidden" name="lessonPrice" value="<%= lessonPrice %>">

                    <div class="field field--full">
                        <label for="bookingDate">Date</label>
                        <input id="bookingDate" name="bookingDate" type="date" required>
                    </div>
                    <div class="field field--full">
                        <label for="bookingTime">Time</label>
                        <input id="bookingTime" name="bookingTime" type="time" required>
                    </div>
                    <div class="field field--full">
                        <label for="paymentMethod">Payment Method</label>
                        <select id="paymentMethod" name="paymentMethod" required>
                            <option value="creditCard">Credit Card</option>
                            <option value="paypal">PayPal</option>
                            <option value="bankTransfer">Bank Transfer</option>
                        </select>
                    </div>
                    <div class="field field--full">
                        <button class="btn full-width" type="submit"><i class="fa-solid fa-circle-check"></i> Confirm Booking</button>
                    </div>
                </form>
            </div>
        </section>
        <% } %>
    </main>
</div>
</body>
</html>
