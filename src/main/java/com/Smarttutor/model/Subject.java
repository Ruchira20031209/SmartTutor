package com.Smarttutor.model;

import java.util.List;

public class Subject {
    private String name;
    private String image;
    private List<Lesson> lessons;
    private String grade;  // Add grade
    private String stream; // Add stream
    private String tutorEmail;

    // Constructor
    public Subject(String name, String image, List<Lesson> lessons, String grade, String stream, String tutorEmail) {
        this.name = name;
        this.image = image;
        this.lessons = lessons;
        this.grade = grade;
        this.stream = stream;
        this.tutorEmail = tutorEmail;
    }

    // Getters and setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public List<Lesson> getLessons() {
        return lessons;
    }

    public void setLessons(List<Lesson> lessons) {
        this.lessons = lessons;
    }

    public String getGrade() {
        return grade;
    }

    public void setGrade(String grade) {
        this.grade = grade;
    }

    public String getStream() {
        return stream;
    }

    public void setStream(String stream) {
        this.stream = stream;
    }

    public String getTutorEmail() {
        return tutorEmail;
    }

    public void setTutorEmail(String tutorEmail) {
        this.tutorEmail = tutorEmail;
    }
}
