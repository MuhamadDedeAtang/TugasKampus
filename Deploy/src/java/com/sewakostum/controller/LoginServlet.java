package com.sewakostum.controller;

import com.sewakostum.dao.UserDAO;
import com.sewakostum.model.User;
import com.sewakostum.config.Constants;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        System.out.println("=== LOGIN ATTEMPT ===");
        System.out.println("Username: " + username);
        System.out.println("Password: " + password);

        UserDAO userDAO = new UserDAO();
        User user = userDAO.login(username, password);

        if (user != null) {
            System.out.println("Login SUCCESS for: " + username);
            System.out.println("User level: " + user.getLevel());

            // Login berhasil, buat session
            HttpSession session = request.getSession();
            session.setAttribute(Constants.SESSION_LOGIN, true);
            session.setAttribute(Constants.SESSION_USER_ID, user.getId_user());
            session.setAttribute(Constants.SESSION_USER_NAME, user.getNama_user());
            session.setAttribute(Constants.SESSION_USERNAME, user.getUsername());
            session.setAttribute(Constants.SESSION_LEVEL, user.getLevel());

            // Redirect ke dashboard
            response.sendRedirect("dashboard.jsp");
        } else {
            System.out.println("Login FAILED for: " + username);
            // Login gagal
            response.sendRedirect("index.jsp?error=1");
        }
    }
}