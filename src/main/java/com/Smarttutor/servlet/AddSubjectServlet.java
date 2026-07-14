package com.Smarttutor.servlet;

import com.Smarttutor.model.Lesson;
import com.Smarttutor.model.Subject;
import com.Smarttutor.service.SubjectService;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class AddSubjectServlet extends HttpServlet {
    private final SubjectService subjectService = new SubjectService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String subjectName = request.getParameter("subjectName");
        String grade = request.getParameter("grade");
        String stream = request.getParameter("stream");
        String tutorEmail = (String) request.getSession().getAttribute("userEmail");
        int lessonCount = Integer.parseInt(request.getParameter("lessonCount"));
        List<Lesson> lessons = new ArrayList<>();

        for (int i = 0; i < lessonCount; i++) {
            String lessonName = request.getParameter("lessonName" + i);
            double price = Double.parseDouble(request.getParameter("price" + i));
            lessons.add(new Lesson(lessonName, price));
        }

        Subject subject = new Subject(subjectName, resolveImage(subjectName), lessons, grade, stream, tutorEmail);
        boolean success = subjectService.addSubject(subject);

        if (success) {
            response.sendRedirect(request.getContextPath() + "/tutor-dashboard");
        } else {
            request.setAttribute("error", "A subject with the same grade and stream already exists for this tutor.");
            request.getRequestDispatcher("/addSubject.jsp").forward(request, response);
        }
    }

    private String resolveImage(String subjectName) {
        String value = subjectName == null ? "" : subjectName.toLowerCase();
        if (value.contains("math")) {
            return "subject-math.jpg";
        }
        if (value.contains("english")) {
            return "subject-english.jpg";
        }
        if (value.contains("code") || value.contains("ict") || value.contains("program")) {
            return "subject-coding.jpg";
        }
        return "subject-science.jpg";
    }
}
