package com.sewakostum.model;

import java.util.Date;

public class Kostum {
    private int id_kostum;
    private String nama_kostum;
    private String kategori;
    private int stok;
    private double harga_sewa;
    private String kondisi;
    private String foto;
    private Date created_at;
    
    public Kostum() {}
    
    // Getters and Setters
    public int getId_kostum() {
        return id_kostum;
    }
    
    public void setId_kostum(int id_kostum) {
        this.id_kostum = id_kostum;
    }
    
    public String getNama_kostum() {
        return nama_kostum;
    }
    
    public void setNama_kostum(String nama_kostum) {
        this.nama_kostum = nama_kostum;
    }
    
    public String getKategori() {
        return kategori;
    }
    
    public void setKategori(String kategori) {
        this.kategori = kategori;
    }
    
    public int getStok() {
        return stok;
    }
    
    public void setStok(int stok) {
        this.stok = stok;
    }
    
    public double getHarga_sewa() {
        return harga_sewa;
    }
    
    public void setHarga_sewa(double harga_sewa) {
        this.harga_sewa = harga_sewa;
    }
    
    public String getKondisi() {
        return kondisi;
    }
    
    public void setKondisi(String kondisi) {
        this.kondisi = kondisi;
    }
    
    public String getFoto() {
        return foto;
    }
    
    public void setFoto(String foto) {
        this.foto = foto;
    }
    
    public Date getCreated_at() {
        return created_at;
    }
    
    public void setCreated_at(Date created_at) {
        this.created_at = created_at;
    }
}