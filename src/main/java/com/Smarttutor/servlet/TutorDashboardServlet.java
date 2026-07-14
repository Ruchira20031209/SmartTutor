package com.Smarttutor.servlet;

import com.Smarttutor.model.Subject;
import com.Smarttutor.service.SubjectService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;


public class TutorDashboardServlet extends HttpServlet {

    private final SubjectService subjectService = new SubjectService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String tutorEmail = (String) request.getSession().getAttribute("userEmail");

        List<Subject> allSubjects = subjectService.getAllSubjects();
        List<Subject> mySubjects = new ArrayList<>();

        for (Subject subject : allSubjects) {
            if (tutorEmail != null && tutorEmail.equals(subject.getTutorEmail())) {
                mySubjects.add(subject);
            }
        }

        request.setAttribute("mySubjects", mySubjects);
        request.getRequestDispatcher("/tutor-dashboard.jsp").forward(request, response);

    }
}
