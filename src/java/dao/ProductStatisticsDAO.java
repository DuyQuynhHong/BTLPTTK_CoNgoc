package dao;

import static dao.DAO.con;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import model.ProductStatistics;

public class ProductStatisticsDAO extends DAO{
    
    public ProductStatisticsDAO() {
	super(); 
    }
            
    public ArrayList<ProductStatistics> getProductStatistics(String ngaybd, String ngaykt) {
	ArrayList<ProductStatistics> results = new ArrayList<>();
	String sql = "SELECT tblProduct.ID, tblProduct.Ten, tblProduct.Xuatxu, " +
                    "SUM(tblSalesInvoiceDetail.Soluong) as Soluongban, " +
                    "SUM(tblSoldProduct.Giaban * tblSalesInvoiceDetail.Soluong) as Tongtien " +
                    "FROM tblSalesInvoice " +
                    "INNER JOIN tblSalesInvoiceDetail ON tblSalesInvoice.ID = tblSalesInvoiceDetail.tblSalesInvoiceID " +
                    "INNER JOIN tblSoldProduct ON tblSalesInvoiceDetail.tblSoldProductID = tblSoldProduct.ID " +
                    "INNER JOIN tblProduct ON tblSoldProduct.tblProductID = tblProduct.ID " +
                    "WHERE tblSalesInvoice.Ngayban BETWEEN ? AND ? " +
                    "GROUP BY tblProduct.ID, tblProduct.Ten, tblProduct.Xuatxu";
	try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setDate(1, Date.valueOf(ngaybd));
            ps.setDate(2, Date.valueOf(ngaykt));
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                ProductStatistics matHang = new ProductStatistics();
                matHang.setID(rs.getInt("ID"));
                matHang.setTen(rs.getString("Ten"));
                matHang.setXuatxu(rs.getString("Xuatxu"));
                matHang.setSoluongban(rs.getInt("Soluongban"));
                matHang.setNgayban(""); // Không cần ngày bán cụ thể vì đã group by
                matHang.setTongtien(rs.getFloat("Tongtien"));
                results.add(matHang);
            }
	}catch(Exception e) {
		e.printStackTrace();
	}
	return results;
    }
}
