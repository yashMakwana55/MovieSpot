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

    <style>
        body {
            font-family: Arial;
            background: #f4f6f9;
        }

        h2 {
            text-align: center;
        }

        table {
            width: 80%;
            margin: 30px auto;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background: #007bff;
            color: white;
        }

        button {
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
        }

        .update-btn {
            background: orange;
            color: white;
        }

        .delete-btn {
            background: red;
            color: white;
        }

        .back-btn {
            display: block;
            margin: 20px auto;
            background: #333;
            color: white;
        }

        /* Popup */
        .popup {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.6);
        }

        .popup-content {
            background: white;
            width: 400px;
            margin: 100px auto;
            padding: 20px;
            border-radius: 8px;
        }

        .popup input, .popup select {
            width: 100%;
            margin: 10px 0;
            padding: 8px;
        }

        .close-btn {
            float: right;
            cursor: pointer;
            color: red;
        }
    </style>
</head>

<body>

<h2>Manage Screens</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Screen Number</th>
        <th>Theater</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

    <c:forEach var="s" items="${screens}">
        <tr>
            <td>${s.screenId}</td>
            <td>${s.screenNumber}</td>
            <td>${s.theaterName}</td>
            <td>${s.status}</td>
            <td>
                <button class="update-btn"
                        onclick="openPopup('${s.screenId}','${s.screenNumber}','${s.theaterId}','${s.status}')">
                    Update
                </button>

                <form action="UpdateScreenServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="screenId" value="${s.screenId}">
                    <button onclick="return confirm('Are you sure?')" class="delete-btn">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</table>

<button class="back-btn" onclick="window.location='GetCityForScreenServlet'">Back</button>

<!-- Popup Form -->
<div class="popup" id="popup">
    <div class="popup-content">
        <span class="close-btn" onclick="closePopup()">X</span>

        <form action="UpdateScreenServlet" method="post">

            <input type="hidden" name="action" value="update">
            <input type="hidden" name="screenId" id="screenId">

            <input type="text" name="screenNumber" id="screenNumber" required>

            <select name="cityId" id="city" onchange="loadTheaters(this.value)">
                <option value="">Select City</option>
                <c:forEach var="c" items="${cities}">
                    <option value="${c.cityId}">${c.cityName}</option>
                </c:forEach>
            </select>

            <select name="theaterId" id="theater">
                <option value="">Select Theater</option>
            </select>

            <select name="status" id="status">
                <option value="Active">Active</option>
                <option value="Inactive">Inactive</option>
            </select>

            <button type="submit">Update</button>

        </form>
    </div>
</div>

<script>
    function openPopup(id, number, theaterId, status) 
    {
        document.getElementById("popup").style.display = "block";

        document.getElementById("screenId").value = id;
        document.getElementById("screenNumber").value = number;

        document.getElementById("status").value = status;
        
        document.getElementById("theater").value = theaterId;        
    }
    
    function closePopup() {
        document.getElementById("popup").style.display = "none";
    }

    // Your given function (cleaned slightly)
    function loadTheaters(cityId) {
        fetch('GetTheaterByCityServlet?city_id=' + cityId)
            .then(res => res.json())
            .then(data => {

                let theaterDropdown = document.getElementById("theater");
                theaterDropdown.innerHTML = "";

                let defaultOption = document.createElement("option");
                defaultOption.value = "";
                defaultOption.textContent = "Select Theater";
                theaterDropdown.appendChild(defaultOption);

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

</body>
</html>