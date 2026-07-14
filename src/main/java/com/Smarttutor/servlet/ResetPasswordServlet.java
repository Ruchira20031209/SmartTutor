package com.Smarttutor.servlet;

import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.*;

public class ResetPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String newPassword = request.getParameter("newPassword");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("resetUsername") == null || session.getAttribute("resetRole") == null) {
            response.sendRedirect("forgot-password.jsp");
            return;
        }

        String username = (String) session.getAttribute("resetUsername");
        String role = (String) session.getAttribute("resetRole");
        boolean updated = userService.updatePassword(role, username, newPassword);
        if (updated) {
            session.removeAttribute("resetUsername");
            session.removeAttribute("resetRole");
            response.sendRedirect("login.jsp");
        } else {
            request.setAttribute("errorMessage", "User not found for update.");
            request.getRequestDispatcher("reset-password.jsp").forward(request, response);
        }
    }
}

