<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Payment" %>
<%@ page import="com.Smarttutor.service.PaymentService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment History</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    List<Payment> payments = (List<Payment>) request.getAttribute("payments");
    if (payments == null) {
        String studentName = session.getAttribute("userName") == null ? "" : session.getAttribute("userName").toString();
        payments = new PaymentService().getPaymentsByStudent(studentName);
    }
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/home.jsp">
            <span class="brand-mark"><i class="fa-solid fa-wallet"></i></span>
            Smart<span>Tutor</span>
        </a>
        <div class="header-actions">
            <a class="btn-ghost" href="${pageContext.request.contextPath}/student/student-details.jsp"><i class="fa-solid fa-id-card"></i> Dashboard</a>
            <a class="btn-secondary" href="${pageContext.request.contextPath}/course.jsp"><i class="fa-solid fa-book-open"></i> Browse More Lessons</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-file-invoice-dollar"></i> Student records</span>
                    <h1>Payment History</h1>
                    <p>Your completed and pending tutoring payments are listed here.</p>
                </div>
            </div>

            <% if (payments == null || payments.isEmpty()) { %>
            <div class="empty-state">No payment records found yet. Book your first lesson to create one.</div>
            <% } else { %>
            <div class="table-wrap">
                <table class="data-table">
                    <thead>
                    <tr>
                        <th>Payment ID</th>
                        <th>Lesson</th>
                        <th>Amount</th>
                        <th>Method</th>
                        <th>Status</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% for (Payment payment : payments) { %>
                    <tr>
                        <td><%= payment.getPaymentId() %></td>
                        <td><%= payment.getLessonName() %></td>
                        <td>LKR <%= String.format("%.2f", payment.getAmount()) %></td>
                        <td><%= payment.getPaymentMethod() %></td>
                        <td><span class="tag"><%= payment.getStatus() %></span></td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
            <% } %>
        </section>
    </main>
</div>
</body>
</html>
