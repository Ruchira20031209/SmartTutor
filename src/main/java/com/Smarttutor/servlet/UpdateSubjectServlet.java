package com.Smarttutor.servlet;

import com.Smarttutor.model.Lesson;
import com.Smarttutor.model.Subject;
import com.Smarttutor.service.SubjectService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;


public class UpdateSubjectServlet extends HttpServlet {

    private final SubjectService subjectService = new SubjectService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String originalName = request.getParameter("originalName");
        String originalGrade = request.getParameter("originalGrade");
        String originalStream = request.getParameter("originalStream");
        String updatedName = request.getParameter("name");
        String grade = request.getParameter("grade");
        String stream = request.getParameter("stream");
        String tutorEmail = (String) request.getSession().getAttribute("userEmail");
        int lessonCount = Integer.parseInt(request.getParameter("lessonCount"));

        List<Lesson> updatedLessons = new ArrayList<>();
        for (int i = 0; i < lessonCount; i++) {
            String lessonName = request.getParameter("lessonName" + i);
            double price = Double.parseDouble(request.getParameter("price" + i));
            updatedLessons.add(new Lesson(lessonName, price));
        }

        List<Subject> allSubjects = subjectService.getAllSubjects();
        List<Subject> updatedList = new ArrayList<>();

        for (Subject s : allSubjects) {
            if (s.getName().equalsIgnoreCase(originalName)
                    && s.getGrade().equalsIgnoreCase(originalGrade)
                    && s.getStream().equalsIgnoreCase(originalStream)
                    && s.getTutorEmail().equalsIgnoreCase(tutorEmail)) {
                Subject updated = new Subject(updatedName, s.getImage(), updatedLessons, grade, stream, tutorEmail);
                updatedList.add(updated);
            } else {
                updatedList.add(s);
            }
        }

        subjectService.writeSubjects(updatedList);
        response.sendRedirect(request.getContextPath() + "/tutor-dashboard");

    }
}

