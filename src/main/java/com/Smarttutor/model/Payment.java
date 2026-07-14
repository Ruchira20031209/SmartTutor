package com.Smarttutor.model;

public class Payment {
    private String paymentId;
    private String lessonName;
    private double amount;
    private String paymentMethod;
    private String status;
    private String studentName;

    // Constructor
    public Payment(String paymentId, String lessonName, double amount, String paymentMethod, String status, String studentName) {
        this.paymentId = paymentId;
        this.lessonName = lessonName;
        this.amount = amount;
        this.paymentMethod = paymentMethod;
        this.status = status;
        this.studentName = studentName;
    }

    public static Payment fromCsv(String line) {
        String[] parts = line.split("\\s*,\\s*");
        if (parts.length < 6) {
            return null;
        }

        try {
            return new Payment(
                    parts[0],
                    parts[1],
                    Double.parseDouble(parts[2]),
                    parts[3],
                    parts[4],
                    parts[5]
            );
        } catch (NumberFormatException e) {
            return null;
        }
    }

    public String toCsv() {
        return String.join(", ",
                paymentId,
                lessonName,
                String.valueOf(amount),
                paymentMethod,
                status,
                studentName
        );
    }

    // Getters and Setters
    public String getPaymentId() { return paymentId; }
    public void setPaymentId(String paymentId) { this.paymentId = paymentId; }

    public String getLessonName() { return lessonName; }
    public void setLessonName(String lessonName) { this.lessonName = lessonName; }

    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }

    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
}
