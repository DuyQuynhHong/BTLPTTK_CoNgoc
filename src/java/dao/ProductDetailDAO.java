/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import static dao.DAO.con;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import model.ProductDetailStatistics;

/**
 *
 * @author duyng
 */
public class ProductDetailDAO extends DAO{
    
    public ProductDetailDAO() {
	super();
    }
	
    public ArrayList<ProductDetailStatistics> getProductDetail(int id, String ngaybd, String ngaykt) {
        ArrayList<ProductDetailStatistics> results = new ArrayList<>();
        String sql = "SELECT tblCustomer.Ten, tblSalesInvoice.ID as HoadonID, tblSalesInvoice.Ngayban, tblSalesInvoiceDetail.Soluong, (tblSoldProduct.Giaban*tblSalesInvoiceDetail.Soluong) AS Tongtien\n" +
                    "FROM tblCustomer\n" +
                    "INNER JOIN tblSalesInvoice on tblCustomer.ID = tblSalesInvoice.tblCustomerID\n" +
                    "INNER JOIN tblSalesInvoiceDetail on tblSalesInvoice.ID = tblSalesInvoiceDetail.tblSalesInvoiceID\n" +
                    "INNER JOIN tblSoldProduct ON tblSalesInvoiceDetail.tblSoldProductID = tblSoldProduct.ID\n" +
                    "WHERE tblSalesInvoiceDetail.tblSoldProductID = ? AND tblSalesInvoice.Ngayban BETWEEN ? AND ?;";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.setDate(2, Date.valueOf(ngaybd));
            ps.setDate(3, Date.valueOf(ngaykt));
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                ProductDetailStatistics CTmatHang = new ProductDetailStatistics();
                CTmatHang.setTenKH(rs.getString("Ten"));
                CTmatHang.setHoadonID(rs.getInt("HoadonID")); 
                CTmatHang.setNgayban(rs.getString("Ngayban"));
                CTmatHang.setSoluongban(rs.getInt("Soluong"));
                CTmatHang.setTongtien(rs.getFloat("Tongtien"));
                results.add(CTmatHang);
            }
	}catch(Exception e) {
		e.printStackTrace();
	}
	return results;
    }   
}
