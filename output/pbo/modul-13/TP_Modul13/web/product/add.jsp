<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tambah Barang</title>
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
            <h2>Tambah Barang Baru</h2>
            <form method="post" action="../ProductServlet">
                <input type="hidden" name="action" value="add" />
                <div class="form-group">
                    <label for="nama">Nama Barang</label>
                    <input type="text" id="nama" name="nama" placeholder="Contoh: Monitor LG 24 Inch" required />
                </div>
                <div class="form-group">
                    <label for="harga">Harga (Rp)</label>
                    <input type="number" id="harga" name="harga" min="0" placeholder="Contoh: 1850000" required />
                </div>
                <div class="form-group">
                    <label for="stok">Stok</label>
                    <input type="number" id="stok" name="stok" min="0" placeholder="Contoh: 8" required />
                </div>
                <div class="actions">
                    <button type="submit" class="btn btn-submit">Simpan</button>
                    <a href="view.jsp" class="btn btn-cancel">Kembali</a>
                </div>
            </form>
        </div>
    </body>
</html>
