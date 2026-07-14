package com.Smarttutor.servlet;

import com.Smarttutor.model.Booking;
import com.Smarttutor.service.BookingService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.net.URLDecoder;
import java.io.IOException;

public class EditBookingServlet extends HttpServlet {
    private final BookingService bookingService = new BookingService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String encodedOriginalBookingData = request.getParameter("originalBookingData");
        String originalBookingData = URLDecoder.decode(encodedOriginalBookingData, "UTF-8").trim();
        String lessonName = request.getParameter("lessonName");
        String subjectName = request.getParameter("subjectName");
        String bookingDate = request.getParameter("bookingDate");
        String bookingTime = request.getParameter("bookingTime");
        String paymentMethod = request.getParameter("paymentMethod");
        String studentName = (String) request.getSession().getAttribute("userName");

        Booking updatedBooking = new Booking(studentName, subjectName, lessonName, bookingDate, bookingTime, paymentMethod);
        bookingService.updateBooking(originalBookingData, updatedBooking);
        response.sendRedirect(request.getContextPath() + "/student/student-details.jsp");
    }
}
