<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Payment</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="page-shell page-shell--auth">
    <main class="content">
        <div class="form-card" style="max-width: 760px; margin: 0 auto;">
            <div class="section-head">
                <div>
                    <span class="section-kicker"><i class="fa-solid fa-pen-to-square"></i> Admin action</span>
                    <h1>Edit Payment</h1>
                    <p>Update the payment status while keeping lesson and amount information read-only.</p>
                </div>
                <a class="btn-ghost" href="${pageContext.request.contextPath}/viewPayments">Back to payments</a>
            </div>

            <c:choose>
                <c:when test="${empty payment}">
                    <div class="empty-state">Payment record not found.</div>
                </c:when>
                <c:otherwise>
                    <form action="${pageContext.request.contextPath}/editPayment" method="post" class="form-grid">
                        <input type="hidden" name="paymentId" value="${payment.paymentId}">
                        <div class="field">
                            <label>Lesson</label>
                            <input type="text" name="lessonName" value="${payment.lessonName}" readonly>
                        </div>
                        <div class="field">
                            <label>Amount</label>
                            <input type="number" step="0.01" name="amount" value="${payment.amount}" readonly>
                        </div>
                        <div class="field">
                            <label>Payment Method</label>
                            <input type="text" name="paymentMethod" value="${payment.paymentMethod}" readonly>
                        </div>
                        <div class="field">
                            <label>Status</label>
                            <select name="status" required>
                                <option value="Pending" ${payment.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                <option value="Confirmed" ${payment.status == 'Confirmed' ? 'selected' : ''}>Confirmed</option>
                                <option value="Completed" ${payment.status == 'Completed' ? 'selected' : ''}>Completed</option>
                                <option value="Cancelled" ${payment.status == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                            </select>
                        </div>
                        <div class="field field--full">
                            <label>Student</label>
                            <input type="text" name="studentName" value="${payment.studentName}" readonly>
                        </div>
                        <div class="field field--full">
                            <button class="btn full-width" type="submit"><i class="fa-solid fa-floppy-disk"></i> Save Payment Status</button>
                        </div>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>
</body>
</html>
