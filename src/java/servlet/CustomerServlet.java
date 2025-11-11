/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import dao.CustomerDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Customer;

/**
 *
 * @author duyng
 */
@WebServlet(name = "CustomerServlet", urlPatterns = {"/CustomerServlet"})
public class CustomerServlet extends HttpServlet {

 
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        // Chuyển hướng đến trang LoginUI.jsp
        request.getRequestDispatcher("LoginUI.jsp").forward(request, response);
    }   

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    } 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        // Lấy dữ liệu từ request và tạo đối tượng Customer
        String ten = request.getParameter("Ten");
        String tendangnhap = request.getParameter("Tendangnhap");
        String matkhau = request.getParameter("Matkhau");
        String diachi = request.getParameter("Diachi");
        String email = request.getParameter("Email");
        String sodienthoai = request.getParameter("Sodienthoai");
        String ghichu = request.getParameter("Ghichu");

        Customer khachHang = new Customer(ten, tendangnhap, matkhau, diachi, email, sodienthoai, ghichu);
       
        // Xử lý đối tượng Customer (lưu vào cơ sở dữ liệu, v.v.))
        CustomerDAO x = new CustomerDAO();
        int res = x.saveCustomer(khachHang);

        // Chuyển hướng đến trang thành công hoặc thông báo
        // Chuyển hướng đến trang thành công hoặc thông báo
        if (res == 0) {
            request.setAttribute("successMessage", "Đăng ký thành công");
            request.getRequestDispatcher("RegisterUI.jsp").forward(request, response);
        } else if (res == 1) {
            request.setAttribute("errorMessage", "Tên đăng nhập đã tồn tại");
            request.getRequestDispatcher("RegisterUI.jsp").forward(request, response);
        } else if (res == 2) {
            request.setAttribute("errorMessage", "Số điện thoại đã tồn tại");
            request.getRequestDispatcher("RegisterUI.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>


}
