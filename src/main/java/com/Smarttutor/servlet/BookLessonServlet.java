package com.Smarttutor.servlet;

import com.Smarttutor.model.Booking;
import com.Smarttutor.model.Payment;
import com.Smarttutor.service.BookingService;
import com.Smarttutor.service.PaymentService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;

public class BookLessonServlet extends HttpServlet {
    private final PaymentService paymentService = new PaymentService();
    private final BookingService bookingService = new BookingService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String studentName = (String) request.getSession().getAttribute("userName");
        String subjectName = request.getParameter("subjectName");
        String lessonName = request.getParameter("lessonName");
        String lessonPriceStr = request.getParameter("lessonPrice");
        String bookingDate = request.getParameter("bookingDate");
        String bookingTime = request.getParameter("bookingTime");
        String paymentMethod = request.getParameter("paymentMethod");

        if (studentName == null || subjectName == null || lessonName == null || lessonPriceStr == null
                || bookingDate == null || bookingTime == null || paymentMethod == null) {
            response.sendRedirect(request.getContextPath() + "/course.jsp");
            return;
        }

        double lessonPrice;
        try {
            lessonPrice = Double.parseDouble(lessonPriceStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/payment-fail.jsp");
            return;
        }

        Booking booking = new Booking(studentName, subjectName, lessonName, bookingDate, bookingTime, paymentMethod);
        Payment payment = new Payment("PAY" + System.currentTimeMillis(), lessonName, lessonPrice, paymentMethod, "Pending", studentName);

        boolean bookingCreated = bookingService.createBooking(booking);
        boolean paymentCreated = bookingCreated && paymentService.createPayment(payment);

        if (paymentCreated) {
            response.sendRedirect(request.getContextPath() + "/payment-success.jsp?paymentId=" + URLEncoder.encode(payment.getPaymentId(), "UTF-8"));
            return;
        }

        if (bookingCreated) {
            bookingService.deleteBooking(booking.toCsv());
        }

        response.sendRedirect(request.getContextPath() + "/payment-fail.jsp");
    }
}
