<%-- 
    Document   : UpdateShowTime
    Created on : Apr 16, 2026, 10:26:34 PM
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
        
        <h2>Manage ShowTime</h2>

        <table>
            <tr>
                <th>Show ID</th>
                <th>Movie Name</th>
                <th>Theater Name</th>
                <th>Screen Number</th>
                <th>Date</th>
                <th>Starting Time</th>
                <th>End Time</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            <c:forEach var="s" items="${data}">
                <tr>
                    <td>${s.showId}</td>
                    <td>${s.movieName}</td>
                    <td>${s.theaterName}</td>
                    <td>${s.screenNumber}</td>
                    <td>${s.showDate}</td>
                    <td>${s.startTime}</td>
                    <td>${s.endTime}</td>
                    <td>${s.status}</td>
                    <td>
                        <button class="update-btn"
                                onclick="openPopup('${s.showId}','${s.movieName}','${s.theaterId}',
                                        '${s.screenId}','${s.showDate}',
                                        '${s.startTime}','${s.endTime}','${s.status}')">
                            Update
                        </button>

                        <form action="UpdateShowTimeServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="showTimeId" value="${s.showId}">
                            <button onclick="return confirm('Are you sure?')" class="delete-btn">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
        
        <button class="back-btn" onclick="window.location='GetMovieForShowTimeServlet'">Back</button>
        
        <c:if test="${not empty message}">
            <div style="color: green; text-align:center; margin:10px;">
                ${message}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div style="color: red; text-align:center; margin:10px;">
                ${error}
            </div>
        </c:if>
        
        <!-- Update Popup -->
        <div id="popup" class="popup">
            <div class="popup-content">
                <span class="close-btn" onclick="closePopup()">✖</span>

                <h3>Update ShowTime</h3>

                <form action="UpdateShowTimeServlet" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" id="showId" name="showId">

                    <label>Movie</label>
                    <input type="text" name="movie_id" id="movieId" readonly>

                    <label>Theater</label>
                    <input type="text" id="theaterId" readonly>

                    <label>Screen</label>
                    <select name="screen_id" id="screenId" required>
                        <option value="">Select Screen</option>
                    </select>

                    <label>Date</label>
                    <input type="date" id="showDate" name="showDate" required>

                    <label>Start Time</label>
                    <input type="time" id="startTime" name="startTime" required>

                    <label>End Time</label>
                    <input type="time" id="endTime" name="endTime" required>

                    <label>Status</label>
                    <select id="status" name="status">
                        <option value="1">Active</option>
                        <option value="0">Inactive</option>
                    </select>

                    <button type="submit" class="update-btn">Update</button>
                </form>
            </div>
        </div>
        
        <script>
           function openPopup(showId, movieName, theaterId, screenId, showDate, startTime, endTime, status) {

                document.getElementById("popup").style.display = "block";

                document.getElementById("showId").value = showId;
                document.getElementById("movieId").value = movieName;
                document.getElementById("theaterId").value = theaterId;
                document.getElementById("showDate").value = showDate;
                document.getElementById("startTime").value = startTime.substring(0,5);
                document.getElementById("endTime").value = endTime.substring(0,5);
                document.getElementById("status").value = status;

                // ✅ Load screens and preselect
                loadScreen(theaterId, screenId);
            }
            
            function loadScreen(theaterId, selectedScreenId) {
                fetch('GetScreenByTheaterServlet?theaterId=' + theaterId)
                    .then(res => res.json())
                    .then(data => {

                        console.log(data); // 🔥 MUST CHECK

                        let screen = document.getElementById("screenId");
                        screen.innerHTML = "";

                        let defaultOption = document.createElement("option");
                        defaultOption.value = "";
                        defaultOption.textContent = "Select Screen";
                        screen.appendChild(defaultOption);

                        data.forEach(s => {

                            let option = document.createElement("option");

                            option.value = s.screen_id;
                            
                            option.textContent = "Screen " + s.screen_number;

                            if (s.screenId === selectedScreenId) {
                                option.selected = true;
                            }

                            screen.appendChild(option);
                        });

                    })
                    .catch(err => console.error("Error:", err));
            }
            
            function closePopup() {
                document.getElementById("popup").style.display = "none";
            }
        </script>
    </body>
</html>
