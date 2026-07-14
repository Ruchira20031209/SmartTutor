package com.Smarttutor.servlet;

import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class AddTutorServlet extends HttpServlet {
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("addTutor.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");

        if (name != null && password != null && email != null && subject != null
                && !name.isBlank() && !password.isBlank() && !email.isBlank() && !subject.isBlank()) {
            User tutor = new User(name.trim(), password.trim(), email.trim(), "tutor", subject.trim());
            boolean registered = userService.registerUser(tutor);
            if (registered) {
                request.setAttribute("success", "Tutor added successfully.");
            } else {
                request.setAttribute("error", "A user with this name or email already exists.");
            }
        } else {
            request.setAttribute("error", "All fields are required.");
        }

        User draftTutor = new User(name == null ? "" : name, password == null ? "" : password, email == null ? "" : email, "tutor", subject == null ? "" : subject);
        request.setAttribute("draftTutor", draftTutor);
        request.getRequestDispatcher("addTutor.jsp").forward(request, response);
    }
}
