package com.Smarttutor.servlet;

import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class EditUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserService userService;

    @Override
    public void init() throws ServletException {
        super.init();
        userService = new UserService();
    }

    // Handle GET requests to display the user's current details
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String role = request.getParameter("role");

        if (username != null && role != null) {
            User userToEdit = userService.getUserByUsernameAndRole(username, role);

            if (userToEdit != null) {
                request.setAttribute("userToEdit", userToEdit);
                request.setAttribute("role", role);
                request.getRequestDispatcher("/editUser.jsp").forward(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
            }
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing username or role");
        }
    }

    // Handle POST requests to update the user details
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String subject = request.getParameter("subject");

        if (username != null && email != null && password != null && role != null) {
            User updatedUser = new User(username, password, email, role, subject);
            boolean isUpdated = userService.updateUserDetails(updatedUser);

            if (isUpdated) {
                response.sendRedirect(request.getContextPath() + "/admin/userlist");
            } else {
                request.setAttribute("error", "Failed to update user details.");
                request.setAttribute("userToEdit", updatedUser);
                request.setAttribute("role", role);
                request.getRequestDispatcher("/editUser.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("/editUser.jsp").forward(request, response);
        }
    }
}
