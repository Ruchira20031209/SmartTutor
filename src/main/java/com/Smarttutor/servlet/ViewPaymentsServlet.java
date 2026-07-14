package com.Smarttutor.servlet;

import com.Smarttutor.service.PaymentService;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ViewPaymentsServlet extends HttpServlet {
    private final PaymentService paymentService = new PaymentService();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("payments", paymentService.getAllPayments());
        request.getRequestDispatcher("/viewPayments.jsp").forward(request, response);
    }
}
