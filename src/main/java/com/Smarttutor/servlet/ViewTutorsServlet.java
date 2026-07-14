package com.Smarttutor.servlet;

import com.Smarttutor.model.Tutor;
import com.Smarttutor.service.TutorService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


public class ViewTutorsServlet extends HttpServlet {
    private TutorService tutorService;

    @Override
    public void init() throws ServletException {
        String filePath = getServletContext().getRealPath("/WEB-INF/tutors.txt");
        tutorService = new TutorService(filePath);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Prevent caching of the response
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
        response.setHeader("Pragma", "no-cache"); // HTTP 1.0
        response.setHeader("Expires", "0"); // Proxies

        List<Tutor> tutorsList = tutorService.getAllTutorsList();
        request.setAttribute("tutorsList", tutorsList);
        request.getRequestDispatcher("viewTutors.jsp").forward(request, response);
    }
}