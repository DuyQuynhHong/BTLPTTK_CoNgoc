package servlet;

import dao.ProductStatisticsDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import model.ProductStatistics;


@WebServlet(name = "StatisticsServlet", urlPatterns = {"/StatisticsServlet"})
public class StatisticsServlet extends HttpServlet {

        protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        request.getRequestDispatcher("ProductRevenueStatisticsUI.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }   

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        // Thêm logic thống kê
        String startDateStr = request.getParameter("start-date");
        String endDateStr = request.getParameter("end-date");

        // Debug: In ra console
        System.out.println("Start Date: " + startDateStr);
        System.out.println("End Date: " + endDateStr);

        // Gọi phương thức getProductStatistics() để lấy dữ liệu
        ProductStatisticsDAO tkMatHangDAO = new ProductStatisticsDAO();
        ArrayList<ProductStatistics> matHangList = tkMatHangDAO.getProductStatistics(startDateStr, endDateStr);
        
        // Debug: In số lượng kết quả
        System.out.println("Số lượng mặt hàng tìm thấy: " + (matHangList != null ? matHangList.size() : 0));
        
        double totalRevenue = 0;
        int totalQuantity = 0;
        for (ProductStatistics matHang : matHangList) {
            totalRevenue += matHang.getTongtien();
            totalQuantity += matHang.getSoluongban();
        }      
        // Gửi dữ liệu đến ProductRevenueStatisticsUI.jsp
        request.setAttribute("matHangList", matHangList);
        request.setAttribute("totalRevenue", totalRevenue); // Gửi tổng doanh thu lên web
        request.setAttribute("totalQuantity", totalQuantity);
        request.setAttribute("startDateStr", startDateStr); // Thêm startDateStr
        request.setAttribute("endDateStr", endDateStr); // Thêm endDateStr
        request.getRequestDispatcher("ProductRevenueStatisticsUI.jsp").forward(request, response);      
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
