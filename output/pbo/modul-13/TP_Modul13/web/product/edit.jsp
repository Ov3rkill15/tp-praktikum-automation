<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String idParam = request.getParameter("id");
    int id = 0;
    String nama = "";
    int harga = 0;
    int stok = 0;
    boolean found = false;

    if (idParam != null && !idParam.trim().isEmpty()) {
        try {
            id = Integer.parseInt(idParam.trim());
            JDBC db = new JDBC();
            if (db.isConnected) {
                ResultSet rs = db.getData("SELECT * FROM barang WHERE id = " + id);
                if (rs != null && rs.next()) {
                    nama = rs.getString("nama");
                    harga = rs.getInt("harga");
                    stok = rs.getInt("stok");
                    found = true;
                }
                db.disconnect();
            }
        } catch (NumberFormatException e) {
            found = false;
        }
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Barang</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 32px 20px;
                color: #222;
            }
            .container {
                max-width: 500px;
                margin: 20px auto;
                background: #ffffff;
                border: 1px solid #dce1e7;
                border-radius: 8px;
                padding: 24px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            }
            h2 {
                margin-top: 0;
                margin-bottom: 20px;
            }
            .form-group {
                margin-bottom: 14px;
            }
            label {
                display: block;
                margin-bottom: 6px;
                font-weight: bold;
                font-size: 14px;
            }
            input[type="text"],
            input[type="number"] {
                width: 100%;
                padding: 9px 10px;
                border: 1px solid #cbd5e1;
                border-radius: 5px;
                box-sizing: border-box;
                font-size: 14px;
            }
            .actions {
                margin-top: 20px;
                display: flex;
                gap: 10px;
            }
            .btn {
                padding: 9px 16px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                text-decoration: none;
                font-size: 14px;
                font-weight: bold;
            }
            .btn-submit {
                background-color: #2563eb;
                color: #ffffff;
            }
            .btn-cancel {
                background-color: #e5e7eb;
                color: #374151;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Edit Data Barang</h2>
            <% if (found) { %>
            <form method="post" action="../ProductServlet">
                <input type="hidden" name="action" value="edit" />
                <input type="hidden" name="id" value="<%= id %>" />
                <div class="form-group">
                    <label for="nama">Nama Barang</label>
                    <input type="text" id="nama" name="nama" value="<%= nama %>" required />
                </div>
                <div class="form-group">
                    <label for="harga">Harga (Rp)</label>
                    <input type="number" id="harga" name="harga" min="0" value="<%= harga %>" required />
                </div>
                <div class="form-group">
                    <label for="stok">Stok</label>
                    <input type="number" id="stok" name="stok" min="0" value="<%= stok %>" required />
                </div>
                <div class="actions">
                    <button type="submit" class="btn btn-submit">Simpan Perubahan</button>
                    <a href="view.jsp" class="btn btn-cancel">Kembali</a>
                </div>
            </form>
            <% } else { %>
            <p>Data barang tidak ditemukan.</p>
            <a href="view.jsp" class="btn btn-cancel">Kembali ke Daftar Barang</a>
            <% } %>
        </div>
    </body>
</html>
