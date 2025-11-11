
package servlet;

import dao.ProductDetailDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import model.ProductDetailStatistics;


@WebServlet(name = "DetailStatisticsServlet", urlPatterns = {"/DetailStatisticsServlet"})
public class DetailStatisticsServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet TKChiTietController</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet TKChiTietController at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        String idStr = request.getParameter("id");
        String startDateStr = request.getParameter("startDate"); // Nhận startDate
        String endDateStr = request.getParameter("endDate"); // Nhận endDate
        String tenMatHang = request.getParameter("ten"); // Nhận tên mặt hàng

        int id = Integer.parseInt(idStr);

        // Gọi phương thức để lấy thông tin chi tiết mặt hàng theo ID
        ProductDetailDAO chiTietMatHangDAO = new ProductDetailDAO();
        ArrayList<ProductDetailStatistics> chiTietList = chiTietMatHangDAO.getProductDetail(id, startDateStr, endDateStr);

        // Gửi dữ liệu đến ProductDetailStatisticsUI.jsp
        request.setAttribute("chiTietList", chiTietList);
        request.setAttribute("startDateStr", startDateStr); // Gửi startDateStr
        request.setAttribute("endDateStr", endDateStr); // Gửi endDateStr
        request.setAttribute("tenMatHang", tenMatHang); // Gửi tên mặt hàng
        request.getRequestDispatcher("ProductDetailStatisticsUI.jsp").forward(request, response);
    } 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
