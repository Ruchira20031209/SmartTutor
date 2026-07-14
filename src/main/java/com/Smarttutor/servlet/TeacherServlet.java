package com.Smarttutor.servlet;

import com.Smarttutor.service.UserService;
import com.Smarttutor.model.User;
import com.Smarttutor.model.Tutor;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class TeacherServlet extends HttpServlet {

    private UserService userService;

    @Override
    public void init() throws ServletException {
        userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Fetch all users with the role "tutor" using UserService
        List<User> userTutors = userService.getAllUsers("tutor"); // Fetch tutors only

        // Log the fetched users (you will see the tutors fetched from the file)
        System.out.println("Fetched tutors: " + userTutors.size());

        // Convert User objects to Tutor objects (ignoring the subject field as per your request)
        List<Tutor> tutorList = new ArrayList<>();
        for (User user : userTutors) {
            tutorList.add(new Tutor(user.getUsername(), user.getEmail(), "")); // Empty subject
        }

        // Log the tutor list size
        System.out.println("Converted tutors list size: " + tutorList.size());

        // Pass the list of Tutor objects to the JSP page
        request.setAttribute("tutors", tutorList);

        // Forward to the JSP page to display tutors
        RequestDispatcher dispatcher = request.getRequestDispatcher("teacher.jsp");
        dispatcher.forward(request, response);
    }
}
