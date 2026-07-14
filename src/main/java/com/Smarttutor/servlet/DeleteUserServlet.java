package com.Smarttutor.servlet;

import com.Smarttutor.service.UserService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


public class DeleteUserServlet extends HttpServlet {
    private UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Retrieve the username and role parameters from the URL
        String username = request.getParameter("username");
        String role = request.getParameter("role");

        if (username != null && !username.isEmpty() && role != null && !role.isEmpty()) {
            // Attempt to delete the user based on username and role
            boolean deleted = userService.deleteUser(username, role);

            // Optionally, set a message attribute if you want to show a success/failure message
            if (deleted) {
                request.setAttribute("message", "User deleted successfully.");
            } else {
                request.setAttribute("message", "Failed to delete user.");
            }
        }
        // Redirect back to the user list page
        response.sendRedirect(request.getContextPath() + "/admin/userlist");
    }
}
