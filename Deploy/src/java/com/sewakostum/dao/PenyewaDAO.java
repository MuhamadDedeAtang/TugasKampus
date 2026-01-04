package com.sewakostum.dao;

import com.sewakostum.model.Penyewa;
import com.sewakostum.config.DatabaseConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PenyewaDAO {
    
    // Get all penyewa
    public List<Penyewa> getAllPenyewa() {
        List<Penyewa> penyewaList = new ArrayList<>();
        String query = "SELECT * FROM penyewa ORDER BY id_penyewa DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Penyewa penyewa = new Penyewa();
                penyewa.setId_penyewa(rs.getInt("id_penyewa"));
                penyewa.setNama_penyewa(rs.getString("nama_penyewa"));
                penyewa.setNo_hp(rs.getString("no_hp"));
                penyewa.setAlamat(rs.getString("alamat"));
                penyewa.setEmail(rs.getString("email"));
                penyewa.setCreated_at(rs.getTimestamp("created_at"));
                penyewaList.add(penyewa);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return penyewaList;
    }
    
    // Get penyewa by ID
    public Penyewa getPenyewaById(int id) {
        Penyewa penyewa = null;
        String query = "SELECT * FROM penyewa WHERE id_penyewa = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                penyewa = new Penyewa();
                penyewa.setId_penyewa(rs.getInt("id_penyewa"));
                penyewa.setNama_penyewa(rs.getString("nama_penyewa"));
                penyewa.setNo_hp(rs.getString("no_hp"));
                penyewa.setAlamat(rs.getString("alamat"));
                penyewa.setEmail(rs.getString("email"));
                penyewa.setCreated_at(rs.getTimestamp("created_at"));
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return penyewa;
    }
    
    // Add penyewa
    public boolean addPenyewa(Penyewa penyewa) {
        String query = "INSERT INTO penyewa (nama_penyewa, no_hp, alamat, email) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, penyewa.getNama_penyewa());
            pstmt.setString(2, penyewa.getNo_hp());
            pstmt.setString(3, penyewa.getAlamat());
            pstmt.setString(4, penyewa.getEmail());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Update penyewa
    public boolean updatePenyewa(Penyewa penyewa) {
        String query = "UPDATE penyewa SET nama_penyewa = ?, no_hp = ?, alamat = ?, email = ? WHERE id_penyewa = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, penyewa.getNama_penyewa());
            pstmt.setString(2, penyewa.getNo_hp());
            pstmt.setString(3, penyewa.getAlamat());
            pstmt.setString(4, penyewa.getEmail());
            pstmt.setInt(5, penyewa.getId_penyewa());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Delete penyewa
    public boolean deletePenyewa(int id) {
        String query = "DELETE FROM penyewa WHERE id_penyewa = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}