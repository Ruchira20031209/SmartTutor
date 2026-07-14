
package com.Smarttutor.servlet;

import com.Smarttutor.model.Tutor;
import com.Smarttutor.service.TutorService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

//@WebServlet("/viewTutors")
public class SortedTutorsServlet extends HttpServlet {
    private TutorService tutorService;

    @Override
    public void init() throws ServletException {
        String filePath = getServletContext().getRealPath("/WEB-INF/tutors.txt");
        tutorService = new TutorService(filePath);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Tutor> sortedTutors = tutorService.getTutorsSortedBySubject(); //  Merge sort used here
        request.setAttribute("tutorsList", sortedTutors);
        request.getRequestDispatcher("viewTutors.jsp").forward(request, response);

    }
}
