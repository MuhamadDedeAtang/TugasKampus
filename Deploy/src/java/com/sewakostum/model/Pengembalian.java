package com.sewakostum.model;

import java.util.Date;

public class Pengembalian {
    private int id_pengembalian;
    private int id_transaksi;
    private Date tanggal_pengembalian;
    private double denda;
    private String keterangan;
    private Date created_at;
    private String nama_penyewa; // Untuk join
    private Date tanggal_kembali; // Untuk join
    private double total_bayar;   // Untuk join
    
    public Pengembalian() {}
    
    // Getters and Setters
    public int getId_pengembalian() {
        return id_pengembalian;
    }
    
    public void setId_pengembalian(int id_pengembalian) {
        this.id_pengembalian = id_pengembalian;
    }
    
    public int getId_transaksi() {
        return id_transaksi;
    }
    
    public void setId_transaksi(int id_transaksi) {
        this.id_transaksi = id_transaksi;
    }
    
    public Date getTanggal_pengembalian() {
        return tanggal_pengembalian;
    }
    
    public void setTanggal_pengembalian(Date tanggal_pengembalian) {
        this.tanggal_pengembalian = tanggal_pengembalian;
    }
    
    public double getDenda() {
        return denda;
    }
    
    public void setDenda(double denda) {
        this.denda = denda;
    }
    
    public String getKeterangan() {
        return keterangan;
    }
    
    public void setKeterangan(String keterangan) {
        this.keterangan = keterangan;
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
}