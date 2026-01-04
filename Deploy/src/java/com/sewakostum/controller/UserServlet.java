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

@WebServlet(name = "UserServlet", urlPatterns = {"/UserServlet"})
public class UserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        UserDAO userDAO = new UserDAO();
        HttpSession session = request.getSession();
        
        try {
            if ("add".equals(action)) {
                // Tambah user
                User user = new User();
                user.setNama_user(request.getParameter("nama_user"));
                user.setUsername(request.getParameter("username"));
                user.setPassword(request.getParameter("password"));
                user.setLevel(request.getParameter("level"));
                
                // Check if username already exists
                if (userDAO.isUsernameExists(user.getUsername())) {
                    session.setAttribute("message", "Username sudah digunakan!");
                    session.setAttribute("messageType", "danger");
                } else {
                    if (userDAO.addUser(user)) {
                        session.setAttribute("message", "User berhasil ditambahkan!");
                        session.setAttribute("messageType", "success");
                    } else {
                        session.setAttribute("message", "User gagal ditambahkan!");
                        session.setAttribute("messageType", "danger");
                    }
                }
                
            } else if ("edit".equals(action)) {
                // Edit user
                User user = new User();
                user.setId_user(Integer.parseInt(request.getParameter("id_user")));
                user.setNama_user(request.getParameter("nama_user"));
                user.setUsername(request.getParameter("username"));
                user.setLevel(request.getParameter("level"));
                
                // Check if password is changed
                String password = request.getParameter("password");
                if (password != null && !password.isEmpty()) {
                    user.setPassword(password);
                }
                
                if (userDAO.updateUser(user)) {
                    session.setAttribute("message", "User berhasil diupdate!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "User gagal diupdate!");
                    session.setAttribute("messageType", "danger");
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
            session.setAttribute("messageType", "danger");
        }
        
        response.sendRedirect("user.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        UserDAO userDAO = new UserDAO();
        HttpSession session = request.getSession();
        
        if ("delete".equals(action) && id != null) {
            try {
                int userId = Integer.parseInt(id);
                int currentUserId = (Integer) session.getAttribute(Constants.SESSION_USER_ID);
                
                // Tidak boleh hapus diri sendiri
                if (userId == currentUserId) {
                    session.setAttribute("message", "Anda tidak dapat menghapus akun Anda sendiri!");
                    session.setAttribute("messageType", "danger");
                } else {
                    if (userDAO.deleteUser(userId)) {
                        session.setAttribute("message", "User berhasil dihapus!");
                        session.setAttribute("messageType", "success");
                    } else {
                        session.setAttribute("message", "User gagal dihapus!");
                        session.setAttribute("messageType", "danger");
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
                session.setAttribute("messageType", "danger");
            }
        }
        
        response.sendRedirect("user.jsp");
    }
}