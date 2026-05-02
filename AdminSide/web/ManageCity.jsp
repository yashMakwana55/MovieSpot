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

    <style>
        .main-content {
            padding: 20px;
        }

        /* Top Buttons */
        .top-actions {
            margin-bottom: 20px;
        }

        .btn {
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            color: white;
            margin-right: 10px;
        }

        .add { background: #28a745; }
        .theater { background: #007bff; }

        /* Table */
        .city-table {
            width: 100%;
            border-collapse: collapse;
            background: #1e1e2f;
            color: white;
        }

        .city-table th, .city-table td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #444;
        }

        .city-table th {
            background: #111827;
        }

        .action-btn {
            padding: 6px 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .edit-btn { background: #ffc107; color: black; }
        .delete-btn { background: #dc3545; color: white; }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.7);
        }

        .modal-content {
            background: #1e1e2f;
            color: white;
            padding: 20px;
            width: 350px;
            margin: 100px auto;
            border-radius: 10px;
        }

        .modal input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: none;
        }

        .close {
            float: right;
            cursor: pointer;
            font-size: 20px;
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

    <div class="main">
        <div class="topbar">
            <h1>Manage Cities</h1>
        </div>

        <div class="main-content">

            <!-- Top Buttons -->
            <div class="top-actions">
                <button class="btn add" onclick="openModal()">
                    <i class="fa fa-plus"></i> Add City
                </button>

                <button class="btn theater" onclick="goToTheater()">
                    <i class="fa fa-film"></i> Add Theater
                </button>
            </div>

            <!-- Table -->
            <table class="city-table">
                <tr>
                    <th>ID</th>
                    <th>City Name</th>
                    <th>Actions</th>
                </tr>

                <c:forEach var="c" items="${cityList}">
                    <tr>
                        <td>${c.cityId}</td>
                        <td>${c.cityName}</td>
                        <td>
                            <button class="action-btn edit-btn"
                                    onclick="editCity('${c.cityId}','${c.cityName}')">
                                <i class="fa fa-pen"></i>
                            </button>

                            <a href="CityServlet?action=delete&id=${c.cityId}"
                               onclick="return confirm('Delete this city?')">
                                <button class="action-btn delete-btn">
                                    <i class="fa fa-trash"></i>
                                </button>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </table>

        </div>
    </div>
   
    </div>

    <!-- Modal -->

    <div class="modal" id="cityModal">
        <div class="modal-content">

        <span class="close" onclick="closeModal()">&times;</span>

        <h3 id="modalTitle">Add City</h3>

        <form action="CityServlet" method="post">
            <input type="hidden" name="cityId" id="cityId">

            <input type="text" name="cityName" id="cityName"
                   placeholder="Enter City Name" required>

            <button type="submit" name="action" value="add" class="btn add" id="submitBtn">
                Add
            </button>
        </form>
    </div>
    
    </div>

    <script>
        function openModal() {
            document.getElementById("cityModal").style.display = "block";

            document.getElementById("modalTitle").innerText = "Add City";
            document.getElementById("submitBtn").value = "add";
            document.getElementById("submitBtn").innerText = "Add";

            document.getElementById("cityId").value = "";
            document.getElementById("cityName").value = "";
        }

        function closeModal() {
            document.getElementById("cityModal").style.display = "none";
        }

        function editCity(id, name) {
            openModal();

            document.getElementById("modalTitle").innerText = "Update City";
            document.getElementById("submitBtn").value = "update";
            document.getElementById("submitBtn").innerText = "Update";

            document.getElementById("cityId").value = id;
            document.getElementById("cityName").value = name;
        }

        function goToTheater() {
            window.location.href = "GetCitiesForTheaterServlet";
        }

        window.onclick = function(event) {
            let modal = document.getElementById("cityModal");
            if (event.target === modal) {
                modal.style.display = "none";
            }
        }
    </script>

</body>
</html>
