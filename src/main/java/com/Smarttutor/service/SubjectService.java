package com.Smarttutor.service;

import com.Smarttutor.model.Lesson;
import com.Smarttutor.model.Subject;
import com.Smarttutor.util.StorageUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class SubjectService {
    private static final String SUBJECTS_FILE = "subjects.txt";

    public boolean addSubject(Subject subject) {
        List<Subject> subjects = getAllSubjects();
        for (Subject existing : subjects) {
            if (existing.getName().equalsIgnoreCase(subject.getName())
                    && existing.getGrade().equalsIgnoreCase(subject.getGrade())
                    && existing.getStream().equalsIgnoreCase(subject.getStream())
                    && existing.getTutorEmail().equalsIgnoreCase(subject.getTutorEmail())) {
                return false;
            }
        }

        try {
            StorageUtil.appendLine(SUBJECTS_FILE, subjectToCsv(subject));
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    public List<Subject> getAllSubjects() {
        List<Subject> subjects = new ArrayList<>();

        try {
            for (String line : StorageUtil.readLines(SUBJECTS_FILE)) {
                Subject subject = parseSubject(line);
                if (subject != null) {
                    subjects.add(subject);
                }
            }
        } catch (IOException e) {
            return subjects;
        }

        return mergeSortSubjectsByName(subjects);
    }

    public void writeSubjects(List<Subject> subjects) {
        List<String> lines = new ArrayList<>();
        for (Subject subject : subjects) {
            lines.add(subjectToCsv(subject));
        }

        try {
            StorageUtil.writeLines(SUBJECTS_FILE, lines);
        } catch (IOException ignored) {
        }
    }

    public List<Subject> mergeSortSubjectsByName(List<Subject> subjects) {
        if (subjects.size() <= 1) {
            return new ArrayList<>(subjects);
        }

        int mid = subjects.size() / 2;
        List<Subject> left = mergeSortSubjectsByName(subjects.subList(0, mid));
        List<Subject> right = mergeSortSubjectsByName(subjects.subList(mid, subjects.size()));

        return mergeByName(left, right);
    }

    private List<Subject> mergeByName(List<Subject> left, List<Subject> right) {
        List<Subject> merged = new ArrayList<>();
        int i = 0;
        int j = 0;

        while (i < left.size() && j < right.size()) {
            if (left.get(i).getName().compareToIgnoreCase(right.get(j).getName()) <= 0) {
                merged.add(left.get(i++));
            } else {
                merged.add(right.get(j++));
            }
        }

        while (i < left.size()) {
            merged.add(left.get(i++));
        }

        while (j < right.size()) {
            merged.add(right.get(j++));
        }

        return merged;
    }

    private Subject parseSubject(String line) {
        String[] data = line.split("\\s*,\\s*");
        if (data.length < 5) {
            return null;
        }

        List<Lesson> lessons = new ArrayList<>();
        for (int i = 5; i + 1 < data.length; i += 2) {
            try {
                lessons.add(new Lesson(data[i], Double.parseDouble(data[i + 1])));
            } catch (NumberFormatException ignored) {
            }
        }

        return new Subject(data[0], data[1], lessons, data[2], data[3], data[4]);
    }

    private String subjectToCsv(Subject subject) {
        StringBuilder builder = new StringBuilder();
        builder.append(subject.getName()).append(", ")
                .append(subject.getImage()).append(", ")
                .append(subject.getGrade()).append(", ")
                .append(subject.getStream()).append(", ")
                .append(subject.getTutorEmail());

        for (Lesson lesson : subject.getLessons()) {
            builder.append(", ").append(lesson.getLessonName()).append(", ").append(lesson.getPrice());
        }

        return builder.toString();
    }
}
