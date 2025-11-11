<%-- 
    Document   : ManagementUI
    Created on : Oct 28, 2025, 3:29:52 PM
    Author     : duyng
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Giao Diện Quản Lý - Thống Kê</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #e9ecef; /* Màu nền nhẹ nhàng hơn */
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }
            .main-container {
                text-align: center;
                background-color: white;
                padding: 40px 60px; /* Tăng padding để khung rộng hơn */
                border-radius: 10px; /* Bo góc mềm mại hơn */
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }
            h1 {
                color: #343a40; /* Màu tiêu đề */
                margin-bottom: 30px; /* Khoảng cách dưới tiêu đề */
                font-size: 2em;
            }
            .button-container {
                display: flex;
                flex-direction: column; /* Đặt các button theo chiều dọc */
                gap: 15px; /* Khoảng cách giữa các button */
            }
            .button-container form {
                margin: 0; /* Loại bỏ margin mặc định của form */
            }
            button {
                background-color: #007bff; /* Màu xanh dương hiện đại */
                color: white;
                padding: 12px 25px; 
                border: none;
                border-radius: 5px;
                cursor: pointer;
                width: 250px; /* Đặt chiều rộng đồng nhất và lớn hơn */
                font-size: 1.1em;
                transition: background-color 0.3s ease; /* Hiệu ứng chuyển màu mượt mà */
            }
            button.stat-button {
                background-color: #28a745; /* Màu xanh lá cho nút Thống kê nổi bật */
            }
            button:hover {
                background-color: #0056b3;
                transform: translateY(-1px); /* Hiệu ứng nhấc nhẹ khi hover */
            }
            button.stat-button:hover {
                background-color: #1e7e34;
            }
        </style>
    </head>
    <body>
        <div class="main-container">
            <h1>Thống Kê & Quản Lý Hệ Thống</h1> 
            
            <div class="button-container">
                
                <form action="StatisticsUI.jsp" method="get">
                    <button type="submit" class="stat-button">Xem Thống Kê</button>
                </form>                   
                    
            </div>
        </div>
    </body>
</html>