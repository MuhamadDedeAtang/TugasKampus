package com.sewakostum.dao;

import com.sewakostum.model.DetailTransaksi;
import com.sewakostum.config.DatabaseConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DetailTransaksiDAO {
    
    // Get detail by transaksi ID
    public List<DetailTransaksi> getDetailByTransaksi(int idTransaksi) {
        List<DetailTransaksi> detailList = new ArrayList<>();
        String query = "SELECT * FROM detail_transaksi WHERE id_transaksi = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, idTransaksi);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                DetailTransaksi detail = new DetailTransaksi();
                detail.setId_detail(rs.getInt("id_detail"));
                detail.setId_transaksi(rs.getInt("id_transaksi"));
                detail.setId_kostum(rs.getInt("id_kostum"));
                detail.setJumlah(rs.getInt("jumlah"));
                detail.setSubtotal(rs.getDouble("subtotal"));
                detailList.add(detail);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return detailList;
    }
    
    // Add detail transaksi
    public boolean addDetailTransaksi(DetailTransaksi detail) {
        String query = "INSERT INTO detail_transaksi (id_transaksi, id_kostum, jumlah, subtotal) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, detail.getId_transaksi());
            pstmt.setInt(2, detail.getId_kostum());
            pstmt.setInt(3, detail.getJumlah());
            pstmt.setDouble(4, detail.getSubtotal());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Delete detail by transaksi ID
    public boolean deleteByTransaksi(int idTransaksi) {
        String query = "DELETE FROM detail_transaksi WHERE id_transaksi = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, idTransaksi);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}