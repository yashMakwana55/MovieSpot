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
    <meta charset="UTF-8">
    <title>Manage Categories</title>

    <style>
        body {
            font-family: Arial;
            background: #f4f6f9;
            padding: 30px;
        }

        h2 {
            margin-bottom: 20px;
        }

        table {
            width: 60%;
            border-collapse: collapse;
            background: white;
        }

        table th, table td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }

        table th {
            background: #333;
            color: white;
        }

        .btn {
            padding: 6px 10px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
        }

        .edit-btn { background: orange; color: white; }
        .delete-btn { background: red; color: white; }
        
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
            top: 30%;
            left: 40%;
            background: white;
            padding: 20px;
            box-shadow: 0 0 10px gray;
            border-radius: 8px;
        }

        .popup input {
            padding: 8px;
            width: 100%;
            margin-bottom: 10px;
        }
    </style>

    <script>
        function openEdit(id, name) {
            document.getElementById("catId").value = id;
            document.getElementById("catName").value = name;
            document.getElementById("popup").style.display = "block";
        }

        function closePopup() {
            document.getElementById("popup").style.display = "none";
        }
    </script>

</head>

<body>
    
    <c:if test="${not empty message}">
        <div style="color: green; margin-bottom: 15px;">
            Category Successful Updated✅
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div style="color: red; margin-bottom: 15px;">
            Operation Failed ❌
        </div>
    </c:if>

    <h2>Manage Categories</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Actions</th>
        </tr>

        <c:forEach var="c" items="${categorys}">
            <tr>
                <td>${c.categoryId}</td>
                <td>${c.categoryName}</td>
                <td>

                    <!-- Update -->
                    <button class="btn edit-btn"
                            onclick="openEdit('${c.categoryId}', '${c.categoryName}')">
                        Update
                    </button>

                    <!-- Delete -->
                    <form action="CategoryServlet" method="post" style="display:inline;">
                        <input type="hidden" name="categoryId" value="${c.categoryId}">
                        <button type="submit" name="action" value="delete" class="btn delete-btn">
                            Delete
                        </button>
                    </form>

                </td>
            </tr>
        </c:forEach>

    </table>
    
    <button class="back-btn" onclick="window.location='ManageCategory.jsp'">Back</button>
    
    <!-- Popup -->
    <div id="popup" class="popup">
        <h3>Update Category</h3>

        <form action="UpdateCategoryServlet" method="post">
            <input type="hidden" id="catId" name="categoryId">
            <input type="text" id="catName" name="categoryName" required>

            <button type="submit" name="action" value="update">Update</button>
            <button type="button" onclick="closePopup()">Cancel</button>
        </form>
    </div>

</body>
</html>