package com.Smarttutor.servlet;

import com.Smarttutor.model.Payment;
import com.Smarttutor.service.PaymentService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class EditPaymentServlet extends HttpServlet {
    private final PaymentService paymentService = new PaymentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String paymentId = request.getParameter("paymentId");
        Payment payment = paymentService.getPaymentById(paymentId);

        if (payment == null) {
            response.sendRedirect(request.getContextPath() + "/viewPayments");
            return;
        }

        request.setAttribute("payment", payment);
        request.getRequestDispatcher("/editPayment.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String paymentId = request.getParameter("paymentId");
        String lessonName = request.getParameter("lessonName");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String paymentMethod = request.getParameter("paymentMethod");
        String status = request.getParameter("status");
        String studentName = request.getParameter("studentName");

        Payment updatedPayment = new Payment(paymentId, lessonName, amount, paymentMethod, status, studentName);
        paymentService.updatePayment(updatedPayment);
        response.sendRedirect(request.getContextPath() + "/viewPayments");
    }
}
