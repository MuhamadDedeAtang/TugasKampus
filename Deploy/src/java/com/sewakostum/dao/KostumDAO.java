package com.sewakostum.dao;

import com.sewakostum.model.Kostum;
import com.sewakostum.config.DatabaseConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class KostumDAO {
    
    // Get all kostum
    public List<Kostum> getAllKostum() {
        List<Kostum> kostumList = new ArrayList<>();
        String query = "SELECT * FROM kostum ORDER BY id_kostum DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Kostum kostum = new Kostum();
                kostum.setId_kostum(rs.getInt("id_kostum"));
                kostum.setNama_kostum(rs.getString("nama_kostum"));
                kostum.setKategori(rs.getString("kategori"));
                kostum.setStok(rs.getInt("stok"));
                kostum.setHarga_sewa(rs.getDouble("harga_sewa"));
                kostum.setKondisi(rs.getString("kondisi"));
                kostum.setFoto(rs.getString("foto"));
                kostum.setCreated_at(rs.getTimestamp("created_at"));
                kostumList.add(kostum);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return kostumList;
    }
    
    // Get kostum by ID
    public Kostum getKostumById(int id) {
        Kostum kostum = null;
        String query = "SELECT * FROM kostum WHERE id_kostum = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                kostum = new Kostum();
                kostum.setId_kostum(rs.getInt("id_kostum"));
                kostum.setNama_kostum(rs.getString("nama_kostum"));
                kostum.setKategori(rs.getString("kategori"));
                kostum.setStok(rs.getInt("stok"));
                kostum.setHarga_sewa(rs.getDouble("harga_sewa"));
                kostum.setKondisi(rs.getString("kondisi"));
                kostum.setFoto(rs.getString("foto"));
                kostum.setCreated_at(rs.getTimestamp("created_at"));
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return kostum;
    }
    
    // Get available kostum (stok > 0)
    public List<Kostum> getAvailableKostum() {
        List<Kostum> kostumList = new ArrayList<>();
        String query = "SELECT * FROM kostum WHERE stok > 0 ORDER BY nama_kostum";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Kostum kostum = new Kostum();
                kostum.setId_kostum(rs.getInt("id_kostum"));
                kostum.setNama_kostum(rs.getString("nama_kostum"));
                kostum.setKategori(rs.getString("kategori"));
                kostum.setStok(rs.getInt("stok"));
                kostum.setHarga_sewa(rs.getDouble("harga_sewa"));
                kostum.setKondisi(rs.getString("kondisi"));
                kostum.setFoto(rs.getString("foto"));
                kostum.setCreated_at(rs.getTimestamp("created_at"));
                kostumList.add(kostum);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return kostumList;
    }
    
    // Add kostum
    public boolean addKostum(Kostum kostum) {
        String query = "INSERT INTO kostum (nama_kostum, kategori, stok, harga_sewa, kondisi, foto) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, kostum.getNama_kostum());
            pstmt.setString(2, kostum.getKategori());
            pstmt.setInt(3, kostum.getStok());
            pstmt.setDouble(4, kostum.getHarga_sewa());
            pstmt.setString(5, kostum.getKondisi());
            pstmt.setString(6, kostum.getFoto());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Update kostum
    public boolean updateKostum(Kostum kostum) {
        String query = "UPDATE kostum SET nama_kostum = ?, kategori = ?, stok = ?, harga_sewa = ?, kondisi = ?, foto = ? WHERE id_kostum = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, kostum.getNama_kostum());
            pstmt.setString(2, kostum.getKategori());
            pstmt.setInt(3, kostum.getStok());
            pstmt.setDouble(4, kostum.getHarga_sewa());
            pstmt.setString(5, kostum.getKondisi());
            pstmt.setString(6, kostum.getFoto());
            pstmt.setInt(7, kostum.getId_kostum());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Delete kostum
    public boolean deleteKostum(int id) {
        String query = "DELETE FROM kostum WHERE id_kostum = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Update stok
    public boolean updateStok(int id, int jumlah) {
        String query = "UPDATE kostum SET stok = stok - ? WHERE id_kostum = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, jumlah);
            pstmt.setInt(2, id);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Restore stok
    public boolean restoreStok(int id, int jumlah) {
        String query = "UPDATE kostum SET stok = stok + ? WHERE id_kostum = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, jumlah);
            pstmt.setInt(2, id);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}