package com.Smarttutor.model;

public class Booking {
    private final String studentName;
    private final String subjectName;
    private final String lessonName;
    private final String bookingDate;
    private final String bookingTime;
    private final String paymentMethod;

    public Booking(String studentName, String subjectName, String lessonName, String bookingDate, String bookingTime, String paymentMethod) {
        this.studentName = studentName;
        this.subjectName = subjectName;
        this.lessonName = lessonName;
        this.bookingDate = bookingDate;
        this.bookingTime = bookingTime;
        this.paymentMethod = paymentMethod;
    }

    public static Booking fromCsv(String line) {
        String[] parts = line.split("\\s*,\\s*");
        if (parts.length < 6) {
            return null;
        }

        return new Booking(parts[0], parts[1], parts[2], parts[3], parts[4], parts[5]);
    }

    public String toCsv() {
        return String.join(", ", studentName, subjectName, lessonName, bookingDate, bookingTime, paymentMethod);
    }

    public String getStudentName() {
        return studentName;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public String getLessonName() {
        return lessonName;
    }

    public String getBookingDate() {
        return bookingDate;
    }

    public String getBookingTime() {
        return bookingTime;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }
}
