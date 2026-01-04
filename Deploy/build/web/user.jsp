<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.dao.UserDAO" %>
<%@page import="com.sewakostum.model.User" %>
<%@page import="java.util.List" %>
<%
    // Check login and must be admin
    if (session.getAttribute(Constants.SESSION_LOGIN) == null || 
        !Constants.LEVEL_ADMIN.equals(session.getAttribute(Constants.SESSION_LEVEL))) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    session.removeAttribute("message");
    session.removeAttribute("messageType");
    
    UserDAO userDAO = new UserDAO();
    List<User> userList = userDAO.getAllUsers();
    
    int currentUserId = (Integer) session.getAttribute(Constants.SESSION_USER_ID);
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kelola User - Sistem Penyewaan</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%@include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <%@include file="includes/header.jsp" %>

        <div class="content-wrapper">
            <div class="page-header">
                <h1>Kelola User</h1>
                <p>Manajemen user dan hak akses sistem</p>
            </div>

            <% if (message != null) { %>
                <div class="alert alert-<%= messageType %>">
                    <%= message %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h3>Daftar User</h3>
                    <button class="btn btn-primary" onclick="openModal('modalTambah')">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Tambah User
                    </button>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Nama Lengkap</th>
                                    <th>Username</th>
                                    <th>Level</th>
                                    <th>Dibuat</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                int no = 1;
                                for (User user : userList) { 
                                    String levelClass = "";
                                    if (Constants.LEVEL_ADMIN.equals(user.getLevel())) {
                                        levelClass = "danger";
                                    } else if (Constants.LEVEL_PEGAWAI.equals(user.getLevel())) {
                                        levelClass = "info";
                                    } else {
                                        levelClass = "warning";
                                    }
                                %>
                                <tr>
                                    <td><%= no++ %></td>
                                    <td><%= user.getNama_user() %></td>
                                    <td><strong><%= user.getUsername() %></strong></td>
                                    <td><span class="badge badge-<%= levelClass %>"><%= user.getLevel().substring(0, 1).toUpperCase() + user.getLevel().substring(1) %></span></td>
                                    <td><%= new java.text.SimpleDateFormat("dd MMM yyyy").format(user.getCreated_at()) %></td>
                                    <td>
                                        <button class="btn btn-warning btn-sm" onclick='editData(<%= user.getId_user() %>, "<%= user.getNama_user() %>", "<%= user.getUsername() %>", "<%= user.getLevel() %>")'>
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                            </svg>
                                        </button>
                                        <% if (user.getId_user() != currentUserId) { %>
                                        <a href="UserServlet?action=delete&id=<%= user.getId_user() %>" class="btn btn-danger btn-sm" onclick="return confirm('Yakin ingin menghapus user ini?')">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <polyline points="3 6 5 6 21 6"></polyline>
                                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                            </svg>
                                        </a>
                                        <% } else { %>
                                        <button class="btn btn-secondary btn-sm" disabled title="Tidak dapat menghapus akun sendiri">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <rect x="5" y="2" width="14" height="20" rx="2" ry="2"></rect>
                                                <line x1="12" y1="18" x2="12.01" y2="18"></line>
                                            </svg>
                                        </button>
                                        <% } %>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Info Hak Akses -->
            <div class="card">
                <div class="card-header">
                    <h3>Informasi Hak Akses</h3>
                </div>
                <div class="card-body">
                    <table style="width: 100%;">
                        <thead>
                            <tr style="background: #f9f9f9;">
                                <th style="padding: 12px;">Level</th>
                                <th style="padding: 12px;">Hak Akses</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="padding: 12px;"><span class="badge badge-danger">Admin</span></td>
                                <td style="padding: 12px;">Akses penuh ke semua fitur termasuk kelola user</td>
                            </tr>
                            <tr>
                                <td style="padding: 12px;"><span class="badge badge-info">Pegawai</span></td>
                                <td style="padding: 12px;">Dapat mengelola kostum, penyewa, transaksi, pengembalian, dan laporan</td>
                            </tr>
                            <tr>
                                <td style="padding: 12px;"><span class="badge badge-warning">Owner</span></td>
                                <td style="padding: 12px;">Hanya dapat melihat dashboard dan laporan (read-only)</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Tambah -->
    <div class="modal" id="modalTambah">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Tambah User Baru</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalTambah')">✕</button>
            </div>
            <form action="UserServlet" method="POST">
                <input type="hidden" name="action" value="add">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Lengkap</label>
                        <input type="text" name="nama_user" class="form-control" placeholder="Masukkan nama lengkap" required>
                    </div>
                    <div class="form-group">
                        <label>Username</label>
                        <input type="text" name="username" class="form-control" placeholder="Username untuk login" required>
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <input type="password" name="password" class="form-control" placeholder="Minimal 6 karakter" minlength="6" required>
                    </div>
                    <div class="form-group">
                        <label>Level</label>
                        <select name="level" class="form-control" required>
                            <option value="">Pilih Level</option>
                            <option value="admin">Admin</option>
                            <option value="pegawai">Pegawai</option>
                            <option value="owner">Owner</option>
                        </select>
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
                <h3>Edit User</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalEdit')">✕</button>
            </div>
            <form action="UserServlet" method="POST">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id_user" id="edit_id_user">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Lengkap</label>
                        <input type="text" name="nama_user" id="edit_nama_user" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Username</label>
                        <input type="text" name="username" id="edit_username" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Password <small style="color: #666;">(Kosongkan jika tidak ingin mengubah)</small></label>
                        <input type="password" name="password" class="form-control" placeholder="Masukkan password baru">
                    </div>
                    <div class="form-group">
                        <label>Level</label>
                        <select name="level" id="edit_level" class="form-control" required>
                            <option value="admin">Admin</option>
                            <option value="pegawai">Pegawai</option>
                            <option value="owner">Owner</option>
                        </select>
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

        function editData(id, nama, username, level) {
            document.getElementById('edit_id_user').value = id;
            document.getElementById('edit_nama_user').value = nama;
            document.getElementById('edit_username').value = username;
            document.getElementById('edit_level').value = level;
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