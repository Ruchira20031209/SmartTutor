
package com.Smarttutor.servlet;

import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;

public class UpdateUserDetailsServlet extends HttpServlet {
    private final UserService userService = new UserService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role= request.getParameter("role");

        if (username == null || username.isEmpty() || email == null || email.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("updateUser.jsp").forward(request, response);
            return;
        }

        User user = new User(username, password, email, role);
        boolean updateSuccess = userService.updateUserDetails(user);

        if (updateSuccess) {
            request.getSession().setAttribute("userName", username);
            request.getSession().setAttribute("userEmail", email);
            response.sendRedirect(request.getContextPath() + "/student/student-details.jsp");
        } else {
            request.setAttribute("error", "Update failed! User not found.");
            request.getRequestDispatcher("/student/editinfo.jsp").forward(request, response);
        }
    }
}



