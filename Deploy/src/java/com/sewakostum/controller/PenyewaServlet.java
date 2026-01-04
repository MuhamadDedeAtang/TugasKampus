package com.sewakostum.controller;

import com.sewakostum.dao.PenyewaDAO;
import com.sewakostum.model.Penyewa;
import com.sewakostum.config.Constants;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "PenyewaServlet", urlPatterns = {"/PenyewaServlet"})
public class PenyewaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        PenyewaDAO penyewaDAO = new PenyewaDAO();
        HttpSession session = request.getSession();
        
        try {
            if ("add".equals(action)) {
                // Tambah penyewa
                Penyewa penyewa = new Penyewa();
                penyewa.setNama_penyewa(request.getParameter("nama_penyewa"));
                penyewa.setNo_hp(request.getParameter("no_hp"));
                penyewa.setAlamat(request.getParameter("alamat"));
                penyewa.setEmail(request.getParameter("email"));
                
                if (penyewaDAO.addPenyewa(penyewa)) {
                    session.setAttribute("message", "Data penyewa berhasil ditambahkan!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Data penyewa gagal ditambahkan!");
                    session.setAttribute("messageType", "danger");
                }
                
            } else if ("edit".equals(action)) {
                // Edit penyewa
                Penyewa penyewa = new Penyewa();
                penyewa.setId_penyewa(Integer.parseInt(request.getParameter("id_penyewa")));
                penyewa.setNama_penyewa(request.getParameter("nama_penyewa"));
                penyewa.setNo_hp(request.getParameter("no_hp"));
                penyewa.setAlamat(request.getParameter("alamat"));
                penyewa.setEmail(request.getParameter("email"));
                
                if (penyewaDAO.updatePenyewa(penyewa)) {
                    session.setAttribute("message", "Data penyewa berhasil diupdate!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Data penyewa gagal diupdate!");
                    session.setAttribute("messageType", "danger");
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
            session.setAttribute("messageType", "danger");
        }
        
        response.sendRedirect("penyewa.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        PenyewaDAO penyewaDAO = new PenyewaDAO();
        HttpSession session = request.getSession();
        
        if ("delete".equals(action) && id != null) {
            try {
                if (penyewaDAO.deletePenyewa(Integer.parseInt(id))) {
                    session.setAttribute("message", "Data penyewa berhasil dihapus!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Data penyewa gagal dihapus!");
                    session.setAttribute("messageType", "danger");
                }
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
                session.setAttribute("messageType", "danger");
            }
        }
        
        response.sendRedirect("penyewa.jsp");
    }
}