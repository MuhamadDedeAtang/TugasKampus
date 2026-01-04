<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.config.Helper" %>
<%@page import="com.sewakostum.dao.PengembalianDAO" %>
<%@page import="com.sewakostum.dao.TransaksiDAO" %>
<%@page import="com.sewakostum.model.Pengembalian" %>
<%@page import="com.sewakostum.model.Transaksi" %>
<%@page import="java.util.List" %>
<%@page import="java.util.Date" %>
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
    
    PengembalianDAO pengembalianDAO = new PengembalianDAO();
    TransaksiDAO transaksiDAO = new TransaksiDAO();
    
    List<Pengembalian> pengembalianList = pengembalianDAO.getAllPengembalian();
    List<Transaksi> belumKembaliList = transaksiDAO.getActiveTransactions();
    
    Date today = new Date();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pengembalian - Sistem Penyewaan</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%@include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <%@include file="includes/header.jsp" %>

        <div class="content-wrapper">
            <div class="page-header">
                <h1>Pengembalian & Denda</h1>
                <p>Proses pengembalian kostum dan perhitungan denda keterlambatan</p>
            </div>

            <% if (message != null) { %>
                <div class="alert alert-<%= messageType %>">
                    <%= message %>
                </div>
            <% } %>

            <!-- Transaksi yang Belum Dikembalikan -->
            <div class="card">
                <div class="card-header">
                    <h3>Transaksi Belum Dikembalikan</h3>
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
                                    <th>Status</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                int no = 1;
                                for (Transaksi transaksi : belumKembaliList) { 
                                    boolean terlambat = transaksi.getTanggal_kembali().before(today);
                                %>
                                <tr style="<%= terlambat ? "background: #fff4cc;" : "" %>">
                                    <td><%= no++ %></td>
                                    <td><strong>#TR<%= String.format("%04d", transaksi.getId_transaksi()) %></strong></td>
                                    <td><%= transaksi.getNama_penyewa() %></td>
                                    <td><%= Helper.formatTanggal(transaksi.getTanggal_sewa()) %></td>
                                    <td>
                                        <%= Helper.formatTanggal(transaksi.getTanggal_kembali()) %>
                                        <% if (terlambat) { %>
                                            <br><span class="badge badge-danger">Terlambat!</span>
                                        <% } %>
                                    </td>
                                    <td><span class="badge badge-info"><%= transaksi.getStatus().substring(0, 1).toUpperCase() + transaksi.getStatus().substring(1) %></span></td>
                                    <td>
                                        <button class="btn btn-success btn-sm" onclick='prosesPengembalian(<%= transaksi.getId_transaksi() %>, "<%= transaksi.getNama_penyewa() %>", "<%= Helper.formatTanggal(transaksi.getTanggal_kembali()) %>", <%= transaksi.getTotal_bayar() %>)'>
                                            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                <polyline points="9 11 12 14 22 4"></polyline>
                                                <path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"></path>
                                            </svg>
                                            Proses Pengembalian
                                        </button>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Riwayat Pengembalian -->
            <div class="card">
                <div class="card-header">
                    <h3>Riwayat Pengembalian</h3>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>ID Transaksi</th>
                                    <th>Penyewa</th>
                                    <th>Tanggal Kembali (Seharusnya)</th>
                                    <th>Tanggal Pengembalian (Aktual)</th>
                                    <th>Total Bayar</th>
                                    <th>Denda</th>
                                    <th>Total + Denda</th>
                                    <th>Keterangan</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                no = 1;
                                for (Pengembalian pengembalian : pengembalianList) { 
                                    double totalAkhir = pengembalian.getTotal_bayar() + pengembalian.getDenda();
                                %>
                                <tr>
                                    <td><%= no++ %></td>
                                    <td><strong>#TR<%= String.format("%04d", pengembalian.getId_transaksi()) %></strong></td>
                                    <td><%= pengembalian.getNama_penyewa() %></td>
                                    <td><%= Helper.formatTanggal(pengembalian.getTanggal_kembali()) %></td>
                                    <td><%= Helper.formatTanggal(pengembalian.getTanggal_pengembalian()) %></td>
                                    <td><%= Helper.formatRupiah(pengembalian.getTotal_bayar()) %></td>
                                    <td>
                                        <% if (pengembalian.getDenda() > 0) { %>
                                            <span class="badge badge-danger"><%= Helper.formatRupiah(pengembalian.getDenda()) %></span>
                                        <% } else { %>
                                            <span class="badge badge-success">Tidak ada</span>
                                        <% } %>
                                    </td>
                                    <td><strong><%= Helper.formatRupiah(totalAkhir) %></strong></td>
                                    <td><%= pengembalian.getKeterangan() != null ? pengembalian.getKeterangan() : "-" %></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Proses Pengembalian -->
    <div class="modal" id="modalPengembalian">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Proses Pengembalian</h3>
                <button class="btn btn-sm btn-secondary" onclick="closeModal('modalPengembalian')">✕</button>
            </div>
            <form action="PengembalianServlet" method="POST">
                <input type="hidden" name="action" value="process">
                <input type="hidden" name="id_transaksi" id="pg_id_transaksi">
                <input type="hidden" name="tanggal_kembali_seharusnya" id="pg_tanggal_kembali">
                <div class="modal-body">
                    <div class="alert alert-info">
                        <strong>Info Transaksi:</strong><br>
                        Penyewa: <span id="info_penyewa"></span><br>
                        Tanggal Kembali (Seharusnya): <span id="info_tanggal_kembali"></span><br>
                        Total Bayar: <span id="info_total_bayar"></span>
                    </div>

                    <div class="form-group">
                        <label>Tanggal Pengembalian Aktual</label>
                        <input type="date" name="tanggal_pengembalian" id="pg_tanggal_pengembalian" class="form-control" required>
                        <small style="color: #666; font-size: 12px;">Denda otomatis dihitung Rp 10.000 per hari keterlambatan</small>
                    </div>

                    <div class="form-group">
                        <label>Keterangan</label>
                        <textarea name="keterangan" class="form-control" rows="3" placeholder="Kondisi barang, catatan tambahan, dll..."></textarea>
                    </div>

                    <div id="info_denda" style="display: none; padding: 15px; background: #fff4cc; border-radius: 8px; margin-top: 15px;">
                        <strong style="color: #ff9500;">⚠️ Perkiraan Denda:</strong><br>
                        <span id="jumlah_denda" style="font-size: 18px; font-weight: 600; color: #e63946;"></span>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('modalPengembalian')">Batal</button>
                    <button type="submit" name="proses_pengembalian" class="btn btn-success">Proses Pengembalian</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        let tanggalKembaliData = '';

        function openModal(id) {
            document.getElementById(id).classList.add('active');
        }

        function closeModal(id) {
            document.getElementById(id).classList.remove('active');
        }

        function prosesPengembalian(id, penyewa, tanggalKembali, totalBayar) {
            document.getElementById('pg_id_transaksi').value = id;
            document.getElementById('info_penyewa').textContent = penyewa;
            document.getElementById('info_tanggal_kembali').textContent = tanggalKembali;
            document.getElementById('info_total_bayar').textContent = formatRupiah(totalBayar);
            
            // Parse tanggal untuk perhitungan denda
            const parts = tanggalKembali.split(' ');
            const bulanIndo = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 
                              'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
            const bulanIndex = bulanIndo.indexOf(parts[1]);
            const tahun = parts[2];
            const tanggal = parts[0];
            
            if (bulanIndex !== -1) {
                const bulan = (bulanIndex + 1).toString().padStart(2, '0');
                tanggalKembaliData = tahun + '-' + bulan + '-' + tanggal.padStart(2, '0');
                document.getElementById('pg_tanggal_kembali').value = tanggalKembaliData;
            }
            
            // Set tanggal hari ini sebagai default
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('pg_tanggal_pengembalian').value = today;
            
            hitungDenda();
            openModal('modalPengembalian');
        }

        document.getElementById('pg_tanggal_pengembalian').addEventListener('change', hitungDenda);

        function hitungDenda() {
            const tanggalPengembalian = document.getElementById('pg_tanggal_pengembalian').value;
            const tanggalKembali = tanggalKembaliData;
            
            if (tanggalKembali && tanggalPengembalian) {
                const date1 = new Date(tanggalKembali);
                const date2 = new Date(tanggalPengembalian);
                const diffTime = date2 - date1;
                const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                
                if (diffDays > 0) {
                    const denda = diffDays * 10000;
                    document.getElementById('info_denda').style.display = 'block';
                    document.getElementById('jumlah_denda').textContent = formatRupiah(denda) + ' (' + diffDays + ' hari terlambat)';
                } else {
                    document.getElementById('info_denda').style.display = 'none';
                }
            }
        }

        function formatRupiah(angka) {
            return 'Rp ' + parseInt(angka).toLocaleString('id-ID');
        }

        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                event.target.classList.remove('active');
            }
        }
    </script>
</body>
</html>