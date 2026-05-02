<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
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
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
        }

        .modal-content {
            background: #fff;
            width: 400px;
            margin: 80px auto;
            padding: 20px;
            border-radius: 10px;
            position: relative;
        }

        .close-btn {
            position: absolute;
            right: 15px;
            top: 10px;
            font-size: 20px;
            cursor: pointer;
        }

        .modal-content input,
        .modal-content textarea,
        .modal-content select {
            width: 100%;
            margin: 10px 0;
            padding: 10px;
        }

        .submit-btn {
            width: 100%;
            padding: 10px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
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

        <!-- Main -->
        <div class="main">

            <div class="topbar">
                <h1>Admin Dashboard</h1>
                <div>Welcome, Admin</div>
            </div>

            <div class="table-container">

                <div class="table-header">
                    <h2>Manage Movies</h2>
                    <button class="add-btn" onclick="openForm()">
                        <i class="fa fa-plus"></i> Add Movie
                    </button>
                </div>

                <table class="movie-table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Movie</th>
                        <th>Director</th>
                        <th>Category</th>
                        <th>Language</th>
                        <th>Description</th>
                        <th>Poster</th>
                        <th>Trailer</th>
                        <th>Action</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="m" items="${movies}">
                        <tr>
                            <td>${m.id}</td>
                            <td>${m.movieName}</td>
                            <td>${m.director}</td>
                            <td>${m.category}</td>
                            <td>${m.language}</td>

                            <td class="desc">
                                <c:choose>
                                    <c:when test="${fn:length(m.description) > 80}">
                                        ${fn:substring(m.description, 0, 80)}...
                                    </c:when>
                                    <c:otherwise>
                                        ${m.description}
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <img src="http://localhost:8085/uploads/images/${m.poster}"
                                     class="poster-img"
                                     onerror="this.onerror=null; this.src='http://localhost:8085/uploads/images/default.png';">
                            </td>

                            <td>
                                <iframe width="200" height="120"
                                        src="${m.trailerUrl}"
                                        frameborder="0"
                                        allowfullscreen>
                                </iframe>
                            </td>

                            <td>
                                <!-- EDIT BUTTON -->
                                <a href="javascript:void(0)" class="edit-btn"
                                   onclick="editMovie(
                                       '${m.id}',
                                       '${m.movieName}',
                                       '${m.director}',
                                       '${m.category}',
                                       '${m.language}',
                                       `${m.description}`,
                                       '${m.trailerUrl}'
                                   )">
                                    <i class="fa fa-edit"></i>
                                </a>

                                <!-- DELETE -->
                                <a href="AddMovieServlet?action=delete&id=${m.id}" class="delete-btn"
                                   onclick="return confirm('Delete this movie?')">
                                    <i class="fa fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- MODAL -->
            <div id="movieModal" class="modal">
                <div class="modal-content">

                    <span class="close-btn" onclick="closeForm()">&times;</span>

                    <h2 id="modalTitle">Add Movie</h2>

                    <form action="AddMovieServlet" method="post" enctype="multipart/form-data">

                        <input type="hidden" name="id" id="movieId">

                        <input type="text" name="movieName" id="movieName" placeholder="Movie Name" required>
                        <input type="text" name="director" id="director" placeholder="Director" required>

                        <select name="category" id="category">
                            <option>Action</option>
                            <option>Comedy</option>
                            <option>Drama</option>
                            <option>Horror</option>
                        </select>

                        <input type="text" name="language" id="language" placeholder="Language" required>

                        <textarea name="description" id="description" placeholder="Description"></textarea>

                        <input type="file" name="poster">

                        <input type="text" name="trailerUrl" id="trailerUrl" placeholder="Trailer URL">

                        <button type="submit" name="action" value="add" id="submitBtn" class="submit-btn">
                            Add Movie
                        </button>
                    </form>
                </div>
            </div>

        </div>
    </div>

    <!-- SCRIPT -->
    <script>

    function openForm() {
        document.getElementById("movieModal").style.display = "block";

        document.getElementById("modalTitle").innerText = "Add Movie";

        document.getElementById("movieId").value = "";
        document.getElementById("movieName").value = "";
        document.getElementById("director").value = "";
        document.getElementById("category").value = "Action";
        document.getElementById("language").value = "";
        document.getElementById("description").value = "";
        document.getElementById("trailerUrl").value = "";

        document.getElementById("submitBtn").value = "add";
        document.getElementById("submitBtn").innerText = "Add Movie";
    }

    function closeForm() {
        document.getElementById("movieModal").style.display = "none";
    }

    function editMovie(id, name, director, category, language, description, trailer) {

        openForm();

        document.getElementById("modalTitle").innerText = "Update Movie";

        document.getElementById("movieId").value = id;
        document.getElementById("movieName").value = name;
        document.getElementById("director").value = director;
        document.getElementById("category").value = category;
        document.getElementById("language").value = language;
        document.getElementById("description").value = description;
        document.getElementById("trailerUrl").value = trailer;

        document.getElementById("submitBtn").value = "update";
        document.getElementById("submitBtn").innerText = "Update Movie";
    }

    // close on outside click
    window.onclick = function(event) {
        let modal = document.getElementById("movieModal");
        if (event.target === modal) {
            modal.style.display = "none";
        }
    }

    </script>

</body>
</html>