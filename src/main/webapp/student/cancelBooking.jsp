<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.net.URLDecoder" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cancel Booking</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    String bookingDataEncoded = request.getParameter("bookingData");
    String[] bookingDetails = null;
    String bookingData = null;
    if (bookingDataEncoded != null && !bookingDataEncoded.isEmpty()) {
        bookingData = URLDecoder.decode(bookingDataEncoded, "UTF-8");
        bookingDetails = bookingData.split("\\s*,\\s*");
    }
%>
<div class="page-shell page-shell--auth">
    <main class="content">
        <% if (bookingDetails == null || bookingDetails.length < 6) { %>
        <div class="empty-state">Booking details were not found.</div>
        <% } else { %>
        <div class="form-card" style="max-width: 760px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-ban"></i> Booking cancellation</span>
                    <h1>Cancel Booking</h1>
                    <p>Confirm before removing this session from your dashboard.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/student/student-details.jsp">Keep Booking</a>
            </div>

            <div class="card">
                <p><strong>Subject:</strong> <%= bookingDetails[1] %></p>
                <p><strong>Lesson:</strong> <%= bookingDetails[2] %></p>
                <p><strong>Date:</strong> <%= bookingDetails[3] %></p>
                <p><strong>Time:</strong> <%= bookingDetails[4] %></p>
                <p><strong>Payment Method:</strong> <%= bookingDetails[5] %></p>
            </div>

            <form action="${pageContext.request.contextPath}/cancelBookingAction" method="post" class="form-grid">
                <input type="hidden" name="bookingData" value="<%= bookingData %>">
                <div class="field field--full">
                    <button class="btn-danger full-width" type="submit"><i class="fa-solid fa-trash"></i> Confirm Cancellation</button>
                </div>
            </form>
        </div>
        <% } %>
    </main>
</div>
</body>
</html>
