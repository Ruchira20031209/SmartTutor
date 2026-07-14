package com.Smarttutor.servlet;

import com.Smarttutor.model.Subject;
import com.Smarttutor.service.SubjectService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.ArrayList;

public class DeleteSubjectServlet extends HttpServlet {

    private final SubjectService subjectService = new SubjectService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nameToDelete = request.getParameter("name");
        String gradeToDelete = request.getParameter("grade");
        String streamToDelete = request.getParameter("stream");
        HttpSession session = request.getSession();
        String tutorEmail = (String) session.getAttribute("userEmail");

        if (tutorEmail == null || nameToDelete == null || nameToDelete.isEmpty()) {
            response.sendRedirect("tutor-dashboard.jsp?error=invalid-request");
            return;
        }

        List<Subject> allSubjects = subjectService.getAllSubjects();
        List<Subject> updatedSubjects = new ArrayList<>();

        for (Subject subject : allSubjects) {
            if (!(subject.getName().equalsIgnoreCase(nameToDelete) &&
                    subject.getGrade().equalsIgnoreCase(gradeToDelete) &&
                    subject.getStream().equalsIgnoreCase(streamToDelete) &&
                    tutorEmail.equalsIgnoreCase(subject.getTutorEmail()))) {
                updatedSubjects.add(subject);
            }
        }

        subjectService.writeSubjects(updatedSubjects);
        response.sendRedirect(request.getContextPath() + "/tutor-dashboard");
    }
}
