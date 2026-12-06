<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>TP Modul 13 - Manajemen Barang</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 40px 20px;
                color: #222;
            }
            .card {
                max-width: 520px;
                margin: 60px auto;
                background: #ffffff;
                border: 1px solid #dce1e7;
                border-radius: 8px;
                padding: 32px;
                text-align: center;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            }
            h1 {
                margin-top: 0;
                font-size: 24px;
            }
            p {
                color: #555;
                margin-bottom: 24px;
            }
            .btn {
                display: inline-block;
                padding: 10px 20px;
                background-color: #2563eb;
                color: #ffffff;
                text-decoration: none;
                border-radius: 6px;
                font-weight: bold;
            }
            .btn:hover {
                background-color: #1d4ed8;
            }
        </style>
    </head>
    <body>
        <div class="card">
            <h1>Aplikasi Manajemen Barang</h1>
            <p>Tugas Pendahuluan Modul 13 - Java Servlet &amp; JDBC</p>
            <a href="product/view.jsp" class="btn">Lihat Daftar Barang</a>
        </div>
    </body>
</html>
