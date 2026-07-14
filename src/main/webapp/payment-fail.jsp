<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Failed</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content centered">
        <div class="hero-card" style="max-width: 760px; margin: 0 auto;">
            <span class="section-kicker"><i class="fa-solid fa-triangle-exclamation"></i> Something went wrong</span>
            <h1 class="section-title">We could not complete the booking.</h1>
            <p class="hero-copy" style="margin: 0 auto;">
                Please go back to the course page, review the lesson details, and try again.
            </p>
            <div class="inline-actions" style="justify-content: center; margin-top: 24px;">
                <a class="btn" href="${pageContext.request.contextPath}/course.jsp"><i class="fa-solid fa-arrow-left"></i> Return to Courses</a>
                <a class="btn-secondary" href="${pageContext.request.contextPath}/contact.jsp"><i class="fa-solid fa-headset"></i> Contact Support</a>
            </div>
        </div>
    </main>
</div>
</body>
</html>
