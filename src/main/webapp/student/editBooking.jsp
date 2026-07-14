<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.net.URLDecoder" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Booking</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    String bookingDataEncoded = request.getParameter("bookingData");
    String[] bookingDetails = null;
    if (bookingDataEncoded != null && !bookingDataEncoded.isEmpty()) {
        String bookingData = URLDecoder.decode(bookingDataEncoded, "UTF-8");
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
                    <span class="section-kicker"><i class="fa-solid fa-calendar-pen"></i> Booking update</span>
                    <h1>Edit Booking</h1>
                    <p>Adjust the date, time, or payment method for your scheduled lesson.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/student/student-details.jsp">Back to Dashboard</a>
            </div>

            <form action="${pageContext.request.contextPath}/editBooking" method="post" class="form-grid">
                <input type="hidden" name="originalBookingData" value="<%= URLDecoder.decode(bookingDataEncoded, "UTF-8") %>">
                <input type="hidden" name="subjectName" value="<%= bookingDetails[1] %>">

                <div class="field field--full">
                    <label>Subject</label>
                    <input type="text" value="<%= bookingDetails[1] %>" readonly>
                </div>
                <div class="field field--full">
                    <label for="lessonName">Lesson</label>
                    <input id="lessonName" name="lessonName" type="text" value="<%= bookingDetails[2] %>" readonly>
                </div>
                <div class="field">
                    <label for="bookingDate">Date</label>
                    <input id="bookingDate" name="bookingDate" type="date" value="<%= bookingDetails[3] %>" required>
                </div>
                <div class="field">
                    <label for="bookingTime">Time</label>
                    <input id="bookingTime" name="bookingTime" type="time" value="<%= bookingDetails[4] %>" required>
                </div>
                <div class="field field--full">
                    <label for="paymentMethod">Payment Method</label>
                    <select id="paymentMethod" name="paymentMethod" required>
                        <option value="creditCard" <%= "creditCard".equals(bookingDetails[5]) ? "selected" : "" %>>Credit Card</option>
                        <option value="paypal" <%= "paypal".equals(bookingDetails[5]) ? "selected" : "" %>>PayPal</option>
                        <option value="bankTransfer" <%= "bankTransfer".equals(bookingDetails[5]) ? "selected" : "" %>>Bank Transfer</option>
                    </select>
                </div>
                <div class="field field--full">
                    <button class="btn full-width" type="submit"><i class="fa-solid fa-floppy-disk"></i> Save Booking Changes</button>
                </div>
            </form>
        </div>
        <% } %>
    </main>
</div>
</body>
</html>
