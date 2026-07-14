<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.Smarttutor.model.Payment" %>
<%@ page import="com.Smarttutor.service.PaymentService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Payments</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<%
    List<Payment> payments = (List<Payment>) request.getAttribute("payments");
    if (payments == null) {
        payments = new PaymentService().getAllPayments();
    }
%>
<div class="page-shell">
    <header class="site-header">
        <a class="brand" href="${pageContext.request.contextPath}/admin/userlist">
            <span class="brand-mark"><i class="fa-solid fa-screwdriver-wrench"></i></span>
            Smart<span>Tutor</span>
        </a>
        <div class="header-actions">
            <a class="btn-secondary" href="${pageContext.request.contextPath}/admin/userlist"><i class="fa-solid fa-arrow-left"></i> Admin Dashboard</a>
            <a class="btn" href="${pageContext.request.contextPath}/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>
    </header>

    <main class="content">
        <section class="section-block">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-money-check-dollar"></i> Admin payments</span>
                    <h1>Manage Payments</h1>
                    <p>Review statuses and update or delete payment records from one place.</p>
                </div>
            </div>

            <% if (payments == null || payments.isEmpty()) { %>
            <div class="empty-state">There are no payment records yet.</div>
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
                        <th>Student</th>
                        <th>Actions</th>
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
                        <td><%= payment.getStudentName() %></td>
                        <td>
                            <div class="inline-actions">
                                <a class="btn-secondary" href="${pageContext.request.contextPath}/editPayment?paymentId=<%= payment.getPaymentId() %>">Edit</a>
                                <a class="btn-danger" href="${pageContext.request.contextPath}/deletePayment?paymentId=<%= payment.getPaymentId() %>" onclick="return confirm('Delete this payment record?');">Delete</a>
                            </div>
                        </td>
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
