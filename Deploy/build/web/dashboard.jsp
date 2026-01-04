<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%@page import="com.sewakostum.config.Helper" %>
<%@page import="com.sewakostum.dao.TransaksiDAO" %>
<%@page import="com.sewakostum.dao.KostumDAO" %>
<%@page import="com.sewakostum.dao.PenyewaDAO" %>
<%@page import="com.sewakostum.model.Transaksi" %>
<%@page import="java.util.List" %>
<%@page import="java.util.ArrayList" %>
<%
    // Check if user is logged in
    if (session.getAttribute(Constants.SESSION_LOGIN) == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    
    // Get statistics
    TransaksiDAO transaksiDAO = new TransaksiDAO();
    KostumDAO kostumDAO = new KostumDAO();
    PenyewaDAO penyewaDAO = new PenyewaDAO();
    
    int totalKostum = kostumDAO.getAllKostum().size();
    int totalPenyewa = penyewaDAO.getAllPenyewa().size();
    int transaksiAktif = transaksiDAO.getActiveTransactionsCount();
    double pendapatanBulanIni = transaksiDAO.getMonthlyIncome();
    
    // Get recent transactions
    List<Transaksi> transaksiList = transaksiDAO.getAllTransaksi();
    List<Transaksi> recentTransactions = new ArrayList<>();
    int count = 0;
    for (Transaksi t : transaksiList) {
        if (count < 5) {
            recentTransactions.add(t);
            count++;
        } else {
            break;
        }
    }
    
    // Get chart data (6 months)
    // Note: You need to implement this method in TransaksiDAO
    // For now, we'll create dummy data
    List<String[]> chartData = new ArrayList<>();
    for (int i = 5; i >= 0; i--) {
        java.util.Calendar cal = java.util.Calendar.getInstance();
        cal.add(java.util.Calendar.MONTH, -i);
        String bulan = new java.text.SimpleDateFormat("MMM yyyy").format(cal.getTime());
        chartData.add(new String[]{bulan, String.valueOf(Math.random() * 10000000)});
    }
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Sistem Penyewaan Kostum</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%@include file="includes/sidebar.jsp" %>

    <div class="main-content">
        <%@include file="includes/header.jsp" %>

        <div class="content-wrapper">
            <div class="page-header">
                <h1>Dashboard</h1>
                <p>Selamat datang, <strong><%= session.getAttribute(Constants.SESSION_USER_NAME) %></strong></p>
            </div>

            <!-- Card Statistik -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon" style="background: #8ecae6;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                            <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                            <line x1="12" y1="22.08" x2="12" y2="12"></line>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= totalKostum %></h3>
                        <p>Total Kostum & Properti</p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon" style="background: #219ebc;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                            <circle cx="9" cy="7" r="4"></circle>
                            <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= totalPenyewa %></h3>
                        <p>Total Penyewa</p>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon" style="background: #ffb703;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <rect x="2" y="7" width="20" height="14" rx="2" ry="2"></rect>
                            <path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"></path>
                        </svg>
                    </div>
                    <div class="stat-info">
                        <h3><%= transaksiAktif %></h3>
                        <p>Transaksi Aktif</p>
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
                        <h3><%= Helper.formatRupiah(pendapatanBulanIni) %></h3>
                        <p>Pendapatan Bulan Ini</p>
                    </div>
                </div>
            </div>

            <!-- Grafik -->
            <div class="card">
                <div class="card-header">
                    <h3>Grafik Pendapatan (6 Bulan Terakhir)</h3>
                </div>
                <div class="card-body">
                    <canvas id="chartPendapatan" style="max-height: 350px;"></canvas>
                </div>
            </div>

            <!-- Transaksi Terbaru -->
            <div class="card">
                <div class="card-header">
                    <h3>Transaksi Terbaru</h3>
                    <a href="transaksi.jsp" class="btn btn-sm">Lihat Semua</a>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Penyewa</th>
                                    <th>Tanggal Sewa</th>
                                    <th>Total Bayar</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                int no = 1;
                                for (Transaksi transaksi : recentTransactions) {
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
                                    <td><%= transaksi.getNama_penyewa() %></td>
                                    <td><%= Helper.formatTanggal(transaksi.getTanggal_sewa()) %></td>
                                    <td><%= Helper.formatRupiah(transaksi.getTotal_bayar()) %></td>
                                    <td><span class="badge badge-<%= statusClass %>"><%= transaksi.getStatus().substring(0, 1).toUpperCase() + transaksi.getStatus().substring(1) %></span></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Data untuk grafik
        const chartData = [
            <% for (int i = 0; i < chartData.size(); i++) { %>
            {bulan: '<%= chartData.get(i)[0] %>', pendapatan: <%= chartData.get(i)[1] %>}<%= i < chartData.size() - 1 ? "," : "" %>
            <% } %>
        ];
        
        const labels = chartData.map(item => item.bulan);
        const data = chartData.map(item => parseInt(item.pendapatan));

        // Buat grafik
        const ctx = document.getElementById('chartPendapatan').getContext('2d');
        new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Pendapatan',
                    data: data,
                    backgroundColor: 'rgba(142, 202, 230, 0.2)',
                    borderColor: '#8ecae6',
                    borderWidth: 3,
                    fill: true,
                    tension: 0.4,
                    pointRadius: 5,
                    pointBackgroundColor: '#8ecae6',
                    pointBorderColor: '#fff',
                    pointBorderWidth: 2,
                    pointHoverRadius: 7
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        backgroundColor: '#023047',
                        padding: 12,
                        titleFont: {
                            size: 14,
                            family: 'Poppins'
                        },
                        bodyFont: {
                            size: 13,
                            family: 'Poppins'
                        },
                        callbacks: {
                            label: function(context) {
                                return 'Rp ' + context.parsed.y.toLocaleString('id-ID');
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function(value) {
                                return 'Rp ' + value.toLocaleString('id-ID');
                            },
                            font: {
                                family: 'Poppins'
                            }
                        },
                        grid: {
                            color: 'rgba(0, 0, 0, 0.05)'
                        }
                    },
                    x: {
                        ticks: {
                            font: {
                                family: 'Poppins'
                            }
                        },
                        grid: {
                            display: false
                        }
                    }
                }
            }
        });
    </script>
</body>
</html>