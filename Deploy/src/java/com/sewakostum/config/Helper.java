package com.sewakostum.config;

import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class Helper {
    
    // Format Rupiah
    public static String formatRupiah(double angka) {
        DecimalFormat kursIndonesia = (DecimalFormat) DecimalFormat.getCurrencyInstance();
        DecimalFormatSymbols formatRp = new DecimalFormatSymbols();
        formatRp.setCurrencySymbol("Rp ");
        formatRp.setMonetaryDecimalSeparator(',');
        formatRp.setGroupingSeparator('.');
        kursIndonesia.setDecimalFormatSymbols(formatRp);
        return kursIndonesia.format(angka).replace(",00", "");
    }
    
    // Format tanggal Indonesia
    public static String formatTanggal(Date date) {
        if (date == null) return "";
        String[] bulan = {
            "Januari", "Februari", "Maret", "April", "Mei", "Juni",
            "Juli", "Agustus", "September", "Oktober", "November", "Desember"
        };
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String[] pecahkan = sdf.format(date).split("-");
        return pecahkan[2] + " " + bulan[Integer.parseInt(pecahkan[1]) - 1] + " " + pecahkan[0];
    }
    
    public static String formatTanggal(String tanggalStr) {
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(tanggalStr);
            return formatTanggal(date);
        } catch (Exception e) {
            return tanggalStr;
        }
    }
    
    // Escape string untuk mencegah SQL Injection
    public static String escape(String input) {
        if (input == null) return null;
        return input
            .replace("\\", "\\\\")
            .replace("\"", "\\\"")
            .replace("'", "\\'");
    }
    
    // Get current date
    public static String getCurrentDate() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        return sdf.format(new Date());
    }
    
    // Get current date time
    public static String getCurrentDateTime() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(new Date());
    }
}