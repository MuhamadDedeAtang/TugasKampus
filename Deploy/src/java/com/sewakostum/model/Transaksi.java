package com.sewakostum.model;

import java.util.Date;

public class Transaksi {
    private int id_transaksi;
    private int id_penyewa;
    private int id_user;
    private Date tanggal_sewa;
    private Date tanggal_kembali;
    private double total_bayar;
    private String status;
    private Date created_at;
    private String nama_penyewa; // Untuk join
    private String nama_user;    // Untuk join
    
    public Transaksi() {}
    
    // Getters and Setters
    public int getId_transaksi() {
        return id_transaksi;
    }
    
    public void setId_transaksi(int id_transaksi) {
        this.id_transaksi = id_transaksi;
    }
    
    public int getId_penyewa() {
        return id_penyewa;
    }
    
    public void setId_penyewa(int id_penyewa) {
        this.id_penyewa = id_penyewa;
    }
    
    public int getId_user() {
        return id_user;
    }
    
    public void setId_user(int id_user) {
        this.id_user = id_user;
    }
    
    public Date getTanggal_sewa() {
        return tanggal_sewa;
    }
    
    public void setTanggal_sewa(Date tanggal_sewa) {
        this.tanggal_sewa = tanggal_sewa;
    }
    
    public Date getTanggal_kembali() {
        return tanggal_kembali;
    }
    
    public void setTanggal_kembali(Date tanggal_kembali) {
        this.tanggal_kembali = tanggal_kembali;
    }
    
    public double getTotal_bayar() {
        return total_bayar;
    }
    
    public void setTotal_bayar(double total_bayar) {
        this.total_bayar = total_bayar;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Date getCreated_at() {
        return created_at;
    }
    
    public void setCreated_at(Date created_at) {
        this.created_at = created_at;
    }
    
    public String getNama_penyewa() {
        return nama_penyewa;
    }
    
    public void setNama_penyewa(String nama_penyewa) {
        this.nama_penyewa = nama_penyewa;
    }
    
    public String getNama_user() {
        return nama_user;
    }
    
    public void setNama_user(String nama_user) {
        this.nama_user = nama_user;
    }
}