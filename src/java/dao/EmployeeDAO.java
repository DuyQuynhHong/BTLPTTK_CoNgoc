    /*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import static dao.DAO.con;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.Employee;

/**
 *
 * @author duyng
 */
public class EmployeeDAO extends DAO{
    
    public EmployeeDAO() {
	super();
    }
	
    public boolean isLogin(Employee nv) {
	boolean result = false;
	String sql = "SELECT * from tblEmployee "
                + "WHERE Tendangnhap = ? AND Matkhau = ?;";
	try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, nv.getTendangnhap());
            ps.setString(2, nv.getMatkhau());
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {				
                result = true;
            }
	}catch(Exception e) {
		e.printStackTrace();
	}
	return result;
    }
}
