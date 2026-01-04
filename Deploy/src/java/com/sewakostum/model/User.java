package com.sewakostum.model;

import java.util.Date;

public class User {
    private int id_user;
    private String nama_user;
    private String username;
    private String password;
    private String level;
    private Date created_at;
    
    public User() {}
    
    public User(int id_user, String nama_user, String username, String password, String level, Date created_at) {
        this.id_user = id_user;
        this.nama_user = nama_user;
        this.username = username;
        this.password = password;
        this.level = level;
        this.created_at = created_at;
    }
    
    // Getters and Setters
    public int getId_user() {
        return id_user;
    }
    
    public void setId_user(int id_user) {
        this.id_user = id_user;
    }
    
    public String getNama_user() {
        return nama_user;
    }
    
    public void setNama_user(String nama_user) {
        this.nama_user = nama_user;
    }
    
    public String getUsername() {
        return username;
    }
    
    public void setUsername(String username) {
        this.username = username;
    }
    
    public String getPassword() {
        return password;
    }
    
    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getLevel() {
        return level;
    }
    
    public void setLevel(String level) {
        this.level = level;
    }
    
    public Date getCreated_at() {
        return created_at;
    }
    
    public void setCreated_at(Date created_at) {
        this.created_at = created_at;
    }
}