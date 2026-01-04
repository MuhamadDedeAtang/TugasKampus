<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Helper" %>
<%
    // Cek session, jika sudah login redirect ke dashboard
    if (session.getAttribute("login") != null && (Boolean) session.getAttribute("login")) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    
    // Ambil error message jika ada
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sistem Penyewaan Kostum</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #8ecae6 0%, #219ebc 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login-container {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
            overflow: hidden;
            max-width: 900px;
            width: 100%;
            display: flex;
        }

        .login-left {
            flex: 1;
            background: linear-gradient(135deg, #8ecae6 0%, #219ebc 100%);
            padding: 60px 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-left h1 {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .login-left p {
            font-size: 16px;
            opacity: 0.95;
            line-height: 1.6;
        }

        .login-right {
            flex: 1;
            padding: 60px 40px;
            background: #f9f9f9;
        }

        .login-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .login-header h2 {
            color: #023047;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .login-header p {
            color: #666;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            color: #023047;
            font-weight: 500;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 18px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 15px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
            background: white;
        }

        .form-group input:focus {
            outline: none;
            border-color: #8ecae6;
            box-shadow: 0 0 0 4px rgba(142, 202, 230, 0.1);
        }

        .btn-login {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #8ecae6 0%, #219ebc 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-family: 'Poppins', sans-serif;
            margin-top: 10px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(142, 202, 230, 0.4);
        }

        .alert {
            padding: 12px 18px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            text-align: center;
        }

        .alert-danger {
            background: #ffe0e0;
            color: #c92a2a;
            border: 1px solid #ffc9c9;
        }

        .info-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-top: 30px;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }

        .info-box h3 {
            font-size: 16px;
            margin-bottom: 15px;
            color: white;
        }

        .info-box ul {
            list-style: none;
            font-size: 14px;
            opacity: 0.95;
        }

        .info-box li {
            padding: 8px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        }

        .info-box li:last-child {
            border-bottom: none;
        }

        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
            }

            .login-left {
                padding: 40px 30px;
            }

            .login-right {
                padding: 40px 30px;
            }

            .login-left h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-left">
            <h1>🎭 Sistem Penyewaan<br>Kostum & Properti Event</h1>
            <p>Kelola bisnis penyewaan kostum dan properti event Anda dengan mudah dan profesional. Sistem yang lengkap untuk memantau stok, transaksi, dan laporan keuangan.</p>
            
            <div class="info-box">
                <h3>Login Akun Demo:</h3>
                <ul>
                    <li><strong>Admin:</strong> admin / admin</li>
                    <li><strong>Pegawai:</strong> pegawai / pegawai</li>
                    <li><strong>Owner:</strong> owner / owner</li>
                </ul>
            </div>
        </div>

        <div class="login-right">
            <div class="login-header">
                <h2>Selamat Datang!</h2>
                <p>Silakan login untuk melanjutkan</p>
            </div>

            <% if (error != null) { %>
                <div class="alert alert-danger">
                    <strong>Login Gagal!</strong> Username atau password salah.
                </div>
            <% } %>

            <form action="LoginServlet" method="POST">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="Masukkan username" required autofocus>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Masukkan password" required>
                </div>

                <button type="submit" name="login" class="btn-login">
                    Masuk Sekarang
                </button>
            </form>
        </div>
    </div>
</body>
</html>