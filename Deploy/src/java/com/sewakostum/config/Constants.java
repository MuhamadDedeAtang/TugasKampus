package com.sewakostum.config;

public class Constants {
    // Database configuration
    public static final String DB_URL = "jdbc:mysql://localhost:3306/sistem_sewa_kostum?useUnicode=true&characterEncoding=UTF-8&useSSL=false&serverTimezone=Asia/Jakarta";
    public static final String DB_USER = "root";
    public static final String DB_PASS = "";
    
    // Upload path - RELATIVE PATH untuk Tomcat
    public static final String UPLOAD_PATH = "assets/img/";
    public static final String UPLOAD_DIR = "assets/img";
    
    // Denda per hari
    public static final double DENDA_PER_HARI = 10000;
    
    // Session attributes
    public static final String SESSION_LOGIN = "login";
    public static final String SESSION_USER_ID = "user_id";
    public static final String SESSION_USER_NAME = "user_name";
    public static final String SESSION_USERNAME = "username";
    public static final String SESSION_LEVEL = "level";
    
    // User levels
    public static final String LEVEL_ADMIN = "admin";
    public static final String LEVEL_PEGAWAI = "pegawai";
    public static final String LEVEL_OWNER = "owner";
    
    // Messages
    public static final String MESSAGE = "message";
    public static final String MESSAGE_TYPE = "messageType";
}