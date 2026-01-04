<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Constants" %>
<%
    // Get current URL for active menu highlighting
    String currentUrl = request.getServletPath();
    String activeMenu = "";
    
    if (currentUrl != null) {
        String[] parts = currentUrl.split("/");
        if (parts.length > 0) {
            String pageName = parts[parts.length - 1];
            // Determine active menu based on page name
            if (pageName.contains("dashboard")) {
                activeMenu = "dashboard";
            } else if (pageName.contains("kostum")) {
                activeMenu = "kostum";
            } else if (pageName.contains("penyewa")) {
                activeMenu = "penyewa";
            } else if (pageName.contains("transaksi")) {
                activeMenu = "transaksi";
            } else if (pageName.contains("pengembalian")) {
                activeMenu = "pengembalian";
            } else if (pageName.contains("laporan")) {
                activeMenu = "laporan";
            } else if (pageName.contains("user")) {
                activeMenu = "user";
            }
        }
    }
    
    // Get user info from session
    String username = (String) session.getAttribute(Constants.SESSION_USERNAME);
    String namaUser = (String) session.getAttribute(Constants.SESSION_USER_NAME);
    String level = (String) session.getAttribute(Constants.SESSION_LEVEL);
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistem Penyewaan Kostum</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Custom CSS -->
    <link href="assets/css/style.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(180deg, #2c3e50 0%, #1a2530 100%);
            color: white;
        }
        .sidebar .nav-link {
            color: #bdc3c7;
            padding: 12px 20px;
            margin: 2px 0;
            border-radius: 8px;
            transition: all 0.3s;
        }
        .sidebar .nav-link:hover {
            background: rgba(255, 255, 255, 0.1);
            color: white;
        }
        .sidebar .nav-link.active {
            background: #3498db;
            color: white;
        }
        .sidebar .nav-link i {
            width: 24px;
            text-align: center;
            margin-right: 10px;
        }
        .navbar {
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .content-wrapper {
            background-color: #f8f9fa;
            min-height: 100vh;
        }
        .user-info {
            color: #2c3e50;
            font-weight: 500;
        }
        .badge-role {
            background: #3498db;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container-fluid p-0">
        <div class="row g-0">
            <!-- Sidebar -->
            <div class="col-lg-2 col-md-3 sidebar">
                <div class="p-3">
                    <h4 class="text-center mb-4">
                        <i class="fas fa-tshirt"></i> Sewa Kostum
                    </h4>
                    <hr class="bg-light">
                    
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("dashboard") ? "active" : "" %>" 
                               href="dashboard.jsp">
                                <i class="fas fa-home"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("kostum") ? "active" : "" %>" 
                               href="kostum.jsp">
                                <i class="fas fa-tshirt"></i> Data Kostum
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("penyewa") ? "active" : "" %>" 
                               href="penyewa.jsp">
                                <i class="fas fa-users"></i> Data Penyewa
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("transaksi") ? "active" : "" %>" 
                               href="transaksi.jsp">
                                <i class="fas fa-shopping-cart"></i> Transaksi
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("pengembalian") ? "active" : "" %>" 
                               href="pengembalian.jsp">
                                <i class="fas fa-undo"></i> Pengembalian
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("laporan") ? "active" : "" %>" 
                               href="laporan.jsp">
                                <i class="fas fa-chart-bar"></i> Laporan
                            </a>
                        </li>
                        
                        <% if ("admin".equals(level) || "owner".equals(level)) { %>
                        <li class="nav-item">
                            <a class="nav-link <%= activeMenu.equals("user") ? "active" : "" %>" 
                               href="user.jsp">
                                <i class="fas fa-user-cog"></i> Manajemen User
                            </a>
                        </li>
                        <% } %>
                    </ul>
                    
                    <div class="mt-5 pt-5">
                        <div class="text-center">
                            <small>v1.0.0</small><br>
                            <small>Sistem Penyewaan Kostum</small>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Main Content -->
            <div class="col-lg-10 col-md-9 content-wrapper">
                <!-- Top Navbar -->
                <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom">
                    <div class="container-fluid">
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
                                data-bs-target="#navbarSupportedContent">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        
                        <div class="collapse navbar-collapse" id="navbarSupportedContent">
                            <ul class="navbar-nav ms-auto">
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" 
                                       role="button" data-bs-toggle="dropdown">
                                        <i class="fas fa-user-circle me-2"></i>
                                        <span class="user-info">
                                            <%= (namaUser != null) ? namaUser : username %>
                                            <span class="badge-role ms-2"><%= level %></span>
                                        </span>
                                    </a>
                                    <ul class="dropdown-menu dropdown-menu-end">
                                        <li><a class="dropdown-item" href="#">
                                            <i class="fas fa-user me-2"></i> Profil
                                        </a></li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li><a class="dropdown-item text-danger" href="LogoutServlet">
                                            <i class="fas fa-sign-out-alt me-2"></i> Logout
                                        </a></li>
                                    </ul>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>
                
                <!-- Page Content -->
                <div class="container-fluid p-4">