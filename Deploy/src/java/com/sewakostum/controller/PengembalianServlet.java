package com.sewakostum.controller;

import com.sewakostum.dao.PengembalianDAO;
import com.sewakostum.dao.TransaksiDAO;
import com.sewakostum.dao.KostumDAO;
import com.sewakostum.dao.DetailTransaksiDAO;
import com.sewakostum.model.Pengembalian;
import com.sewakostum.model.DetailTransaksi;
import com.sewakostum.config.Constants;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "PengembalianServlet", urlPatterns = {"/PengembalianServlet"})
public class PengembalianServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        PengembalianDAO pengembalianDAO = new PengembalianDAO();
        TransaksiDAO transaksiDAO = new TransaksiDAO();
        KostumDAO kostumDAO = new KostumDAO();
        DetailTransaksiDAO detailDAO = new DetailTransaksiDAO();
        HttpSession session = request.getSession();
        
        try {
            if ("process".equals(action)) {
                // Proses pengembalian
                Pengembalian pengembalian = new Pengembalian();
                pengembalian.setId_transaksi(Integer.parseInt(request.getParameter("id_transaksi")));
                
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                pengembalian.setTanggal_pengembalian(sdf.parse(request.getParameter("tanggal_pengembalian")));
                
                // Hitung denda
                Date tanggalKembaliSeharusnya = sdf.parse(request.getParameter("tanggal_kembali_seharusnya"));
                Date tanggalPengembalianAktual = pengembalian.getTanggal_pengembalian();
                
                long diff = tanggalPengembalianAktual.getTime() - tanggalKembaliSeharusnya.getTime();
                long diffDays = diff / (1000 * 60 * 60 * 24);
                
                double denda = 0;
                if (diffDays > 0) {
                    denda = diffDays * Constants.DENDA_PER_HARI;
                }
                pengembalian.setDenda(denda);
                
                pengembalian.setKeterangan(request.getParameter("keterangan"));
                
                // Insert pengembalian
                if (pengembalianDAO.addPengembalian(pengembalian)) {
                    // Update status transaksi
                    transaksiDAO.updateStatus(pengembalian.getId_transaksi(), "kembali");
                    
                    // Kembalikan stok kostum
                    List<DetailTransaksi> details = detailDAO.getDetailByTransaksi(pengembalian.getId_transaksi());
                    for (DetailTransaksi detail : details) {
                        kostumDAO.restoreStok(detail.getId_kostum(), detail.getJumlah());
                    }
                    
                    String message = "Pengembalian berhasil diproses!";
                    if (denda > 0) {
                        message += " Denda keterlambatan: Rp " + String.format("%,.0f", denda);
                    }
                    
                    session.setAttribute("message", message);
                    session.setAttribute("messageType", "success");
                } else {
                    session.setAttribute("message", "Pengembalian gagal diproses!");
                    session.setAttribute("messageType", "danger");
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
            session.setAttribute("messageType", "danger");
        }
        
        response.sendRedirect("pengembalian.jsp");
    }
}