package com.Smarttutor.servlet;
import com.Smarttutor.model.User;
import com.Smarttutor.service.UserService;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AdminDashboardServlet extends HttpServlet {
    private UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch users, tutors, and admins separately
        List<User> users = userService.getAllUsers("student");
        List<User> tutors = userService.getAllUsers("tutor");
        List<User> admins = userService.getAllUsers("admin");

        // Set attributes for display in JSP
        request.setAttribute("users", users);
        request.setAttribute("tutors", tutors);
        request.setAttribute("admins", admins);

        // Forward to the admin dashboard JSP
        request.getRequestDispatcher("/Admin.jsp").forward(request, response);
    }
}
