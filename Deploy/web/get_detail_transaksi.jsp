<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sewakostum.config.Helper" %>
<%@page import="com.sewakostum.dao.TransaksiDAO" %>
<%@page import="com.sewakostum.dao.DetailTransaksiDAO" %>
<%@page import="com.sewakostum.model.Transaksi" %>
<%@page import="com.sewakostum.model.DetailTransaksi" %>
<%@page import="java.util.List" %>
<%
    String idParam = request.getParameter("id");
    if (idParam != null && !idParam.isEmpty()) {
        try {
            int idTransaksi = Integer.parseInt(idParam);
            
            TransaksiDAO transaksiDAO = new TransaksiDAO();
            DetailTransaksiDAO detailDAO = new DetailTransaksiDAO();
            
            Transaksi transaksi = transaksiDAO.getTransaksiById(idTransaksi);
            List<DetailTransaksi> detailList = detailDAO.getDetailByTransaksi(idTransaksi);
            
            if (transaksi != null) {
%>
<div style="padding: 10px;">
    <table style="width: 100%; margin-bottom: 20px; border-collapse: collapse;">
        <tr><td style="padding: 8px; border-bottom: 1px solid #eee;"><strong>ID Transaksi</strong></td><td style="padding: 8px; border-bottom: 1px solid #eee;">#TR<%= String.format("%04d", transaksi.getId_transaksi()) %></td></tr>
        <tr><td style="padding: 8px; border-bottom: 1px solid #eee;"><strong>Penyewa</strong></td><td style="padding: 8px; border-bottom: 1px solid #eee;"><%= transaksi.getNama_penyewa() %></td></tr>
        <tr><td style="padding: 8px; border-bottom: 1px solid #eee;"><strong>Tanggal Sewa</strong></td><td style="padding: 8px; border-bottom: 1px solid #eee;"><%= Helper.formatTanggal(transaksi.getTanggal_sewa()) %></td></tr>
        <tr><td style="padding: 8px; border-bottom: 1px solid #eee;"><strong>Tanggal Kembali</strong></td><td style="padding: 8px; border-bottom: 1px solid #eee;"><%= Helper.formatTanggal(transaksi.getTanggal_kembali()) %></td></tr>
        <tr><td style="padding: 8px; border-bottom: 1px solid #eee;"><strong>Status</strong></td><td style="padding: 8px; border-bottom: 1px solid #eee;">
            <%
                String statusClass = "";
                if ("booking".equals(transaksi.getStatus())) {
                    statusClass = "warning";
                } else if ("disewa".equals(transaksi.getStatus())) {
                    statusClass = "info";
                } else {
                    statusClass = "success";
                }
            %>
            <span class="badge badge-<%= statusClass %>"><%= transaksi.getStatus().substring(0, 1).toUpperCase() + transaksi.getStatus().substring(1) %></span>
        </td></tr>
        <tr><td style="padding: 8px; border-bottom: 1px solid #eee;"><strong>Petugas</strong></td><td style="padding: 8px; border-bottom: 1px solid #eee;"><%= transaksi.getNama_user() %></td></tr>
    </table>
    
    <h4 style="margin: 20px 0 10px; color: #023047;">Item yang Disewa:</h4>
    <table style="width: 100%; border-collapse: collapse;">
        <thead>
            <tr style="background: #f9f9f9;">
                <th style="padding: 10px; text-align: left; border: 1px solid #ddd;">Nama</th>
                <th style="padding: 10px; text-align: right; border: 1px solid #ddd;">Jumlah</th>
                <th style="padding: 10px; text-align: right; border: 1px solid #ddd;">Subtotal</th>
            </tr>
        </thead>
        <tbody>
            <% 
            double total = 0;
            for (DetailTransaksi detail : detailList) {
                total += detail.getSubtotal();
            %>
            <tr>
                <td style="padding: 10px; border: 1px solid #ddd;">
                    <!-- Nama kostum would need additional query -->
                    Item #<%= detail.getId_kostum() %>
                </td>
                <td style="padding: 10px; text-align: right; border: 1px solid #ddd;"><%= detail.getJumlah() %> pcs</td>
                <td style="padding: 10px; text-align: right; border: 1px solid #ddd;"><%= Helper.formatRupiah(detail.getSubtotal()) %></td>
            </tr>
            <% } %>
        </tbody>
        <tfoot>
            <tr style="background: #f9f9f9; font-weight: bold;">
                <td colspan="2" style="padding: 12px; text-align: right; border: 1px solid #ddd;">TOTAL:</td>
                <td style="padding: 12px; text-align: right; border: 1px solid #ddd; color: #06a77d;"><%= Helper.formatRupiah(total) %></td>
            </tr>
        </tfoot>
    </table>
</div>
<%
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.print("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        }
    } else {
        out.print("<div class='alert alert-danger'>ID Transaksi tidak ditemukan</div>");
    }
%>