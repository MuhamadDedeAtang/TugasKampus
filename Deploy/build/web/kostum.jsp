<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.config.Helper" %>
<%@page import="com.sewakostum.dao.KostumDAO" %>
<%@page import="com.sewakostum.model.Kostum" %>
<%@page import="java.util.List" %>
<%
    // Check login and role
    if (session.getAttribute(Constants.SESSION_LOGIN) == null || 
        Constants.LEVEL_OWNER.equals(session.getAttribute(Constants.SESSION_LEVEL))) {
        response.sendRedirect("index.jsp");
        return;
    }

    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    session.removeAttribute("message");
    session.removeAttribute("messageType");
    
    KostumDAO kostumDAO = new KostumDAO();
    List<Kostum> kostumList = kostumDAO.getAllKostum();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kostum & Properti - Sistem Penyewaan</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%@include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <%@include file="includes/header.jsp" %>

        <div class="content-wrapper">
            <div class="page-header">
                <h1>Kostum & Properti</h1>
                <p>Kelola data kostum dan properti event</p>
            </div>

            <% if (message != null) { %>
                <div class="alert alert-<%= messageType %>">
                    <%= message %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h3>Daftar Kostum & Properti</h3>
                    <button class="btn btn-primary" onclick="openModal('modalTambah')">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Tambah Data
                    </button>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Foto</th>
                                    <th>Nama</th>
                                    <th>Kategori</th>
                                    <th>Stok</th>
                                    <th>Harga Sewa</th>
                                    <th>Kondisi</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                int no = 1;
                                for (Kostum kostum : kostumList) { 
                                    String badgeColor = "";
                                    if ("baik".equals(kostum.getKondisi())) {
                                        badgeColor = "success";
                                    } else if ("rusak ringan".equals(kostum.getKondisi())) {
                                        badgeColor = "warning";
                                    } else {
                                        badgeColor = "danger";
                                    }
                                %>
                                <tr>
                                    <td><%= no++ %></td>
                                    <td>
                                        <img src="assets/img/<%= kostum.getFoto() %>" alt="<%= kostum.getNama_kostum() %>" style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                                    </td>
                                    <td><%= kostum.getNama_kostum() %></td>
                                    <td><span class="badge badge-info"><%= kostum.getKategori().substring(0, 1).toUpperCase() + kostum.getKategori().substring(1) %></span></td>
                                    <td><%= kostum.getStok() %> pcs</td>
                                    <td><%= Helper.formatRupiah(kostum.getHarga_sewa()) %></td>
                                    <td>
                                        <span class="badge badge-<%= badgeColor %>"><%= kostum.getKondisi().substring(0, 1).toUpperCase() + kostum.getKondisi().substring(1) %></span>
                                    </td>
                                    <td>
                                        <button class="btn btn-warning btn-sm" onclick='editData(<%= kostum.getId_kostum() %>, "<%= kostum.getNama_kostum() %>", "<%= kostum.getKategori() %>", <%= kostum.getStok() %>, <%= kostum.getHarga_sewa() %>, "<%= kostum.getKondisi() %>", "<%= kostum.getFoto() %>")'>
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                            </svg>
                                        </button>
                                        <a href="KostumServlet?action=delete&id=<%= kostum.getId_kostum() %>" class="btn btn-danger btn-sm" onclick="return confirm('Yakin ingin menghapus data ini?')">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <polyline points="3 6 5 6 21 6"></polyline>
                                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                            </svg>
                                        </a>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Tambah -->
    <div class="modal" id="modalTambah">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Tambah Kostum & Properti</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalTambah')">✕</button>
            </div>
            <form action="KostumServlet" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="action" value="add">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Kostum/Properti</label>
                        <input type="text" name="nama_kostum" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Kategori</label>
                        <select name="kategori" class="form-control" required>
                            <option value="">Pilih Kategori</option>
                            <option value="kostum">Kostum</option>
                            <option value="properti">Properti</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Stok</label>
                        <input type="number" name="stok" class="form-control" min="0" required>
                    </div>
                    <div class="form-group">
                        <label>Harga Sewa</label>
                        <input type="number" name="harga_sewa" class="form-control" min="0" required>
                    </div>
                    <div class="form-group">
                        <label>Kondisi</label>
                        <select name="kondisi" class="form-control" required>
                            <option value="baik">Baik</option>
                            <option value="rusak ringan">Rusak Ringan</option>
                            <option value="rusak berat">Rusak Berat</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Foto</label>
                        <input type="file" name="foto" class="form-control" accept="image/*" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('modalTambah')">Batal</button>
                    <button type="submit" class="btn btn-primary">Simpan</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Modal Edit -->
    <div class="modal" id="modalEdit">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Edit Kostum & Properti</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalEdit')">✕</button>
            </div>
            <form action="KostumServlet" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id_kostum" id="edit_id_kostum">
                <input type="hidden" name="foto_lama" id="edit_foto_lama">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Kostum/Properti</label>
                        <input type="text" name="nama_kostum" id="edit_nama_kostum" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Kategori</label>
                        <select name="kategori" id="edit_kategori" class="form-control" required>
                            <option value="kostum">Kostum</option>
                            <option value="properti">Properti</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Stok</label>
                        <input type="number" name="stok" id="edit_stok" class="form-control" min="0" required>
                    </div>
                    <div class="form-group">
                        <label>Harga Sewa</label>
                        <input type="number" name="harga_sewa" id="edit_harga_sewa" class="form-control" min="0" required>
                    </div>
                    <div class="form-group">
                        <label>Kondisi</label>
                        <select name="kondisi" id="edit_kondisi" class="form-control" required>
                            <option value="baik">Baik</option>
                            <option value="rusak ringan">Rusak Ringan</option>
                            <option value="rusak berat">Rusak Berat</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Foto (Kosongkan jika tidak ingin mengubah)</label>
                        <input type="file" name="foto" class="form-control" accept="image/*">
                        <img id="edit_preview" src="" style="width: 100px; margin-top: 10px; border-radius: 8px;">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('modalEdit')">Batal</button>
                    <button type="submit" class="btn btn-primary">Update</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openModal(id) {
            document.getElementById(id).classList.add('active');
        }

        function closeModal(id) {
            document.getElementById(id).classList.remove('active');
        }

        function editData(id, nama, kategori, stok, harga, kondisi, foto) {
            document.getElementById('edit_id_kostum').value = id;
            document.getElementById('edit_nama_kostum').value = nama;
            document.getElementById('edit_kategori').value = kategori;
            document.getElementById('edit_stok').value = stok;
            document.getElementById('edit_harga_sewa').value = harga;
            document.getElementById('edit_kondisi').value = kondisi;
            document.getElementById('edit_foto_lama').value = foto;
            document.getElementById('edit_preview').src = 'assets/img/' + foto;
            openModal('modalEdit');
        }

        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                event.target.classList.remove('active');
            }
        }
    </script>
</body>
</html>