package com.sewakostum.controller;

import com.sewakostum.dao.KostumDAO;
import com.sewakostum.model.Kostum;
import com.sewakostum.config.Constants;
import java.io.File;
import java.io.IOException;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet(name = "KostumServlet", urlPatterns = {"/KostumServlet"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 5,   // 5MB
    maxRequestSize = 1024 * 1024 * 10 // 10MB
)
public class KostumServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String action = request.getParameter("action");
        KostumDAO kostumDAO = new KostumDAO();
        HttpSession session = request.getSession();
        
        try {
            if ("add".equals(action)) {
                // Tambah kostum
                Kostum kostum = new Kostum();
                kostum.setNama_kostum(request.getParameter("nama_kostum"));
                kostum.setKategori(request.getParameter("kategori"));
                kostum.setStok(Integer.parseInt(request.getParameter("stok")));
                kostum.setHarga_sewa(Double.parseDouble(request.getParameter("harga_sewa")));
                kostum.setKondisi(request.getParameter("kondisi"));
                
                // Upload foto
                Part filePart = request.getPart("foto");
                String fileName = uploadImage(filePart);
                
                if (fileName != null) {
                    kostum.setFoto(fileName);
                    
                    if (kostumDAO.addKostum(kostum)) {
                        session.setAttribute("message", "Data berhasil ditambahkan!");
                        session.setAttribute("messageType", "success");
                    } else {
                        // Jika gagal insert database, hapus file yang sudah diupload
                        deleteImage(fileName);
                        session.setAttribute("message", "Data gagal ditambahkan!");
                        session.setAttribute("messageType", "danger");
                    }
                } else {
                    session.setAttribute("message", "Foto harus diupload!");
                    session.setAttribute("messageType", "danger");
                }
                
            } else if ("edit".equals(action)) {
                // Edit kostum
                int idKostum = Integer.parseInt(request.getParameter("id_kostum"));
                Kostum kostum = kostumDAO.getKostumById(idKostum);
                
                if (kostum != null) {
                    kostum.setNama_kostum(request.getParameter("nama_kostum"));
                    kostum.setKategori(request.getParameter("kategori"));
                    kostum.setStok(Integer.parseInt(request.getParameter("stok")));
                    kostum.setHarga_sewa(Double.parseDouble(request.getParameter("harga_sewa")));
                    kostum.setKondisi(request.getParameter("kondisi"));
                    
                    // Cek apakah foto diubah
                    String fotoLama = request.getParameter("foto_lama");
                    Part filePart = request.getPart("foto");
                    
                    if (filePart != null && filePart.getSize() > 0) {
                        // Upload foto baru
                        String newFileName = uploadImage(filePart);
                        if (newFileName != null) {
                            // Hapus foto lama jika ada
                            if (fotoLama != null && !fotoLama.isEmpty()) {
                                deleteImage(fotoLama);
                            }
                            kostum.setFoto(newFileName);
                        }
                    } else {
                        // Gunakan foto lama
                        kostum.setFoto(fotoLama);
                    }
                    
                    if (kostumDAO.updateKostum(kostum)) {
                        session.setAttribute("message", "Data berhasil diupdate!");
                        session.setAttribute("messageType", "success");
                    } else {
                        session.setAttribute("message", "Data gagal diupdate!");
                        session.setAttribute("messageType", "danger");
                    }
                } else {
                    session.setAttribute("message", "Data kostum tidak ditemukan!");
                    session.setAttribute("messageType", "danger");
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
            session.setAttribute("messageType", "danger");
        }
        
        response.sendRedirect("kostum.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        KostumDAO kostumDAO = new KostumDAO();
        HttpSession session = request.getSession();
        
        if ("delete".equals(action) && id != null) {
            try {
                int idKostum = Integer.parseInt(id);
                
                // Get kostum untuk mendapatkan nama foto
                Kostum kostum = kostumDAO.getKostumById(idKostum);
                if (kostum != null) {
                    // Hapus foto dari server
                    if (kostum.getFoto() != null && !kostum.getFoto().isEmpty()) {
                        deleteImage(kostum.getFoto());
                    }
                    
                    // Hapus dari database
                    if (kostumDAO.deleteKostum(idKostum)) {
                        session.setAttribute("message", "Data berhasil dihapus!");
                        session.setAttribute("messageType", "success");
                    } else {
                        session.setAttribute("message", "Data gagal dihapus!");
                        session.setAttribute("messageType", "danger");
                    }
                } else {
                    session.setAttribute("message", "Data tidak ditemukan!");
                    session.setAttribute("messageType", "danger");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("message", "ID tidak valid!");
                session.setAttribute("messageType", "danger");
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("message", "Terjadi kesalahan: " + e.getMessage());
                session.setAttribute("messageType", "danger");
            }
        }
        
        response.sendRedirect("kostum.jsp");
    }
    
    /**
     * Method untuk upload gambar ke server
     * @param filePart Part dari request
     * @return nama file yang disimpan, atau null jika gagal
     */
    private String uploadImage(Part filePart) throws IOException {
        if (filePart == null || filePart.getSize() == 0) {
            return null;
        }
        
        // Validasi tipe file
        String contentType = filePart.getContentType();
        if (!contentType.startsWith("image/")) {
            throw new IOException("File harus berupa gambar!");
        }
        
        // Get file extension
        String fileName = filePart.getSubmittedFileName();
        String extension = "";
        int i = fileName.lastIndexOf('.');
        if (i > 0 && i < fileName.length() - 1) {
            extension = fileName.substring(i + 1).toLowerCase();
        }
        
        // Validasi ekstensi file
        if (!isValidImageExtension(extension)) {
            throw new IOException("Ekstensi file tidak didukung! Gunakan JPG, JPEG, PNG, atau GIF.");
        }
        
        // Validasi ukuran file (max 5MB)
        if (filePart.getSize() > 5 * 1024 * 1024) {
            throw new IOException("Ukuran file terlalu besar! Maksimal 5MB.");
        }
        
        // Generate unique filename
        String newFileName = UUID.randomUUID().toString() + "." + extension;
        
        // **PATH UNTUK TOMCAT - Solusi yang lebih robust**
        // Dapatkan context path aplikasi
        String contextPath = getServletContext().getRealPath("");
        
        // Buat path upload (relatif terhadap aplikasi)
        String uploadPath = contextPath + File.separator + Constants.UPLOAD_DIR;
        
        // **DEBUG: Cetak path untuk troubleshooting**
        System.out.println("Context Path: " + contextPath);
        System.out.println("Upload Path: " + uploadPath);
        
        // Create upload directory if not exists
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            boolean created = uploadDir.mkdirs();
            if (!created) {
                throw new IOException("Gagal membuat direktori upload: " + uploadPath);
            }
            System.out.println("Direktori upload dibuat: " + uploadPath);
        }
        
        // Pastikan direktori writable
        if (!uploadDir.canWrite()) {
            throw new IOException("Direktori tidak dapat ditulis: " + uploadPath);
        }
        
        // Save file
        String filePath = uploadPath + File.separator + newFileName;
        try {
            filePart.write(filePath);
            System.out.println("File disimpan: " + filePath);
            
            // Verifikasi file tersimpan
            File savedFile = new File(filePath);
            if (!savedFile.exists() || savedFile.length() == 0) {
                throw new IOException("Gagal menyimpan file!");
            }
            
            return newFileName;
        } catch (IOException e) {
            // Jika gagal save, hapus file jika sudah terbuat sebagian
            new File(filePath).delete();
            throw new IOException("Gagal menyimpan file: " + e.getMessage());
        }
    }
    
    /**
     * Validasi ekstensi gambar
     */
    private boolean isValidImageExtension(String extension) {
        String[] allowedExtensions = {"jpg", "jpeg", "png", "gif", "bmp", "webp"};
        for (String ext : allowedExtensions) {
            if (ext.equalsIgnoreCase(extension)) {
                return true;
            }
        }
        return false;
    }
    
    /**
     * Method untuk menghapus gambar dari server
     */
    private void deleteImage(String fileName) {
        if (fileName == null || fileName.isEmpty()) {
            return;
        }
        
        try {
            String contextPath = getServletContext().getRealPath("");
            String filePath = contextPath + File.separator + Constants.UPLOAD_DIR + File.separator + fileName;
            File file = new File(filePath);
            
            if (file.exists()) {
                boolean deleted = file.delete();
                if (deleted) {
                    System.out.println("File dihapus: " + filePath);
                } else {
                    System.out.println("Gagal menghapus file: " + filePath);
                }
            }
        } catch (Exception e) {
            System.err.println("Error deleting image: " + e.getMessage());
        }
    }
    
    /**
     * Helper method untuk mendapatkan ekstensi file
     */
    private String getFileExtension(String fileName) {
        if (fileName == null) return "";
        int dotIndex = fileName.lastIndexOf('.');
        return (dotIndex == -1) ? "" : fileName.substring(dotIndex + 1);
    }
}