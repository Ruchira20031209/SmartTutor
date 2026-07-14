package com.Smarttutor.servlet;

import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class UpdateStudentDetailsServlet extends HttpServlet {
    private final UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = "student";

        String loggedInUsername = (String) request.getSession().getAttribute("userName");

        if (username == null || email == null || password == null || username.isEmpty() || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("/student/editinfo.jsp").forward(request, response);
            return;
        }

        if (!username.equals(loggedInUsername)) {
            request.setAttribute("error", "You can only update your own details.");
            request.getRequestDispatcher("/student/student-details.jsp").forward(request, response);
            return;
        }

        User updatedUser = new User(username, password, email, role);
        boolean updateSuccess = userService.updateStudentDetails(updatedUser);

        if (updateSuccess) {
            request.getSession().setAttribute("userName", username);
            request.getSession().setAttribute("userEmail", email);
            response.sendRedirect(request.getContextPath() + "/student/student-details.jsp");
        } else {
            request.setAttribute("error", "Failed to update user details.");
            request.getRequestDispatcher("/student/editinfo.jsp").forward(request, response);
        }
    }
}
