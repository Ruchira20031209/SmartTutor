<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String paymentId = request.getParameter("paymentId");
    if ((paymentId == null || paymentId.isBlank()) && request.getParameter("paymentData") != null) {
        String[] parts = request.getParameter("paymentData").split(",");
        paymentId = parts.length > 0 ? parts[0].trim() : "";
    }

    if (paymentId != null && !paymentId.isBlank()) {
        response.sendRedirect(request.getContextPath() + "/deletePayment?paymentId=" + paymentId);
    } else {
        response.sendRedirect(request.getContextPath() + "/viewPayments");
    }
%>
