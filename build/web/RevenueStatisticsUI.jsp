<%-- 
    Document   : RevenueStatisticsUI
    Created on : Oct 28, 2025, 3:48:31 PM
    Author     : duyng
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Thống Kê Doanh Thu</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f8f9fa; /* Màu nền rất nhạt */
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }
            .main-container {
                text-align: center;
                background-color: white; 
                padding: 40px 60px; 
                border-radius: 12px; /* Bo góc mềm mại */
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15); /* Shadow nổi bật hơn */
            }
            h1 {
                color: #007bff; /* Màu xanh dương nổi bật cho tiêu đề */
                margin-bottom: 35px; /* Khoảng cách dưới tiêu đề */
                font-size: 2.2em;
                border-bottom: 3px solid #007bff; /* Đường gạch chân dưới tiêu đề */
                padding-bottom: 10px;
            }
            .button-group {
                display: flex;
                flex-direction: column; 
                gap: 15px; /* Khoảng cách giữa các nút */
                /* Đã thêm thuộc tính này để căn giữa các form (chứa nút) */
                align-items: center; 
            }
            .button-group form {
                margin: 0; /* Đảm bảo không có margin lệch từ form */
            }
            button {
                background-color: #28a745; /* Màu xanh lá cây cho nút thống kê */
                color: white;
                padding: 15px 30px; 
                border: none;
                border-radius: 8px;
                cursor: pointer;
                width: 280px; /* Chiều rộng lớn hơn */
                font-size: 1.1em;
                font-weight: bold;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }
            button:hover {
                background-color: #1e7e34;
                transform: translateY(-2px); /* Hiệu ứng nhấc nhẹ */
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            }
        </style>
    </head>
    <body>
        <div class="main-container">
            <h1> Thống kê Doanh thu </h1> 
            
            <div class="button-group">
                
                <form action="TimeSelectionUI.jsp" method="get">
                    <button type="submit">Mặt Hàng</button>
                </form>
                
                <form >
                    <button type="submit">Khách hàng</button>
                </form>
                
            </div>
        </div>
    </body>
</html>