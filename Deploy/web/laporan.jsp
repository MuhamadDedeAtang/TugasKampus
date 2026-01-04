<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.config.Helper" %>
<%@page import="com.sewakostum.dao.TransaksiDAO" %>
<%@page import="com.sewakostum.dao.PengembalianDAO" %>
<%@page import="com.sewakostum.model.Transaksi" %>
<%@page import="java.util.List" %>
<%@page import="java.util.Date" %>
<%@page import="java.text.SimpleDateFormat" %>
<%
    // Check login
    if (session.getAttribute(Constants.SESSION_LOGIN) == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Default filter
    String tanggalAwal = request.getParameter("tanggal_awal");
    String tanggalAkhir = request.getParameter("tanggal_akhir");
    
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    if (tanggalAwal == null || tanggalAwal.isEmpty()) {
        tanggalAwal = new SimpleDateFormat("yyyy-MM-01").format(new Date());
    }
    if (tanggalAkhir == null || tanggalAkhir.isEmpty()) {
        tanggalAkhir = sdf.format(new Date());
    }
    
    TransaksiDAO transaksiDAO = new TransaksiDAO();
    PengembalianDAO pengembalianDAO = new PengembalianDAO();
    
    // Get filtered transactions
    List<Transaksi> transaksiList = transaksiDAO.getTransaksiByDateRange(tanggalAwal, tanggalAkhir);
    
    // Calculate statistics
    int totalTransaksi = transaksiList.size();
    double totalPendapatan = 0;
    double totalDenda = pengembalianDAO.getTotalDenda(tanggalAwal, tanggalAkhir);
    
    for (Transaksi transaksi : transaksiList) {
        if (!"booking".equals(transaksi.getStatus())) {
            totalPendapatan += transaksi.getTotal_bayar();
        }
    }
    
    double grandTotal = totalPendapatan + totalDenda;
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Laporan - Sistem Penyewaan</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
    <style>
        @media print {
            .no-print {
                display: none !important;
            }
            .sidebar {
                display: none !important;
            }
            .header {
                display: none !important;
            }
            .main-content {
                margin-left: 0 !important;
            }
            .card {
                box-shadow: none !important;
                border: 1px solid #ddd !important;
            }
            body {
                background: white !important;
                color: black !important;
            }
            .badge {
                border: 1px solid #ddd !important;
            }
        }
        
        .print-header, .print-footer {
            display: none;
        }
        
        @media print {
            .print-header, .print-footer {
                display: block !important;
            }
        }
    </style>
</head>
<body>
    <div class="no-print">
        <%@include file="includes/sidebar.jsp" %>
    </div>

    <div class="main-content">
        <div class="no-print">
            <%@include file="includes/header.jsp" %>
        </div>

        <div class="content-wrapper">
            <div class="page-header no-print">
                <h1>Laporan Transaksi</h1>
                <p>Laporan pendapatan dan transaksi penyewaan</p>
            </div>

            <!-- Print Header -->
            <div class="print-header" style="text-align: center; margin-bottom: 30px;">
                <h2 style="margin-bottom: 5px;">LAPORAN TRANSAKSI PENYEWAAN</h2>
                <h3 style="margin-bottom: 5px; color: #666;">Sistem Penyewaan Kostum & Properti Event</h3>
                <p style="margin: 0;">Periode: <%= Helper.formatTanggal(tanggalAwal) %> - <%= Helper.formatTanggal(tanggalAkhir) %></p>
                <hr style="margin: 20px 0; border-color: #ccc;">
            </div>

            <!-- Filter -->
            <div class="card no-print">
                <div class="card-body">
                    <form action="" method="GET" style="display: flex; gap: 15px; align-items: end;">
                        <div class="form-group" style="margin-bottom: 0; flex: 1;">
                            <label>Tanggal Awal</label>
                            <input type="date" name="tanggal_awal" class="form-control" value="<%= tanggalAwal %>" required>
                        </div>
                        <div class="form-group" style="margin-bottom: 0; flex: 1;">
                            <label>Tanggal Akhir</label>
                            <input type="date" name="tanggal_akhir" class="form-control" value="<%= tanggalAkhir %>" required>
                        </div>
                        <button type="submit" class="btn btn-primary">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <circle cx="11" cy="11" r="8"></circle>
                                <path d="m21 21-4.35-4.35"></path>
                            </svg>
                            Filter
                        </button>
                        <button type="button" class="btn btn-success" onclick="window.print()">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <polyline points="6 9 6 2 18 2 18 9"></polyline>
                                <path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"></path>
                                <rect x="6" y="14" width="12" height="8"></rect>
                            </svg>
                            Cetak PDF
                        </button>
                    </form>
                </div>
            </div>

            <!-- Statistik -->
            <div class="stats-grid" style="margin-bottom: 30px;">
                <div class="stat-card">
                    <div class="stat-icon" style="background: #8ecae6;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <rect x="2" y="7" width="20" height="14" rx="2" ry="2"></rect>
                            <path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"></path>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= totalTransaksi %></h3>
                        <p>Total Transaksi</p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon" style="background: #06a77d;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="1" x2="12" y2="23"></line>
                            <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= Helper.formatRupiah(totalPendapatan) %></h3>
                        <p>Total Pendapatan</p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon" style="background: #ffb703;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="12" r="10"></circle>
                            <polyline points="12 6 12 12 16 14"></polyline>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= Helper.formatRupiah(totalDenda) %></h3>
                        <p>Total Denda</p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon" style="background: #219ebc;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                            <circle cx="12" cy="7" r="4"></circle>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= Helper.formatRupiah(grandTotal) %></h3>
                        <p>Grand Total</p>
                    </div>
                </div>
            </div>

            <!-- Tabel Laporan -->
            <div class="card">
                <div class="card-header">
                    <h3>Detail Transaksi</h3>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>ID Transaksi</th>
                                    <th>Tanggal</th>
                                    <th>Penyewa</th>
                                    <th>Status</th>
                                    <th>Total Bayar</th>
                                    <th>Denda</th>
                                    <th>Total + Denda</th>
                                    <th class="no-print">Petugas</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                int no = 1;
                                for (Transaksi transaksi : transaksiList) { 
                                    double totalAkhir = transaksi.getTotal_bayar();
                                    // Get denda for this transaction
                                    double dendaTransaksi = 0; // You need to implement this
                                    totalAkhir += dendaTransaksi;
                                    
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
                                    <td><%= Helper.formatTanggal(transaksi.getTanggal_sewa()) %></td>
                                    <td><%= transaksi.getNama_penyewa() %></td>
                                    <td><span class="badge badge-<%= statusClass %>"><%= transaksi.getStatus().substring(0, 1).toUpperCase() + transaksi.getStatus().substring(1) %></span></td>
                                    <td><%= Helper.formatRupiah(transaksi.getTotal_bayar()) %></td>
                                    <td>
                                        <% if (dendaTransaksi > 0) { %>
                                            <span class="badge badge-danger"><%= Helper.formatRupiah(dendaTransaksi) %></span>
                                        <% } else { %>
                                            -
                                        <% } %>
                                    </td>
                                    <td><strong><%= Helper.formatRupiah(totalAkhir) %></strong></td>
                                    <td class="no-print"><%= transaksi.getNama_user() %></td>
                                </tr>
                                <% } %>
                            </tbody>
                            <tfoot style="background: #f9f9f9; font-weight: bold;">
                                <tr>
                                    <td colspan="5" style="text-align: right; padding: 15px;">TOTAL:</td>
                                    <td style="padding: 15px;"><%= Helper.formatRupiah(totalPendapatan) %></td>
                                    <td style="padding: 15px;"><%= Helper.formatRupiah(totalDenda) %></td>
                                    <td style="padding: 15px; color: #06a77d;"><%= Helper.formatRupiah(grandTotal) %></td>
                                    <td class="no-print"></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Print Footer -->
            <div class="print-footer" style="margin-top: 50px; text-align: right; padding-top: 20px; border-top: 1px solid #ccc;">
                <p style="margin: 0;">Dicetak pada: <%= new SimpleDateFormat("dd MMMM yyyy HH:mm").format(new Date()) %> WIB</p>
                <p style="margin: 5px 0 30px;">Petugas: <%= session.getAttribute(Constants.SESSION_USER_NAME) %></p>
                <p style="margin: 0;">_______________________</p>
                <p style="margin: 5px 0 0;">Tanda Tangan & Stempel</p>
            </div>
        </div>
    </div>

    <script>
        // Set tanggal hari ini sebagai default jika tidak ada parameter
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (!urlParams.has('tanggal_awal') || !urlParams.has('tanggal_akhir')) {
                const today = new Date().toISOString().split('T')[0];
                const firstDay = today.substring(0, 8) + '01';
                // Form sudah memiliki value default dari PHP
            }
        }
    </script>
</body>
</html>