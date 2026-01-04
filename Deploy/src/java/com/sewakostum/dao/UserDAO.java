package com.sewakostum.dao;

import com.sewakostum.model.User;
import com.sewakostum.config.DatabaseConfig;
import com.sewakostum.config.Helper;
import org.mindrot.jbcrypt.BCrypt;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.sewakostum.config.DatabaseConfig;
import com.sewakostum.model.User;
import org.mindrot.jbcrypt.BCrypt;
import java.sql.*;

public class UserDAO {
    
    // Login user
public User login(String username, String password) {
    User user = null;
    String query = "SELECT * FROM user WHERE username = ?";
    
    try (Connection conn = DatabaseConfig.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(query)) {
        
        pstmt.setString(1, username);
        ResultSet rs = pstmt.executeQuery();
        
        if (rs.next()) {
            String hashedPassword = rs.getString("password");
            
            // Debug: print untuk verifikasi
            System.out.println("Username: " + username);
            System.out.println("Hashed password from DB: " + hashedPassword);
            System.out.println("Input password: " + password);
            
            // Verifikasi password menggunakan BCrypt
            if (BCrypt.checkpw(password, hashedPassword)) {
                user = new User();
                user.setId_user(rs.getInt("id_user"));
                user.setNama_user(rs.getString("nama_user"));
                user.setUsername(rs.getString("username"));
                user.setPassword(hashedPassword);
                
                // Cek kolom "role" atau "level"
                try {
                    user.setLevel(rs.getString("role")); // coba kolom "role" dulu
                } catch (SQLException e) {
                    user.setLevel(rs.getString("level")); // fallback ke "level"
                }
                
                user.setCreated_at(rs.getTimestamp("created_at"));
                System.out.println("Login successful for user: " + username);
            } else {
                System.out.println("Password mismatch for user: " + username);
            }
        } else {
            System.out.println("User not found: " + username);
        }
        rs.close();
    } catch (SQLException e) {
        System.out.println("Database error in login: " + e.getMessage());
        e.printStackTrace();
    } catch (Exception e) {
        System.out.println("BCrypt error: " + e.getMessage());
        e.printStackTrace();
    }
    return user;
}
    
    // Get all users
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String query = "SELECT * FROM user ORDER BY id_user DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                User user = new User();
                user.setId_user(rs.getInt("id_user"));
                user.setNama_user(rs.getString("nama_user"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setLevel(rs.getString("level"));
                user.setCreated_at(rs.getTimestamp("created_at"));
                users.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }
    
    // Get user by ID
    public User getUserById(int id) {
        User user = null;
        String query = "SELECT * FROM user WHERE id_user = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                user = new User();
                user.setId_user(rs.getInt("id_user"));
                user.setNama_user(rs.getString("nama_user"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setLevel(rs.getString("level"));
                user.setCreated_at(rs.getTimestamp("created_at"));
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
    
    // Check if username exists
    public boolean isUsernameExists(String username) {
        String query = "SELECT COUNT(*) FROM user WHERE username = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Add new user
    public boolean addUser(User user) {
        String query = "INSERT INTO user (nama_user, username, password, level) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            // Hash password
            String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            
            pstmt.setString(1, user.getNama_user());
            pstmt.setString(2, user.getUsername());
            pstmt.setString(3, hashedPassword);
            pstmt.setString(4, user.getLevel());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Update user
    public boolean updateUser(User user) {
        String query;
        if (user.getPassword() != null && !user.getPassword().isEmpty()) {
            query = "UPDATE user SET nama_user = ?, username = ?, password = ?, level = ? WHERE id_user = ?";
        } else {
            query = "UPDATE user SET nama_user = ?, username = ?, level = ? WHERE id_user = ?";
        }
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            if (user.getPassword() != null && !user.getPassword().isEmpty()) {
                String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
                pstmt.setString(1, user.getNama_user());
                pstmt.setString(2, user.getUsername());
                pstmt.setString(3, hashedPassword);
                pstmt.setString(4, user.getLevel());
                pstmt.setInt(5, user.getId_user());
            } else {
                pstmt.setString(1, user.getNama_user());
                pstmt.setString(2, user.getUsername());
                pstmt.setString(3, user.getLevel());
                pstmt.setInt(4, user.getId_user());
            }
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Delete user
    public boolean deleteUser(int id) {
        String query = "DELETE FROM user WHERE id_user = ?";
        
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