package com.sewakostum.dao;

import com.sewakostum.model.Pengembalian;
import com.sewakostum.config.DatabaseConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PengembalianDAO {
    
    // Get all pengembalian
    public List<Pengembalian> getAllPengembalian() {
        List<Pengembalian> pengembalianList = new ArrayList<>();
        String query = "SELECT pg.*, t.tanggal_kembali, t.total_bayar, p.nama_penyewa " +
                      "FROM pengembalian pg " +
                      "JOIN transaksi t ON pg.id_transaksi = t.id_transaksi " +
                      "JOIN penyewa p ON t.id_penyewa = p.id_penyewa " +
                      "ORDER BY pg.id_pengembalian DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Pengembalian pengembalian = new Pengembalian();
                pengembalian.setId_pengembalian(rs.getInt("id_pengembalian"));
                pengembalian.setId_transaksi(rs.getInt("id_transaksi"));
                pengembalian.setTanggal_pengembalian(rs.getDate("tanggal_pengembalian"));
                pengembalian.setDenda(rs.getDouble("denda"));
                pengembalian.setKeterangan(rs.getString("keterangan"));
                pengembalian.setCreated_at(rs.getTimestamp("created_at"));
                pengembalian.setTanggal_kembali(rs.getDate("tanggal_kembali"));
                pengembalian.setTotal_bayar(rs.getDouble("total_bayar"));
                pengembalian.setNama_penyewa(rs.getString("nama_penyewa"));
                pengembalianList.add(pengembalian);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return pengembalianList;
    }
    
    // Add pengembalian
    public boolean addPengembalian(Pengembalian pengembalian) {
        String query = "INSERT INTO pengembalian (id_transaksi, tanggal_pengembalian, denda, keterangan) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, pengembalian.getId_transaksi());
            pstmt.setDate(2, new java.sql.Date(pengembalian.getTanggal_pengembalian().getTime()));
            pstmt.setDouble(3, pengembalian.getDenda());
            pstmt.setString(4, pengembalian.getKeterangan());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Get total denda
    public double getTotalDenda(String startDate, String endDate) {
        String query = "SELECT SUM(denda) as total FROM pengembalian " +
                      "WHERE tanggal_pengembalian BETWEEN ? AND ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, startDate);
            pstmt.setString(2, endDate);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getDouble("total");
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}