package com.Smarttutor.service;

import com.Smarttutor.model.Booking;
import com.Smarttutor.util.StorageUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class BookingService {
    private static final String BOOKINGS_FILE = "bookings.txt";

    public boolean createBooking(Booking booking) {
        try {
            StorageUtil.appendLine(BOOKINGS_FILE, booking.toCsv());
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        try {
            for (String line : StorageUtil.readLines(BOOKINGS_FILE)) {
                Booking booking = Booking.fromCsv(line);
                if (booking != null) {
                    bookings.add(booking);
                }
            }
        } catch (IOException e) {
            return bookings;
        }
        return bookings;
    }

    public boolean updateBooking(String originalBookingData, Booking updatedBooking) {
        List<String> updatedLines = new ArrayList<>();
        boolean updated = false;

        try {
            for (String line : StorageUtil.readLines(BOOKINGS_FILE)) {
                if (!updated && line.trim().equals(originalBookingData.trim())) {
                    updatedLines.add(updatedBooking.toCsv());
                    updated = true;
                } else {
                    updatedLines.add(line);
                }
            }

            if (updated) {
                StorageUtil.writeLines(BOOKINGS_FILE, updatedLines);
            }
            return updated;
        } catch (IOException e) {
            return false;
        }
    }

    public boolean deleteBooking(String bookingData) {
        List<String> remainingBookings = new ArrayList<>();
        boolean removed = false;

        try {
            for (String line : StorageUtil.readLines(BOOKINGS_FILE)) {
                if (!removed && line.trim().equals(bookingData.trim())) {
                    removed = true;
                    continue;
                }
                remainingBookings.add(line);
            }

            if (removed) {
                StorageUtil.writeLines(BOOKINGS_FILE, remainingBookings);
            }
            return removed;
        } catch (IOException e) {
            return false;
        }
    }
}
