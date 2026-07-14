package com.Smarttutor.model;

public class User {
    private String username;
    private String password;
    private String email;
    private String role;// "student", "tutor", or "admin"
    private String subject;
    // Parameterized constructor
    public User(String username, String password, String email, String role) {
        this.username = username;
        this.password = password;
        this.email = email;
        this.role = role;
    }

    public User(String username, String password, String email, String role, String subject) {
        this.username = username;
        this.password = password;
        this.email = email;
        this.role = role;
        this.subject = subject;
    }


    // Getters and Setters
    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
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

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    // Convert user details to CSV format for saving to users.txt
    public String toCSV() {
        if ("tutor".equalsIgnoreCase(role)) {
            return username + "," + password + "," + email + "," + role + "," + (subject == null ? "" : subject);
        }
        return username + "," + password + "," + email + "," + role;
    }
}


