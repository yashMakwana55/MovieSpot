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
    <title>Manage Show Prices - MovieSpot</title>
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

        /* Table */
        .price-table {
            width: 100%;
            border-collapse: collapse;
            background: #1e1e2f;
            color: white;
        }

        .price-table th, .price-table td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #444;
        }

        .price-table th {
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
            width: 400px;
            margin: 100px auto;
            border-radius: 10px;
        }

        .modal input, .modal select {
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
            <li><a href="GetShowCategoryPriceInfoServlet" class="active">Show Price</a></li>
            <li><a href="ManageBookingsServlet">Bookings</a></li>
            <li><a href="LogoutServlet">Logout</a></li>
        </ul>
    </div>

    <div class="main">
        <div class="topbar">
            <h1>Manage Show Prices</h1>
        </div>

        <div class="main-content">

            <!-- Top Buttons -->
            <div class="top-actions">
                <button class="btn add" onclick="openModal()">
                    <i class="fa fa-plus"></i> Add Price
                </button>
            </div>

            <!-- Table -->
            <table class="price-table">
                <tr>
                    <th>ID</th>
                    <th>Movie</th>
                    <th>Theater (Screen)</th>
                    <th>Show Date & Time</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Actions</th>
                </tr>

                <c:forEach var="p" items="${priceList}">
                    <tr>
                        <td>${p.id}</td>
                        <td>${p.movieName}</td>
                        <td>${p.theaterName} (Screen ${p.screenNumber})</td>
                        <td>${p.showDate} at ${p.startTime}</td>
                        <td>${p.categoryName}</td>
                        <td>Rs ${p.price}</td>
                        <td>
                            <button class="action-btn edit-btn"
                                    onclick="editPrice('${p.id}', '${p.showId}', '${p.categoryId}', '${p.price}')">
                                <i class="fa fa-pen"></i>
                            </button>

                            <a href="ShowCategoryPriceServlet?action=delete&id=${p.id}"
                               onclick="return confirm('Delete this price record?')">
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

    <div class="modal" id="priceModal">
        <div class="modal-content">

        <span class="close" onclick="closeModal()">&times;</span>

        <h3 id="modalTitle">Add Show Price</h3>

        <form action="ShowCategoryPriceServlet" method="post">
            <input type="hidden" name="id" id="priceId">

            <label for="showId">Select Show</label>
            <select name="showId" id="showId" required>
                <option value="">-- Select Show --</option>
                <c:forEach var="s" items="${showList}">
                    <option value="${s.showId}">
                        ${s.movieName} - ${s.theaterName} - ${s.showDate} ${s.startTime}
                    </option>
                </c:forEach>
            </select>

            <label for="categoryId">Select Category</label>
            <select name="categoryId" id="categoryId" required>
                <option value="">-- Select Category --</option>
                <c:forEach var="c" items="${catList}">
                    <option value="${c.categoryId}">
                        ${c.categoryName}
                    </option>
                </c:forEach>
            </select>

            <label for="price">Price</label>
            <input type="number" step="0.01" name="price" id="price"
                   placeholder="Enter Price" required>

            <button type="submit" name="action" value="add" class="btn add" id="submitBtn">
                Add
            </button>
        </form>
    </div>
    
    </div>

    <script>
        function openModal() {
            document.getElementById("priceModal").style.display = "block";

            document.getElementById("modalTitle").innerText = "Add Show Price";
            document.getElementById("submitBtn").value = "add";
            document.getElementById("submitBtn").innerText = "Add";

            document.getElementById("priceId").value = "";
            document.getElementById("showId").value = "";
            document.getElementById("categoryId").value = "";
            document.getElementById("price").value = "";
        }

        function closeModal() {
            document.getElementById("priceModal").style.display = "none";
        }

        function editPrice(id, showId, categoryId, price) {
            openModal();

            document.getElementById("modalTitle").innerText = "Update Show Price";
            document.getElementById("submitBtn").value = "update";
            document.getElementById("submitBtn").innerText = "Update";

            document.getElementById("priceId").value = id;
            document.getElementById("showId").value = showId;
            document.getElementById("categoryId").value = categoryId;
            document.getElementById("price").value = price;
        }

        window.onclick = function(event) {
            let modal = document.getElementById("priceModal");
            if (event.target === modal) {
                modal.style.display = "none";
            }
        }
    </script>

</body>
</html>
