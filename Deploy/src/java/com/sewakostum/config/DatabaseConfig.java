package com.sewakostum.config;

import java.sql.Connection;
import java.sql.SQLException;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DatabaseConfig {
    private static final Logger LOGGER = Logger.getLogger(DatabaseConfig.class.getName());
    private static DataSource dataSource = null;
    
    static {
        try {
            // Coba menggunakan JNDI (Connection Pool) terlebih dahulu
            Context initContext = new InitialContext();
            Context envContext = (Context) initContext.lookup("java:/comp/env");
            dataSource = (DataSource) envContext.lookup("jdbc/sistem_sewa_kostum");
            LOGGER.info("JNDI DataSource loaded successfully");
        } catch (NamingException e) {
            LOGGER.log(Level.WARNING, "JNDI DataSource not found, using DriverManager", e);
            // Load MySQL Driver untuk fallback
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                LOGGER.info("MySQL JDBC Driver loaded successfully (fallback)");
            } catch (ClassNotFoundException ex) {
                LOGGER.log(Level.SEVERE, "MySQL JDBC Driver not found", ex);
                throw new RuntimeException("MySQL JDBC Driver not found", ex);
            }
        }
    }
    
    public static Connection getConnection() throws SQLException {
        if (dataSource != null) {
            // Gunakan Connection Pool
            return dataSource.getConnection();
        } else {
            // Fallback ke DriverManager
            return java.sql.DriverManager.getConnection(
                Constants.DB_URL, 
                Constants.DB_USER, 
                Constants.DB_PASS
            );
        }
    }
    
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Failed to close database connection", e);
            }
        }
    }
}