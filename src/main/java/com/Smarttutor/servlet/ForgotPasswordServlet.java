package com.Smarttutor.servlet;

import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class ForgotPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String role = request.getParameter("role");

        if (username == null || role == null || username.trim().isEmpty() || role.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Username and role are required.");
            request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
            return;
        }

        User user = userService.findUserByUsernameOrEmail(role, username.trim());
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("resetUsername", user.getUsername());
            session.setAttribute("resetRole", role);
            response.sendRedirect(request.getContextPath() + "/reset-password.jsp");
        } else {
            request.setAttribute("errorMessage", "User not found.");
            request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
        }
    }
}
