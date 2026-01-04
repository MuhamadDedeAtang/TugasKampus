package com.sewakostum.model;

import java.util.Date;

public class Penyewa {
    private int id_penyewa;
    private String nama_penyewa;
    private String no_hp;
    private String alamat;
    private String email;
    private Date created_at;
    
    public Penyewa() {}
    
    // Getters and Setters
    public int getId_penyewa() {
        return id_penyewa;
    }
    
    public void setId_penyewa(int id_penyewa) {
        this.id_penyewa = id_penyewa;
    }
    
    public String getNama_penyewa() {
        return nama_penyewa;
    }
    
    public void setNama_penyewa(String nama_penyewa) {
        this.nama_penyewa = nama_penyewa;
    }
    
    public String getNo_hp() {
        return no_hp;
    }
    
    public void setNo_hp(String no_hp) {
        this.no_hp = no_hp;
    }
    
    public String getAlamat() {
        return alamat;
    }
    
    public void setAlamat(String alamat) {
        this.alamat = alamat;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public Date getCreated_at() {
        return created_at;
    }
    
    public void setCreated_at(Date created_at) {
        this.created_at = created_at;
    }
}