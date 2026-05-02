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
    <link rel="stylesheet" href="css/theater.css">
</head>

<body>

<div class="container">

    <h2>Manage Theaters</h2>

    <div class="top-bar">
        <button onclick="openForm()">➕ Add Theater</button>
    </div>

    <!-- ===================== POPUP FORM ===================== -->
    <div id="formDiv" class="form-popup">
        <form action="TheaterServlet" method="post">

            <h3 id="formTitle">Add Theater</h3>

            <!-- Hidden -->
            <input type="hidden" name="action" id="formAction">
            <input type="hidden" name="theaterId" id="theaterId">

            <input type="text" name="theaterName" id="theaterName" placeholder="Theater Name" required>

            <select name="cityId" id="cityId" required>
                <option value="">Select City</option>
                <c:forEach var="c" items="${cities}">
                    <option value="${c.cityId}">${c.cityName}</option>
                </c:forEach>
            </select>

            <div class="form-actions">
                <button type="submit">Save</button>
                <button type="button" onclick="closeForm()">Cancel</button>
            </div>
        </form>
    </div>

    <!-- ===================== TABLE ===================== -->
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Theater Name</th>
                <th>City Name</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>
            <c:choose>
                <c:when test="${empty theaters}">
                    <tr>
                        <td colspan="4">No theaters available.</td>
                    </tr>
                </c:when>

                <c:otherwise>
                    <c:forEach var="t" items="${theaters}">
                        <tr>
                            <td>${t.theaterId}</td>
                            <td>${t.theaterName}</td>

                            <td>
                                <c:forEach var="c" items="${cities}">
                                    <c:if test="${c.cityId == t.cityId}">
                                        ${c.cityName}
                                    </c:if>
                                </c:forEach>
                            </td>

                            <td>
                                <div class="action-group">

                                    <!-- EDIT -->
                                    <button class="icon-btn edit"
                                        onclick="openEditForm('${t.theaterId}', '${t.theaterName}', '${t.cityId}')">
                                        ✏️
                                    </button>

                                    <!-- DELETE -->
                                    <form action="TheaterServlet" method="post">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="theaterId" value="${t.theaterId}">
                                        <button class="icon-btn delete" onclick="return confirm('Delete this theater?')">🗑️</button>
                                    </form>

                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <!-- BACK -->
    <div class="back-btn">
        <form action="ViewCity" method="get">
            <button>⬅ Back</button>
        </form>
    </div>

</div>

<!-- ===================== SCRIPT ===================== -->
<script>

function openForm() {
    document.getElementById("formDiv").style.display = "flex";

    document.getElementById("formTitle").innerText = "Add Theater";
    document.getElementById("formAction").value = "add";

    document.getElementById("theaterId").value = "";
    document.getElementById("theaterName").value = "";
    document.getElementById("cityId").value = "";
}

function openEditForm(id, name, cityId) {
    document.getElementById("formDiv").style.display = "flex";

    document.getElementById("formTitle").innerText = "Update Theater";
    document.getElementById("formAction").value = "update";

    document.getElementById("theaterId").value = id;
    document.getElementById("theaterName").value = name;
    document.getElementById("cityId").value = cityId;
}

function closeForm() {
    document.getElementById("formDiv").style.display = "none";
}

</script>

</body>
</html>