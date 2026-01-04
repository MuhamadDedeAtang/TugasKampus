<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.dao.PenyewaDAO" %>
<%@page import="com.sewakostum.model.Penyewa" %>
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
    
    PenyewaDAO penyewaDAO = new PenyewaDAO();
    List<Penyewa> penyewaList = penyewaDAO.getAllPenyewa();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Data Penyewa - Sistem Penyewaan</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%@include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <%@include file="includes/header.jsp" %>

        <div class="content-wrapper">
            <div class="page-header">
                <h1>Data Penyewa</h1>
                <p>Kelola data penyewa kostum dan properti</p>
            </div>

            <% if (message != null) { %>
                <div class="alert alert-<%= messageType %>">
                    <%= message %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h3>Daftar Penyewa</h3>
                    <button class="btn btn-primary" onclick="openModal('modalTambah')">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Tambah Penyewa
                    </button>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Nama Penyewa</th>
                                    <th>No. HP</th>
                                    <th>Alamat</th>
                                    <th>Email</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                int no = 1;
                                for (Penyewa penyewa : penyewaList) { 
                                %>
                                <tr>
                                    <td><%= no++ %></td>
                                    <td><%= penyewa.getNama_penyewa() %></td>
                                    <td><%= penyewa.getNo_hp() %></td>
                                    <td><%= penyewa.getAlamat() %></td>
                                    <td><%= penyewa.getEmail() != null ? penyewa.getEmail() : "-" %></td>
                                    <td>
                                        <button class="btn btn-warning btn-sm" onclick='editData(<%= penyewa.getId_penyewa() %>, "<%= penyewa.getNama_penyewa() %>", "<%= penyewa.getNo_hp() %>", "<%= penyewa.getAlamat().replace("\"", "\\\"").replace("\n", " ") %>", "<%= penyewa.getEmail() != null ? penyewa.getEmail() : "" %>")'>
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                            </svg>
                                        </button>
                                        <a href="PenyewaServlet?action=delete&id=<%= penyewa.getId_penyewa() %>" class="btn btn-danger btn-sm" onclick="return confirm('Yakin ingin menghapus penyewa ini?')">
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
                <h3>Tambah Data Penyewa</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalTambah')">✕</button>
            </div>
            <form action="PenyewaServlet" method="POST">
                <input type="hidden" name="action" value="add">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Penyewa</label>
                        <input type="text" name="nama_penyewa" class="form-control" placeholder="Masukkan nama lengkap" required>
                    </div>
                    <div class="form-group">
                        <label>No. HP</label>
                        <input type="text" name="no_hp" class="form-control" placeholder="08xxxxxxxxxx" required>
                    </div>
                    <div class="form-group">
                        <label>Alamat</label>
                        <textarea name="alamat" class="form-control" rows="3" placeholder="Masukkan alamat lengkap" required></textarea>
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" class="form-control" placeholder="email@example.com">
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
                <h3>Edit Data Penyewa</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalEdit')">✕</button>
            </div>
            <form action="PenyewaServlet" method="POST">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id_penyewa" id="edit_id_penyewa">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Penyewa</label>
                        <input type="text" name="nama_penyewa" id="edit_nama_penyewa" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>No. HP</label>
                        <input type="text" name="no_hp" id="edit_no_hp" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Alamat</label>
                        <textarea name="alamat" id="edit_alamat" class="form-control" rows="3" required></textarea>
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" id="edit_email" class="form-control">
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

        function editData(id, nama, noHp, alamat, email) {
            document.getElementById('edit_id_penyewa').value = id;
            document.getElementById('edit_nama_penyewa').value = nama;
            document.getElementById('edit_no_hp').value = noHp;
            document.getElementById('edit_alamat').value = alamat;
            document.getElementById('edit_email').value = email;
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