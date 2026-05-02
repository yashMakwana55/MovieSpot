<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("index.html");
        return;
    }

    String message = request.getParameter("message");
    String error = request.getParameter("errorMessage");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>MovieSpot - Manage Category</title>
    <link rel="stylesheet" href="css/dashboard.css">

    <style>
        .main-content {
            margin-left: 250px;
            padding: 40px;
        }

        .form-box {
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .form-box input {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
        }

        .form-box button {
            padding: 10px 15px;
            margin-right: 10px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

       .btn-group {
            display: flex;
            gap: 10px;
        }

        .btn {
            display: inline-block;
            text-decoration: none;
            padding: 10px 15px;
            border-radius: 6px;
            font-weight: 500;
            transition: 0.3s ease;
            text-align: center;
        }

        /* Add Button */
        .add-btn {
            background: #28a745;
            color: white;
        }

        .add-btn:hover {
            background: #218838;
        }

        /* Update Button */
        .update-btn {
            background: #007bff;
            color: white;
        }

        .update-btn:hover {
            background: #0056b3;
        }

        .msg { color: green; margin-bottom: 15px; }
        .error { color: red; margin-bottom: 15px; }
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

    <!-- Main -->
    <div class="main-content">
        <div class="form-box">

            <h2>Manage Category</h2>

            <!-- ✅ Message Handling -->
            <% if (message != null) { %>
                <div class="msg">Operation Successful ✅</div>
            <% } %>

            <% if (error != null) { %>
                <div class="error">Operation Failed ❌</div>
            <% } %>

            <form action="CategoryServlet" method="post">
                <input type="text" name="categoryName" required>

                <button type="submit" class="btn add-btn">
                    ➕ Add Category
                </button>
            </form>

            <br>

            <a href="GetCategoryServlet" class="btn update-btn">
                ✏️ Manage Category
            </a>
        </div>
    </div>

</div>

</body>
</html>