<%-- 
    Document   : ManageShowTime
    Created on : Apr 15, 2026, 3:38:42 PM
    Author     : makwa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>MovieSpot-AdminSide</title>
        <link rel="stylesheet" href="css/dashboard.css">
        <style>
            .main-content {
                margin-left: 250px;
                padding: 30px;

                display: flex;
                justify-content: center;
                align-items: flex-start;
            }
            
            .content-box {
                display: flex;
                flex-direction: column;
                align-items: center;
            }

            .content-box h2 {
                margin-bottom: 20px;
            }

            .form-box {
                background: white;
                padding: 25px;
                width: 400px;
                border-radius: 10px;
                box-shadow: 0 0 10px #ccc;
            }

            .form-box input,
            .form-box select {
                width: 100%;
                padding: 8px;
                margin-bottom: 15px;
            }

            .btn {
                padding: 8px 12px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                text-decoration: none;
                color: white;
            }

            .add-btn {
                background: green;
            }

            .manage-btn {
                background: blue;
                margin-left: 10px;
            }
        </style>    
    </head>
    <body>
        
        <div class="container">
            
            <!-- Sidebar -->
            <div class="sidebar">
                <h2 class="logo">🎬 Movie<span>Spot</span></h2>
                <ul>
                    <li><a href="DashboardServlet">Dashboard</a></li>
                    <li><a href="MovieServlet">Manage Movies</a></li>
                    <li><a href="ViewCity">Theaters</a></li>
                    <li><a href="GetCityForScreenServlet">Screens</a></li>
                    <li><a href="GetMovieForShowTimeServlet">Show Timings</a></li>
                    <li><a href="ManageCategory.jsp">Category</a></li>
                    <li><a href="GetShowCategoryPriceInfoServlet">Show Price</a></li>
                    <li><a href="ManageBookingsServlet">Bookings</a></li>
                    <li><a href="LogoutServlet">Logout</a></li>
                </ul>
            </div>
            
            <!--Main Content-->
            <div class="main-content">
                
                <div class="content-box">

                    <h2>Add Show Time</h2>

                    <div class="form-box">
                        
                        <c:if test="${not empty message}">
                            <div style="color: green; margin-bottom: 15px;">
                                ShowTime Added Successfully ✅
                            </div>
                        </c:if>

                        <c:if test="${not empty error}">
                            <div style="color: red; margin-bottom: 15px;">
                                Operation Failed ❌
                            </div>
                        </c:if>

                        <form action="AddShowTimeServlet" method="post">

                            <!-- Movie Dropdown -->
                            <label>Movie</label>
                            <select name="movie_id" required>
                                <option value="">Select Movie</option>
                                <c:forEach var="m" items="${movies}">
                                    <option value="${m.id}">${m.movieName}</option>
                                </c:forEach>
                            </select>

                            <!-- Screen Dropdown -->
                            <label>Screen</label>
                            <select name="screen_id" required>
                                <option value="">Select Screen</option>
                                <c:forEach var="sc" items="${screens}">
                                    <option value="${sc.screenId}">
                                        ${sc.theaterName} - Screen ${sc.screenNumber}
                                    </option>
                                </c:forEach>
                            </select>

                            <!-- Date -->
                            <label>Date</label>
                            <input type="date" name="show_date" required>

                            <!-- Start Time -->
                            <label>Start Time</label>
                            <input type="time" name="start_time" required>

                            <!-- End Time -->
                            <label>End Time</label>
                            <input type="time" name="end_time" required>

                            <!-- Status -->
                            <label>Status</label>
                            <select name="status">
                                <option value="1">Active</option>
                                <option value="0">Inactive</option>
                            </select>

                            <br><br>

                            <!-- Buttons -->
                            <button type="submit" name="action" value="add" class="btn add-btn">
                                ➕ Add ShowTime
                            </button>

                            <a href="GetShowTimeServlet" class="btn manage-btn">
                                📋 Manage ShowTime
                            </a>

                        </form>

                    </div>

                </div>
            </div>
        </div>
    </body>
</html>
