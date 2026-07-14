package com.Smarttutor.servlet;

import com.Smarttutor.service.PaymentService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class DeletePaymentServlet extends HttpServlet {
    private final PaymentService paymentService = new PaymentService();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String paymentId = request.getParameter("paymentId");
        if (paymentId == null || paymentId.isBlank()) {
            String paymentData = request.getParameter("paymentData");
            if (paymentData != null) {
                paymentId = paymentData.split(",")[0];
            }
        }

        if (paymentId != null && !paymentId.isBlank()) {
            paymentService.deletePayment(paymentId.trim());
        }

        response.sendRedirect(request.getContextPath() + "/viewPayments");
    }
}
