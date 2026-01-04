package com.sewakostum.dao;

import com.sewakostum.model.Transaksi;
import com.sewakostum.model.DetailTransaksi;
import com.sewakostum.config.DatabaseConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TransaksiDAO {
    
    // Get all transaksi
    public List<Transaksi> getAllTransaksi() {
        List<Transaksi> transaksiList = new ArrayList<>();
        String query = "SELECT t.*, p.nama_penyewa, u.nama_user " +
                      "FROM transaksi t " +
                      "JOIN penyewa p ON t.id_penyewa = p.id_penyewa " +
                      "JOIN user u ON t.id_user = u.id_user " +
                      "ORDER BY t.id_transaksi DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Transaksi transaksi = new Transaksi();
                transaksi.setId_transaksi(rs.getInt("id_transaksi"));
                transaksi.setId_penyewa(rs.getInt("id_penyewa"));
                transaksi.setId_user(rs.getInt("id_user"));
                transaksi.setTanggal_sewa(rs.getDate("tanggal_sewa"));
                transaksi.setTanggal_kembali(rs.getDate("tanggal_kembali"));
                transaksi.setTotal_bayar(rs.getDouble("total_bayar"));
                transaksi.setStatus(rs.getString("status"));
                transaksi.setCreated_at(rs.getTimestamp("created_at"));
                transaksi.setNama_penyewa(rs.getString("nama_penyewa"));
                transaksi.setNama_user(rs.getString("nama_user"));
                transaksiList.add(transaksi);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return transaksiList;
    }
    
    // Get transaksi by ID
    public Transaksi getTransaksiById(int id) {
        Transaksi transaksi = null;
        String query = "SELECT t.*, p.nama_penyewa, p.no_hp, p.alamat, p.email, u.nama_user " +
                      "FROM transaksi t " +
                      "JOIN penyewa p ON t.id_penyewa = p.id_penyewa " +
                      "JOIN user u ON t.id_user = u.id_user " +
                      "WHERE t.id_transaksi = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                transaksi = new Transaksi();
                transaksi.setId_transaksi(rs.getInt("id_transaksi"));
                transaksi.setId_penyewa(rs.getInt("id_penyewa"));
                transaksi.setId_user(rs.getInt("id_user"));
                transaksi.setTanggal_sewa(rs.getDate("tanggal_sewa"));
                transaksi.setTanggal_kembali(rs.getDate("tanggal_kembali"));
                transaksi.setTotal_bayar(rs.getDouble("total_bayar"));
                transaksi.setStatus(rs.getString("status"));
                transaksi.setCreated_at(rs.getTimestamp("created_at"));
                transaksi.setNama_penyewa(rs.getString("nama_penyewa"));
                transaksi.setNama_user(rs.getString("nama_user"));
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return transaksi;
    }
    
    // Get detail transaksi
    public List<DetailTransaksi> getDetailTransaksi(int id_transaksi) {
        List<DetailTransaksi> detailList = new ArrayList<>();
        String query = "SELECT dt.*, k.nama_kostum, k.kategori, k.harga_sewa " +
                      "FROM detail_transaksi dt " +
                      "JOIN kostum k ON dt.id_kostum = k.id_kostum " +
                      "WHERE dt.id_transaksi = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id_transaksi);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                DetailTransaksi detail = new DetailTransaksi();
                detail.setId_detail(rs.getInt("id_detail"));
                detail.setId_transaksi(rs.getInt("id_transaksi"));
                detail.setId_kostum(rs.getInt("id_kostum"));
                detail.setJumlah(rs.getInt("jumlah"));
                detail.setSubtotal(rs.getDouble("subtotal"));
                detail.setNama_kostum(rs.getString("nama_kostum"));
                detail.setKategori(rs.getString("kategori"));
                detail.setHarga_sewa(rs.getDouble("harga_sewa"));
                detailList.add(detail);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return detailList;
    }
    
    // Get active transactions
    public List<Transaksi> getActiveTransactions() {
        List<Transaksi> transaksiList = new ArrayList<>();
        String query = "SELECT t.*, p.nama_penyewa " +
                      "FROM transaksi t " +
                      "JOIN penyewa p ON t.id_penyewa = p.id_penyewa " +
                      "WHERE t.status = 'disewa' " +
                      "ORDER BY t.tanggal_kembali ASC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Transaksi transaksi = new Transaksi();
                transaksi.setId_transaksi(rs.getInt("id_transaksi"));
                transaksi.setId_penyewa(rs.getInt("id_penyewa"));
                transaksi.setId_user(rs.getInt("id_user"));
                transaksi.setTanggal_sewa(rs.getDate("tanggal_sewa"));
                transaksi.setTanggal_kembali(rs.getDate("tanggal_kembali"));
                transaksi.setTotal_bayar(rs.getDouble("total_bayar"));
                transaksi.setStatus(rs.getString("status"));
                transaksi.setCreated_at(rs.getTimestamp("created_at"));
                transaksi.setNama_penyewa(rs.getString("nama_penyewa"));
                transaksiList.add(transaksi);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return transaksiList;
    }
    
    // Add transaksi
    public int addTransaksi(Transaksi transaksi) {
        String query = "INSERT INTO transaksi (id_penyewa, tanggal_sewa, tanggal_kembali, total_bayar, status, id_user) " +
                      "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, transaksi.getId_penyewa());
            pstmt.setDate(2, new java.sql.Date(transaksi.getTanggal_sewa().getTime()));
            pstmt.setDate(3, new java.sql.Date(transaksi.getTanggal_kembali().getTime()));
            pstmt.setDouble(4, transaksi.getTotal_bayar());
            pstmt.setString(5, transaksi.getStatus());
            pstmt.setInt(6, transaksi.getId_user());
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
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
    
    // Update status transaksi
    public boolean updateStatus(int id, String status) {
        String query = "UPDATE transaksi SET status = ? WHERE id_transaksi = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, id);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Delete transaksi
    public boolean deleteTransaksi(int id) {
        String query = "DELETE FROM transaksi WHERE id_transaksi = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Get statistics for dashboard
    public int getTotalKostum() {
        String query = "SELECT COUNT(*) as total FROM kostum";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getTotalPenyewa() {
        String query = "SELECT COUNT(*) as total FROM penyewa";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public int getActiveTransactionsCount() {
        String query = "SELECT COUNT(*) as total FROM transaksi WHERE status IN ('booking', 'disewa')";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public double getMonthlyIncome() {
        String query = "SELECT SUM(total_bayar) as total FROM transaksi " +
                      "WHERE DATE_FORMAT(tanggal_sewa, '%Y-%m') = DATE_FORMAT(CURDATE(), '%Y-%m') " +
                      "AND status != 'booking'";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                return rs.getDouble("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
        // Add this method to TransaksiDAO class
    public List<Transaksi> getTransaksiByDateRange(String startDate, String endDate) {
        List<Transaksi> transaksiList = new ArrayList<>();
        String query = "SELECT t.*, p.nama_penyewa, u.nama_user " +
                      "FROM transaksi t " +
                      "JOIN penyewa p ON t.id_penyewa = p.id_penyewa " +
                      "JOIN user u ON t.id_user = u.id_user " +
                      "WHERE t.tanggal_sewa BETWEEN ? AND ? " +
                      "ORDER BY t.id_transaksi DESC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {

            pstmt.setString(1, startDate);
            pstmt.setString(2, endDate);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Transaksi transaksi = new Transaksi();
                transaksi.setId_transaksi(rs.getInt("id_transaksi"));
                transaksi.setId_penyewa(rs.getInt("id_penyewa"));
                transaksi.setId_user(rs.getInt("id_user"));
                transaksi.setTanggal_sewa(rs.getDate("tanggal_sewa"));
                transaksi.setTanggal_kembali(rs.getDate("tanggal_kembali"));
                transaksi.setTotal_bayar(rs.getDouble("total_bayar"));
                transaksi.setStatus(rs.getString("status"));
                transaksi.setCreated_at(rs.getTimestamp("created_at"));
                transaksi.setNama_penyewa(rs.getString("nama_penyewa"));
                transaksi.setNama_user(rs.getString("nama_user"));
                transaksiList.add(transaksi);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return transaksiList;
    }
}