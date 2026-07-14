<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmed</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content centered">
        <div class="hero-card" style="max-width: 760px; margin: 0 auto;">
            <span class="section-kicker"><i class="fa-solid fa-circle-check"></i> Success</span>
            <h1 class="section-title">Your booking and payment record were created successfully.</h1>
            <p class="hero-copy" style="margin: 0 auto;">
                Payment reference:
                <strong><%= request.getParameter("paymentId") == null ? "Generated in history" : request.getParameter("paymentId") %></strong>
            </p>
            <div class="inline-actions" style="justify-content: center; margin-top: 24px;">
                <a class="btn" href="${pageContext.request.contextPath}/student/student-details.jsp"><i class="fa-solid fa-id-card"></i> Open Dashboard</a>
                <a class="btn-secondary" href="${pageContext.request.contextPath}/payment"><i class="fa-solid fa-receipt"></i> View Payments</a>
            </div>
        </div>
    </main>
</div>
</body>
</html>
