package com.Smarttutor.servlet;

import com.Smarttutor.service.BookingService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class CancelBookingActionServlet extends HttpServlet {
    private final BookingService bookingService = new BookingService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookingData = request.getParameter("bookingData");

        if (bookingData != null && !bookingData.isEmpty()) {
            bookingService.deleteBooking(bookingData);
        }

        response.sendRedirect(request.getContextPath() + "/student/student-details.jsp");
    }
}
