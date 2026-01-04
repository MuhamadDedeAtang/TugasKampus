<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - Kesalahan Server</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #ffb703 0%, #fb8500 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .error-container {
            background: white;
            border-radius: 20px;
            padding: 60px 40px;
            text-align: center;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
            max-width: 500px;
            width: 100%;
        }
        
        .error-code {
            font-size: 120px;
            font-weight: 700;
            color: #e63946;
            line-height: 1;
            margin-bottom: 20px;
        }
        
        .error-message {
            font-size: 24px;
            color: #023047;
            margin-bottom: 15px;
        }
        
        .error-description {
            color: #666;
            margin-bottom: 30px;
            line-height: 1.6;
        }
        
        .btn-home {
            display: inline-block;
            padding: 15px 30px;
            background: linear-gradient(135deg, #ffb703, #fb8500);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .btn-home:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 183, 3, 0.4);
        }
        
        .technical-info {
            margin-top: 20px;
            padding: 15px;
            background: #f9f9f9;
            border-radius: 10px;
            font-size: 12px;
            color: #666;
            text-align: left;
            display: none; /* Sembunyikan di production */
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-code">500</div>
        <h1 class="error-message">Kesalahan Server Internal</h1>
        <p class="error-description">
            Maaf, terjadi kesalahan pada server. Tim kami sedang memperbaikinya.
        </p>
        <a href="index.jsp" class="btn-home">Kembali ke Halaman Utama</a>
        
        <!-- Hanya tampilkan di development -->
        <% if (request.getParameter("debug") != null) { %>
        <div class="technical-info">
            <strong>Informasi Teknis:</strong><br>
            <%= exception != null ? exception.getMessage() : "Tidak ada informasi" %>
        </div>
        <% } %>
    </div>
</body>
</html>