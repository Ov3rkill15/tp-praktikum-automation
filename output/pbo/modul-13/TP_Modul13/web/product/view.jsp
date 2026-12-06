<%@page import="classes.JDBC, java.sql.ResultSet, java.text.NumberFormat, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Barang</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 32px 20px;
                color: #222;
            }
            .container {
                max-width: 820px;
                margin: 0 auto;
                background: #ffffff;
                border: 1px solid #dce1e7;
                border-radius: 8px;
                padding: 24px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            }
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
            }
            h2 {
                margin: 0;
            }
            .btn {
                display: inline-block;
                padding: 8px 14px;
                text-decoration: none;
                border-radius: 5px;
                font-size: 14px;
                font-weight: bold;
            }
            .btn-add {
                background-color: #2563eb;
                color: #ffffff;
            }
            .btn-edit {
                background-color: #f59e0b;
                color: #ffffff;
                padding: 6px 12px;
                font-size: 13px;
            }
            .btn-back {
                background-color: #e5e7eb;
                color: #374151;
                margin-right: 8px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            th, td {
                border: 1px solid #e5e7eb;
                padding: 10px 12px;
                text-align: left;
            }
            th {
                background-color: #1f2937;
                color: #ffffff;
            }
            tr:nth-child(even) {
                background-color: #f9fafb;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h2>Daftar Barang</h2>
                <div>
                    <a href="../index.jsp" class="btn btn-back">Beranda</a>
                    <a href="add.jsp" class="btn btn-add">Add Barang</a>
                </div>
            </div>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nama Barang</th>
                        <th>Harga</th>
                        <th>Stok</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        JDBC db = new JDBC();
                        NumberFormat nf = NumberFormat.getInstance(new Locale("id", "ID"));
                        if (db.isConnected) {
                            ResultSet rs = db.getData("SELECT * FROM barang ORDER BY id ASC");
                            boolean hasData = false;
                            while (rs != null && rs.next()) {
                                hasData = true;
                                int id = rs.getInt("id");
                                String nama = rs.getString("nama");
                                int harga = rs.getInt("harga");
                                int stok = rs.getInt("stok");
                    %>
                    <tr>
                        <td><%= id %></td>
                        <td><%= nama %></td>
                        <td>Rp <%= nf.format(harga) %></td>
                        <td><%= stok %></td>
                        <td>
                            <a href="edit.jsp?id=<%= id %>" class="btn btn-edit">Edit Barang</a>
                        </td>
                    </tr>
                    <%
                            }
                            if (!hasData) {
                    %>
                    <tr>
                        <td colspan="5" style="text-align: center; color: #6b7280;">Belum ada data barang.</td>
                    </tr>
                    <%
                            }
                            db.disconnect();
                        } else {
                    %>
                    <tr>
                        <td colspan="5" style="color: #dc2626;">Gagal terhubung ke database: <%= db.message %></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </body>
</html>
