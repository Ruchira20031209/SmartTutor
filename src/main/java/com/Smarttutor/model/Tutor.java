package com.Smarttutor.model;

public class Tutor {
    private String name;
    private String email;
    private String subject;
    private String password;
    private String role;

    // New constructor with all fields
    public Tutor(String name, String password, String email, String role) {
        this.name = name;
        this.password = password;
        this.email = email;
        this.role = role;
    }

    // Keep the old constructor for backward compatibility
    public Tutor(String name, String email, String subject) {
        this.name = name;
        this.email = email;
        this.subject = subject;
        this.password = ""; // default empty password
        this.role = "tutor"; // default role
    }

    // Getters and Setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    @Override
    public String toString() {
        if (password != null && !password.isEmpty() && role != null) {
            return name + "," + password + "," + email + "," + role+ "," + subject;
        } else {
            return name + "," + email + "," + subject;
        }
    }

    public String getSubject() {
        return subject;
    }
}