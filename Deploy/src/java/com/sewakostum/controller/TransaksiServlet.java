package com.sewakostum.controller;

import com.sewakostum.dao.TransaksiDAO;
import com.sewakostum.dao.KostumDAO;
import com.sewakostum.dao.DetailTransaksiDAO;
import com.sewakostum.model.Transaksi;
import com.sewakostum.model.DetailTransaksi;
import com.sewakostum.config.Constants;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "TransaksiServlet", urlPatterns = {"/TransaksiServlet"})
public class TransaksiServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        TransaksiDAO transaksiDAO = new TransaksiDAO();
        KostumDAO kostumDAO = new KostumDAO();
        DetailTransaksiDAO detailDAO = new DetailTransaksiDAO();
        HttpSession session = request.getSession();
        
        try {
            if ("add".equals(action)) {
                // Tambah transaksi
                Transaksi transaksi = new Transaksi();
                transaksi.setId_penyewa(Integer.parseInt(request.getParameter("id_penyewa")));
                transaksi.setId_user(Integer.parseInt(request.getParameter("id_user")));
                
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                transaksi.setTanggal_sewa(sdf.parse(request.getParameter("tanggal_sewa")));
                transaksi.setTanggal_kembali(sdf.parse(request.getParameter("tanggal_kembali")));
                
                transaksi.setTotal_bayar(Double.parseDouble(request.getParameter("total_bayar")));
                transaksi.setStatus(request.getParameter("status"));
                
                // Insert transaksi
                int idTransaksi = transaksiDAO.addTransaksi(transaksi);
                
                if (idTransaksi > 0) {
                    // Insert detail transaksi
                    String[] idKostums = request.getParameterValues("id_kostum[]");
                    String[] jumlahs = request.getParameterValues("jumlah[]");
                    
                    for (int i = 0; i < idKostums.length; i++) {
                        if (idKostums[i] != null && !idKostums[i].isEmpty()) {
                            DetailTransaksi detail = new DetailTransaksi();
                            detail.setId_transaksi(idTransaksi);
                            detail.setId_kostum(Integer.parseInt(idKostums[i]));
                            detail.setJumlah(Integer.parseInt(jumlahs[i]));
                            
                            // Hitung subtotal
                            // Note: You need to get harga from database and calculate duration
                            // This is simplified version
                            detail.setSubtotal(0); // Calculate properly
                            
                            detailDAO.addDetailTransaksi(detail);
                            
                            // Kurangi stok
                            kostumDAO.updateStok(Integer.parseInt(idKostums[i]), Integer.parseInt(jumlahs[i]));
                        }
                    }
                    
                    session.setAttribute("message", "Transaksi berhasil ditambahkan!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Transaksi gagal ditambahkan!");
                    session.setAttribute("messageType", "danger");
                }
                
            } else if ("updateStatus".equals(action)) {
                // Update status transaksi
                int idTransaksi = Integer.parseInt(request.getParameter("id_transaksi"));
                String status = request.getParameter("status");
                
                if (transaksiDAO.updateStatus(idTransaksi, status)) {
                    session.setAttribute("message", "Status transaksi berhasil diupdate!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Status transaksi gagal diupdate!");
                    session.setAttribute("messageType", "danger");
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
            session.setAttribute("messageType", "danger");
        }
        
        response.sendRedirect("transaksi.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        TransaksiDAO transaksiDAO = new TransaksiDAO();
        KostumDAO kostumDAO = new KostumDAO();
        DetailTransaksiDAO detailDAO = new DetailTransaksiDAO();
        HttpSession session = request.getSession();
        
        if ("delete".equals(action) && id != null) {
            try {
                int idTransaksi = Integer.parseInt(id);
                
                // Kembalikan stok kostum
                List<DetailTransaksi> details = detailDAO.getDetailByTransaksi(idTransaksi);
                for (DetailTransaksi detail : details) {
                    kostumDAO.restoreStok(detail.getId_kostum(), detail.getJumlah());
                }
                
                // Delete transaksi
                if (transaksiDAO.deleteTransaksi(idTransaksi)) {
                    session.setAttribute("message", "Transaksi berhasil dihapus!");
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Transaksi gagal dihapus!");
                    session.setAttribute("messageType", "danger");
                }
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
                session.setAttribute("messageType", "danger");
            }
        }
        
        response.sendRedirect("transaksi.jsp");
    }
}