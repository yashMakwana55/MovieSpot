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
    <title>MovieSpot-AdminSide</title>
    <link rel="stylesheet" href="css/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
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
                <li><a href="ManageBookingsServlet" style="background: rgba(255,255,255,0.2);">Bookings</a></li>
                <li><a href="LogoutServlet">Logout</a></li>
            </ul>
        </div>

        <!-- Main -->
        <div class="main">

            <div class="topbar">
                <h1>Admin Dashboard</h1>
                <div>Welcome, Admin</div>
            </div>

            <div class="table-container">

                <div class="table-header">
                    <h2>Manage Bookings</h2>
                </div>

                <table class="movie-table">
                    <thead>
                    <tr>
                        <th>Booking ID</th>
                        <th>Customer</th>
                        <th>Email</th>
                        <th>Movie</th>
                        <th>Theater (Screen)</th>
                        <th>Showtime</th>
                        <th>Seats</th>
                        <th>Amount</th>
                        <th>Booking Date</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td>#${b.bookingId}</td>
                            <td>${b.customerName}</td>
                            <td>${b.customerEmail}</td>
                            <td>${b.movieName}</td>
                            <td>${b.theaterName} (Screen ${b.screenNumber})</td>
                            <td>${b.showDate} at ${b.startTime}</td>
                            <td>${b.seats}</td>
                            <td>₹${b.totalAmount}</td>
                            <td>${b.bookingDate}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty bookings}">
                        <tr>
                            <td colspan="9" style="text-align: center; padding: 20px;">No bookings found.</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
