package com.Smarttutor.servlet;
import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


public class RegisterServlet extends HttpServlet {
    private final UserService userService = new UserService();
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        if (username == null || email == null || password == null || role == null ||
                username.isEmpty() || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("errorMessage", "All fields are required.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        User user = new User(username, password, email, role);
        boolean registrationSuccess = userService.registerUser(user);
        if (registrationSuccess) {


            request.getSession().setAttribute("registerSuccess", "Registration successful. Please log in.");
            response.sendRedirect("login.jsp");

        } else {
            request.setAttribute("errorMessage", "Username or Email already exists.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
