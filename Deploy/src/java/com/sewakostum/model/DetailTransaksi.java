package com.sewakostum.model;

public class DetailTransaksi {
    private int id_detail;
    private int id_transaksi;
    private int id_kostum;
    private int jumlah;
    private double subtotal;
    private String nama_kostum; // Untuk join
    private String kategori;    // Untuk join
    private double harga_sewa;  // Untuk join
    
    public DetailTransaksi() {}
    
    // Getters and Setters
    public int getId_detail() {
        return id_detail;
    }
    
    public void setId_detail(int id_detail) {
        this.id_detail = id_detail;
    }
    
    public int getId_transaksi() {
        return id_transaksi;
    }
    
    public void setId_transaksi(int id_transaksi) {
        this.id_transaksi = id_transaksi;
    }
    
    public int getId_kostum() {
        return id_kostum;
    }
    
    public void setId_kostum(int id_kostum) {
        this.id_kostum = id_kostum;
    }
    
    public int getJumlah() {
        return jumlah;
    }
    
    public void setJumlah(int jumlah) {
        this.jumlah = jumlah;
    }
    
    public double getSubtotal() {
        return subtotal;
    }
    
    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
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
    
    public double getHarga_sewa() {
        return harga_sewa;
    }
    
    public void setHarga_sewa(double harga_sewa) {
        this.harga_sewa = harga_sewa;
    }
}