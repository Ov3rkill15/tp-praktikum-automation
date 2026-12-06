package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProductServlet", urlPatterns = {"/ProductServlet"})
public class ProductServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        JDBC db = new JDBC();
        if (db.isConnected) {
            if ("add".equals(action)) {
                String nama = request.getParameter("nama");
                String harga = request.getParameter("harga");
                String stok = request.getParameter("stok");

                if (nama != null && !nama.trim().isEmpty()) {
                    String safeNama = nama.trim().replace("'", "''");
                    int hargaInt = Integer.parseInt(harga.trim());
                    int stokInt = Integer.parseInt(stok.trim());
                    String query = "INSERT INTO barang (nama, harga, stok) VALUES ('"
                            + safeNama + "', " + hargaInt + ", " + stokInt + ")";
                    db.runQuery(query);
                }
            } else if ("edit".equals(action)) {
                String id = request.getParameter("id");
                String nama = request.getParameter("nama");
                String harga = request.getParameter("harga");
                String stok = request.getParameter("stok");

                if (id != null && nama != null && !nama.trim().isEmpty()) {
                    int idInt = Integer.parseInt(id.trim());
                    String safeNama = nama.trim().replace("'", "''");
                    int hargaInt = Integer.parseInt(harga.trim());
                    int stokInt = Integer.parseInt(stok.trim());
                    String query = "UPDATE barang SET nama = '" + safeNama
                            + "', harga = " + hargaInt
                            + ", stok = " + stokInt
                            + " WHERE id = " + idInt;
                    db.runQuery(query);
                }
            }
            db.disconnect();
        }

        response.sendRedirect(request.getContextPath() + "/product/view.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "ProductServlet Modul 13";
    }
}
