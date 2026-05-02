<%-- 
    Document   : dashboard
    Created on : Apr 6, 2026, 11:50:46 AM
    Author     : makwa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("index.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>MovieSpot-AdminSide</title>
    <link rel="stylesheet" href="css/dashboard.css">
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

    <!-- Main Content -->
    <div class="main">

        <!-- Topbar -->
        <div class="topbar">
            <h1>Admin Dashboard</h1>
            <div class="admin">
                Welcome, Admin
            </div>
        </div>

        <!-- Cards -->
        <div class="cards">

            <div class="card">
                <h3>Total Movies</h3>
                <p>${counts.movies != null ? counts.movies : 0}</p>
            </div>

            <div class="card">
                <h3>Total Theaters</h3>
                <p>${counts.theaters != null ? counts.theaters : 0}</p>
            </div>

            <div class="card">
                <h3>Total Shows</h3>
                <p>${counts.shows != null ? counts.shows : 0}</p>
            </div>

            <div class="card">
                <h3>Total Bookings</h3>
                <p>${counts.bookings != null ? counts.bookings : 0}</p>
            </div>

        </div>

    </div>

</div>

</body>
</html>
