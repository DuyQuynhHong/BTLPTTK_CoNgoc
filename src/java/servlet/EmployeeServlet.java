package servlet;

import dao.EmployeeDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Employee;

@WebServlet(name = "EmployeeServlet", urlPatterns = {"/EmployeeServlet"})
public class EmployeeServlet extends HttpServlet {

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
        String username = request.getParameter("TenDangNhap");
        String password = request.getParameter("MatKhau");

        Employee nhanVien = new Employee();
        nhanVien.setTendangnhap(username);
        nhanVien.setMatkhau(password);

        EmployeeDAO nhanVienDAO = new EmployeeDAO();
        boolean isLoginSuccessful = nhanVienDAO.isLogin(nhanVien);

        if (isLoginSuccessful) {
            // Nếu đăng nhập thành công, chuyển hướng đến StatisticsUI.jsp
            request.getRequestDispatcher("ManagementUI.jsp").forward(request, response);
        } else {
            // Nếu đăng nhập không thành công, quay lại LoginUI.jsp
            request.getRequestDispatcher("LoginUI.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
    