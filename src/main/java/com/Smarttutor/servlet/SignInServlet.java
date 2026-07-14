package com.Smarttutor.servlet;

import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;


public class SignInServlet extends HttpServlet {
    private UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        User user = userService.authenticate(username, password);

        if (user != null && user.getRole().equalsIgnoreCase(role)) {
            HttpSession session = request.getSession();
            session.setAttribute("userName", user.getUsername());
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("role", user.getRole());

            if ("admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/userlist");
            } else if ("tutor".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/tutor-dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/home.jsp");
            }
        } else {
            request.setAttribute("errorMessage", "Invalid username, password, or role");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}

