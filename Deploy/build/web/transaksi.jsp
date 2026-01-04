<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.config.Helper" %>
<%@page import="com.sewakostum.dao.TransaksiDAO" %>
<%@page import="com.sewakostum.dao.PenyewaDAO" %>
<%@page import="com.sewakostum.dao.KostumDAO" %>
<%@page import="com.sewakostum.model.Transaksi" %>
<%@page import="com.sewakostum.model.Penyewa" %>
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
    
    TransaksiDAO transaksiDAO = new TransaksiDAO();
    PenyewaDAO penyewaDAO = new PenyewaDAO();
    KostumDAO kostumDAO = new KostumDAO();
    
    List<Transaksi> transaksiList = transaksiDAO.getAllTransaksi();
    List<Penyewa> penyewaList = penyewaDAO.getAllPenyewa();
    List<Kostum> kostumList = kostumDAO.getAvailableKostum();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaksi Sewa - Sistem Penyewaan</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%@include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <%@include file="includes/header.jsp" %>

        <div class="content-wrapper">
            <div class="page-header">
                <h1>Transaksi Sewa</h1>
                <p>Kelola transaksi penyewaan kostum dan properti</p>
            </div>

            <% if (message != null) { %>
                <div class="alert alert-<%= messageType %>">
                    <%= message %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h3>Daftar Transaksi</h3>
                    <button class="btn btn-primary" onclick="openModal('modalTambah')">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Tambah Transaksi
                    </button>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>ID Transaksi</th>
                                    <th>Penyewa</th>
                                    <th>Tanggal Sewa</th>
                                    <th>Tanggal Kembali</th>
                                    <th>Total Bayar</th>
                                    <th>Status</th>
                                    <th>Petugas</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                int no = 1;
                                for (Transaksi transaksi : transaksiList) { 
                                    String statusClass = "";
                                    if ("booking".equals(transaksi.getStatus())) {
                                        statusClass = "warning";
                                    } else if ("disewa".equals(transaksi.getStatus())) {
                                        statusClass = "info";
                                    } else {
                                        statusClass = "success";
                                    }
                                %>
                                <tr>
                                    <td><%= no++ %></td>
                                    <td><strong>#TR<%= String.format("%04d", transaksi.getId_transaksi()) %></strong></td>
                                    <td><%= transaksi.getNama_penyewa() %></td>
                                    <td><%= Helper.formatTanggal(transaksi.getTanggal_sewa()) %></td>
                                    <td><%= Helper.formatTanggal(transaksi.getTanggal_kembali()) %></td>
                                    <td><%= Helper.formatRupiah(transaksi.getTotal_bayar()) %></td>
                                    <td><span class="badge badge-<%= statusClass %>"><%= transaksi.getStatus().substring(0, 1).toUpperCase() + transaksi.getStatus().substring(1) %></span></td>
                                    <td><%= transaksi.getNama_user() %></td>
                                    <td>
                                        <button class="btn btn-info btn-sm" onclick="lihatDetail(<%= transaksi.getId_transaksi() %>)">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                                <circle cx="12" cy="12" r="3"></circle>
                                            </svg>
                                        </button>
                                        <button class="btn btn-warning btn-sm" onclick='updateStatus(<%= transaksi.getId_transaksi() %>, "<%= transaksi.getStatus() %>")'>
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                            </svg>
                                        </button>
                                        <a href="TransaksiServlet?action=delete&id=<%= transaksi.getId_transaksi() %>" class="btn btn-danger btn-sm" onclick="return confirm('Yakin ingin menghapus transaksi ini?')">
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
        <div class="modal-content" style="max-width: 800px;">
            <div class="modal-header">
                <h3>Tambah Transaksi Baru</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalTambah')">✕</button>
            </div>
            <form action="TransaksiServlet" method="POST" id="formTransaksi">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="id_user" value="<%= session.getAttribute(Constants.SESSION_USER_ID) %>">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Penyewa</label>
                        <select name="id_penyewa" id="id_penyewa" class="form-control" required>
                            <option value="">Pilih Penyewa</option>
                            <% for (Penyewa penyewa : penyewaList) { %>
                            <option value="<%= penyewa.getId_penyewa() %>"><%= penyewa.getNama_penyewa() %> - <%= penyewa.getNo_hp() %></option>
                            <% } %>
                        </select>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                        <div class="form-group">
                            <label>Tanggal Sewa</label>
                            <input type="date" name="tanggal_sewa" id="tanggal_sewa" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label>Tanggal Kembali</label>
                            <input type="date" name="tanggal_kembali" id="tanggal_kembali" class="form-control" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Status</label>
                        <select name="status" class="form-control" required>
                            <option value="booking">Booking</option>
                            <option value="disewa">Disewa</option>
                        </select>
                    </div>

                    <hr style="margin: 25px 0;">
                    <h4 style="margin-bottom: 15px;">Pilih Kostum/Properti</h4>

                    <div id="itemContainer">
                        <div class="item-row" style="display: grid; grid-template-columns: 2fr 1fr auto; gap: 15px; margin-bottom: 15px;">
                            <div class="form-group" style="margin-bottom: 0;">
                                <select name="id_kostum[]" class="form-control kostum-select" required onchange="updateHarga(this)">
                                    <option value="">Pilih Kostum/Properti</option>
                                    <% for (Kostum kostum : kostumList) { %>
                                    <option value="<%= kostum.getId_kostum() %>" data-harga="<%= kostum.getHarga_sewa() %>" data-stok="<%= kostum.getStok() %>">
                                        <%= kostum.getNama_kostum() %> - <%= Helper.formatRupiah(kostum.getHarga_sewa()) %>/hari (Stok: <%= kostum.getStok() %>)
                                    </option>
                                    <% } %>
                                </select>
                            </div>
                            <div class="form-group" style="margin-bottom: 0;">
                                <input type="number" name="jumlah[]" class="form-control jumlah-input" placeholder="Jumlah" min="1" required onchange="hitungTotal()">
                            </div>
                            <button type="button" class="btn btn-danger btn-sm" onclick="removeItem(this)" style="height: fit-content;">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <line x1="18" y1="6" x2="6" y2="18"></line>
                                    <line x1="6" y1="6" x2="18" y2="18"></line>
                                </svg>
                            </button>
                        </div>
                    </div>

                    <button type="button" class="btn btn-success btn-sm" onclick="addItem()">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Tambah Item
                    </button>

                    <div style="margin-top: 20px; padding: 15px; background: #f9f9f9; border-radius: 10px;">
                        <h4>Total Bayar: <span id="totalBayar">Rp 0</span></h4>
                        <input type="hidden" name="total_bayar" id="total_bayar" value="0">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('modalTambah')">Batal</button>
                    <button type="submit" class="btn btn-primary">Simpan Transaksi</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Modal Update Status -->
    <div class="modal" id="modalStatus">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Update Status Transaksi</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalStatus')">✕</button>
            </div>
            <form action="TransaksiServlet" method="POST">
                <input type="hidden" name="action" value="updateStatus">
                <input type="hidden" name="id_transaksi" id="status_id_transaksi">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Status</label>
                        <select name="status" id="status_transaksi" class="form-control" required>
                            <option value="booking">Booking</option>
                            <option value="disewa">Disewa</option>
                            <option value="kembali">Kembali</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('modalStatus')">Batal</button>
                    <button type="submit" class="btn btn-primary">Update</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Modal Detail -->
    <div class="modal" id="modalDetail">
        <div class="modal-content" style="max-width: 800px;">
            <div class="modal-header">
                <h3>Detail Transaksi</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalDetail')">✕</button>
            </div>
            <div class="modal-body" id="detailContent">
                <!-- Content akan diisi via AJAX -->
            </div>
        </div>
    </div>

    <script>
        function openModal(id) {
            document.getElementById(id).classList.add('active');
        }

        function closeModal(id) {
            document.getElementById(id).classList.remove('active');
        }

        function updateStatus(id, currentStatus) {
            document.getElementById('status_id_transaksi').value = id;
            document.getElementById('status_transaksi').value = currentStatus;
            openModal('modalStatus');
        }

        function lihatDetail(id) {
            fetch('get_detail_transaksi.jsp?id=' + id)
                .then(response => response.text())
                .then(data => {
                    document.getElementById('detailContent').innerHTML = data;
                    openModal('modalDetail');
                });
        }

        function addItem() {
            const container = document.getElementById('itemContainer');
            const newRow = container.firstElementChild.cloneNode(true);
            newRow.querySelectorAll('select, input').forEach(input => {
                input.value = '';
                if (input.classList.contains('kostum-select')) {
                    input.onchange = function() { updateHarga(this); };
                }
                if (input.classList.contains('jumlah-input')) {
                    input.onchange = function() { hitungTotal(); };
                }
            });
            container.appendChild(newRow);
        }

        function removeItem(btn) {
            const container = document.getElementById('itemContainer');
            if (container.children.length > 1) {
                btn.closest('.item-row').remove();
                hitungTotal();
            } else {
                alert('Minimal harus ada 1 item!');
            }
        }

        function updateHarga(select) {
            hitungTotal();
        }

        function hitungTotal() {
            let total = 0;
            const rows = document.querySelectorAll('.item-row');
            
            const tanggalSewa = new Date(document.getElementById('tanggal_sewa').value);
            const tanggalKembali = new Date(document.getElementById('tanggal_kembali').value);
            
            if (tanggalSewa && tanggalKembali && tanggalSewa <= tanggalKembali) {
                const diffTime = Math.abs(tanggalKembali - tanggalSewa);
                const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                const durasi = diffDays < 1 ? 1 : diffDays;
                
                rows.forEach(row => {
                    const select = row.querySelector('.kostum-select');
                    const jumlahInput = row.querySelector('.jumlah-input');
                    
                    if (select.value && jumlahInput.value) {
                        const harga = parseFloat(select.options[select.selectedIndex].getAttribute('data-harga'));
                        const jumlah = parseFloat(jumlahInput.value);
                        const stok = parseInt(select.options[select.selectedIndex].getAttribute('data-stok'));
                        
                        if (jumlah > stok) {
                            alert('Jumlah melebihi stok yang tersedia!');
                            jumlahInput.value = stok;
                            return;
                        }
                        
                        total += harga * jumlah * durasi;
                    }
                });
            }
            
            document.getElementById('totalBayar').textContent = 'Rp ' + total.toLocaleString('id-ID');
            document.getElementById('total_bayar').value = total;
        }

        // Set default dates
        document.addEventListener('DOMContentLoaded', function() {
            const today = new Date().toISOString().split('T')[0];
            const tomorrow = new Date();
            tomorrow.setDate(tomorrow.getDate() + 1);
            const tomorrowStr = tomorrow.toISOString().split('T')[0];
            
            document.getElementById('tanggal_sewa').value = today;
            document.getElementById('tanggal_kembali').value = tomorrowStr;
            
            // Add event listeners for date changes
            document.getElementById('tanggal_sewa').addEventListener('change', hitungTotal);
            document.getElementById('tanggal_kembali').addEventListener('change', hitungTotal);
        });

        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                event.target.classList.remove('active');
            }
        }
    </script>
</body>
</html>