package com.Smarttutor.service;

import com.Smarttutor.model.Payment;
import com.Smarttutor.util.StorageUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class PaymentService {
    private static final String PAYMENTS_FILE = "payments.txt";

    public boolean createPayment(Payment payment) {
        try {
            StorageUtil.appendLine(PAYMENTS_FILE, payment.toCsv());
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    public List<Payment> getPaymentsByStudent(String studentName) {
        List<Payment> studentPayments = new ArrayList<>();
        for (Payment payment : getAllPayments()) {
            if (payment.getStudentName().equalsIgnoreCase(studentName)) {
                studentPayments.add(payment);
            }
        }
        return studentPayments;
    }

    public List<Payment> getAllPayments() {
        List<Payment> payments = new ArrayList<>();
        try {
            for (String line : StorageUtil.readLines(PAYMENTS_FILE)) {
                Payment payment = Payment.fromCsv(line);
                if (payment != null) {
                    payments.add(payment);
                }
            }
        } catch (IOException e) {
            return payments;
        }
        return payments;
    }

    public Payment getPaymentById(String paymentId) {
        for (Payment payment : getAllPayments()) {
            if (payment.getPaymentId().equals(paymentId)) {
                return payment;
            }
        }
        return null;
    }

    public boolean updatePayment(Payment updatedPayment) {
        List<Payment> payments = getAllPayments();
        boolean updated = false;

        for (int i = 0; i < payments.size(); i++) {
            if (payments.get(i).getPaymentId().equals(updatedPayment.getPaymentId())) {
                payments.set(i, updatedPayment);
                updated = true;
                break;
            }
        }

        if (!updated) {
            return false;
        }

        return writePayments(payments);
    }

    public boolean deletePayment(String paymentId) {
        List<Payment> payments = getAllPayments();
        boolean removed = payments.removeIf(payment -> payment.getPaymentId().equals(paymentId));
        return removed && writePayments(payments);
    }

    private boolean writePayments(List<Payment> payments) {
        List<String> lines = new ArrayList<>();
        for (Payment payment : payments) {
            lines.add(payment.toCsv());
        }

        try {
            StorageUtil.writeLines(PAYMENTS_FILE, lines);
            return true;
        } catch (IOException e) {
            return false;
        }
    }
}
