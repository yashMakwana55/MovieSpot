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
    <link rel="stylesheet" href="css/screen.css">
    <script>
        function loadTheaters(cityId) {
            fetch('GetTheaterByCityServlet?city_id=' + cityId)
                .then(res => res.json())
                .then(data => {

                    console.log(data);

                    let theaterDropdown = document.getElementById("theater");

                    // Clear dropdown properly
                    theaterDropdown.innerHTML = "";

                    // Add default option
                    let defaultOption = document.createElement("option");
                    defaultOption.value = "";
                    defaultOption.textContent = "Select Theater";
                    theaterDropdown.appendChild(defaultOption);

                    // Add theaters safely
                    data.forEach(t => {
                        let option = document.createElement("option");
                        option.value = t.theaterId;
                        option.textContent = t.theaterName;

                        theaterDropdown.appendChild(option);
                    });

                })
                .catch(err => console.error("Error:", err));
        }
        </script>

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
    <div class="screen-container">
        <div class="card">

            <div class="card-header">
                <h2>Add Screen</h2>
                <a href="ViewScreenServlet" class="manage-btn">Manage</a>
            </div>
            
            <c:if test="${not empty error}">
                <p style="color:red;">${error}</p>
            </c:if>

            <c:if test="${not empty success}">
                <p style="color:green;">${success}</p>
            </c:if>
            
            <form action="ScreenServlet" method="post">
                <input type="number" name="screen_number" placeholder="Screen Number" required>

                <select name="city_id" id="city" onchange="loadTheaters(this.value)" required>
                    <option value="">Select City</option>
                    <c:forEach var="t" items="${cities}">
                        <option value="${t.cityId}">${t.cityName}</option>
                    </c:forEach>
                </select>

                <select name="theater_id" id="theater" required>
                    <option value="">Select Theater</option>
                </select>

                <select name="status">
                    <option value="Active">Active</option>
                    <option value="Inactive">Inactive</option>
                </select>

                <button type="submit" name="action" value="insert">Add Screen</button>
            </form>

        </div>
    </div>
</div>
</body>
</html>