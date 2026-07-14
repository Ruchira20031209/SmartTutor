package com.Smarttutor.servlet;

import com.Smarttutor.model.Subject;
import com.Smarttutor.service.SubjectService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class EditSubjectServlet extends HttpServlet {
    private final SubjectService subjectService = new SubjectService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String grade = request.getParameter("grade");
        String stream = request.getParameter("stream");
        String tutorEmail = (String) request.getSession().getAttribute("userEmail");

        List<Subject> subjects = subjectService.getAllSubjects();

        for (Subject s : subjects) {
            if (s.getName().equalsIgnoreCase(name)
                    && s.getGrade().equalsIgnoreCase(grade)
                    && s.getStream().equalsIgnoreCase(stream)
                    && s.getTutorEmail().equalsIgnoreCase(tutorEmail)) {
                request.setAttribute("subject", s);
                request.getRequestDispatcher("/editSubject.jsp").forward(request, response);
                return;
            }
        }

        response.sendRedirect("tutor-dashboard.jsp?error=subject-not-found");
    }
}
