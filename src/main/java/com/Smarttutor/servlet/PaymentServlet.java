package com.Smarttutor.servlet;

import com.Smarttutor.model.Payment;
import com.Smarttutor.service.PaymentService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class PaymentServlet extends HttpServlet {
    private final PaymentService paymentService = new PaymentService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String lessonId = request.getParameter("lessonId");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String paymentMethod = request.getParameter("paymentMethod");
        String studentName = (String) request.getSession().getAttribute("userName");

        Payment payment = new Payment(generatePaymentId(), lessonId, amount, paymentMethod, "Pending", studentName);
        boolean paymentCreated = paymentService.createPayment(payment);

        if (paymentCreated) {
            response.sendRedirect(request.getContextPath() + "/payment-success.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/payment-fail.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String studentName = (String) request.getSession().getAttribute("userName");

        List<Payment> payments = paymentService.getPaymentsByStudent(studentName);
        request.setAttribute("payments", payments);
        request.getRequestDispatcher("/payments.jsp").forward(request, response);
    }

    private String generatePaymentId() {
        return "PAY" + System.currentTimeMillis();
    }
}
