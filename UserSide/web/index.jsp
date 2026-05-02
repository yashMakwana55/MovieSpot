<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MovieSpot - Premium Movie Tickets</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-custom sticky-top">
        <div class="container">
            <a class="navbar-brand" href="HomeServlet"><i class="fa-solid fa-film me-2"></i>MovieSpot</a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item"><a class="nav-link" href="HomeServlet">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="about.jsp">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="FeedbackServlet">Feedback</a></li>
                </ul>
                
                <div class="d-flex align-items-center gap-3">
                    <div class="input-group">
                        <span class="input-group-text bg-transparent border-end-0"><i class="fa fa-search"></i></span>
                        <input type="text" id="searchInput" class="form-control form-control-custom border-start-0" placeholder="Search movies...">
                    </div>
                    
                    <select class="form-select form-select-custom w-auto" id="citySelect">
                        <c:forEach var="c" items="${cities}">
                            <option value="${c.cityId}" ${c.cityId == selectedCityId ? 'selected' : ''}>${c.cityName}</option>
                        </c:forEach>
                    </select>

                    <button class="theme-toggle" id="themeToggleBtn" title="Toggle Light/Dark Mode">
                        <i class="fa-solid fa-moon"></i>
                    </button>
                    
                    <c:choose>
                        <c:when test="${empty sessionScope.user}">
                            <a href="login.jsp" class="btn btn-primary-custom text-nowrap ms-2">Sign In</a>
                        </c:when>
                        <c:otherwise>
                            <a href="MyBookingsServlet" class="btn btn-outline-secondary text-nowrap fw-bold border-0 me-2"><i class="fa-solid fa-ticket me-1"></i>My Bookings</a>
                            <span class="text-muted fw-bold ms-2 me-3">Welcome, ${sessionScope.user.name}</span>
                            <a href="LogoutServlet" class="btn btn-outline-danger text-nowrap">Logout</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </nav>

    <!-- HERO BANNER -->
    <div class="hero-banner" style="background-image: url('${pageContext.request.contextPath}/images/banner.png');">
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <h1>Experience the Magic of Cinema</h1>
            <p class="lead mb-4">Book tickets for the latest blockbusters in your city</p>
            <a href="#moviesSection" class="btn btn-primary-custom btn-lg px-4 rounded-pill">Book Now</a>
        </div>
    </div>

    <!-- MAIN CONTENT -->
    <div class="container my-5" id="moviesSection">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold m-0 border-start border-danger border-4 ps-3">Recommended Movies</h2>
        </div>

        <div class="row g-4" id="moviesContainer">
            <c:forEach var="m" items="${movies}">
                <div class="col-12 col-sm-6 col-md-4 col-lg-3">
                    <div class="movie-card" onclick="viewMovie('${m.id}')">
                        <div class="position-relative">
                            <img src="${pageContext.request.contextPath}/uploads/images/${m.poster}" alt="${m.movieName}">
                            <div class="position-absolute top-0 end-0 m-2 badge bg-danger">NEW</div>
                        </div>
                        <div class="movie-card-body">
                            <h4 class="movie-card-title text-truncate" title="${m.movieName}">${m.movieName}</h4>
                            <p class="movie-card-text">${m.category} • ${m.language}</p>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="footer">
        <div class="container">
            <div class="row text-center text-md-start">
                <div class="col-md-4 mb-4">
                    <h3 class="fw-bold" style="color: var(--primary-color);">MovieSpot</h3>
                    <p>Your one-stop destination for booking movie tickets easily.</p>
                </div>
                <div class="col-md-4 mb-4">
                    <h5>Quick Links</h5>
                    <div class="d-flex flex-column gap-2">
                        <a href="HomeServlet">Home</a>
                        <a href="about.jsp">About Us</a>
                        <a href="FeedbackServlet">Feedback</a>
                    </div>
                </div>
                <div class="col-md-4">
                    <h5>Connect With Us</h5>
                    <div class="fs-4 mt-3">
                        <a href="#"><i class="fa-brands fa-facebook"></i></a>
                        <a href="#"><i class="fa-brands fa-twitter"></i></a>
                        <a href="#"><i class="fa-brands fa-instagram"></i></a>
                    </div>
                </div>
            </div>
            <hr class="mt-4 mb-3 border-secondary">
            <p class="mb-0 text-center">© 2026 MovieSpot. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS & Custom Scripts -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        $(document).ready(function() {
            // Reload page when city changes to fetch movies for that city
            $('#citySelect').on('change', function() {
                window.location.href = 'HomeServlet?cityId=' + $(this).val();
            });

            $('#searchInput').on('keyup', function() {
                var keyword = $(this).val().trim();
                var cityId = $('#citySelect').val();
                
                if (keyword.length > 0) {
                    $.ajax({
                        url: 'SearchMovieServlet',
                        type: 'GET',
                        data: { keyword: keyword, cityId: cityId },
                        success: function(response) {
                            var html = '';
                            if (response && response.length > 0) {
                                $.each(response, function(index, movie) {
                                    html += '<div class="col-12 col-sm-6 col-md-4 col-lg-3">';
                                    html += '<div class="movie-card" onclick="viewMovie(\'' + movie.id + '\')">';
                                    html += '<div class="position-relative">';
                                    html += '<img src="${pageContext.request.contextPath}/uploads/images/' + movie.poster + '" alt="' + movie.movieName + '">';
                                    html += '<div class="position-absolute top-0 end-0 m-2 badge bg-danger">NEW</div>';
                                    html += '</div>';
                                    html += '<div class="movie-card-body">';
                                    html += '<h4 class="movie-card-title text-truncate" title="' + movie.movieName + '">' + movie.movieName + '</h4>';
                                    html += '<p class="movie-card-text">' + movie.category + ' &bull; ' + movie.language + '</p>';
                                    html += '</div></div></div>';
                                });
                            } else {
                                html = '<div class="col-12 text-center py-5"><h4 class="text-danger"><i class="fa-solid fa-circle-exclamation me-2"></i>No movies found for "' + keyword + '"</h4></div>';
                            }
                            $('#moviesContainer').html(html);
                        },
                        error: function() {
                            console.error('Error searching movies');
                        }
                    });
                } else {
                    window.location.reload();
                }
            });
        });
        // Movie Navigation logic
        function viewMovie(movieId) {
            var citySelect = document.getElementById("citySelect");
            var cityId = citySelect ? citySelect.value : null;
            if(cityId) {
                window.location.href = "MovieDetailServlet?movieId=" + movieId + "&cityId=" + cityId;
            } else {
                alert("Please select a city first!");
            }
        }

        // Theme Toggle Logic
        const themeBtn = document.getElementById('themeToggleBtn');
        const icon = themeBtn.querySelector('i');
        const htmlEl = document.documentElement;

        // Check local storage for saved theme
        const savedTheme = localStorage.getItem('moviespot-theme') || 'dark';
        htmlEl.setAttribute('data-theme', savedTheme);
        htmlEl.setAttribute('data-bs-theme', savedTheme);
        updateIcon(savedTheme);

        themeBtn.addEventListener('click', () => {
            const currentTheme = htmlEl.getAttribute('data-theme');
            const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
            
            htmlEl.setAttribute('data-theme', newTheme);
            htmlEl.setAttribute('data-bs-theme', newTheme);
            localStorage.setItem('moviespot-theme', newTheme);
            updateIcon(newTheme);
        });

        function updateIcon(theme) {
            if (theme === 'dark') {
                icon.className = 'fa-solid fa-sun'; // Show sun icon in dark mode to switch to light
                icon.style.color = '#ffc107';
            } else {
                icon.className = 'fa-solid fa-moon'; // Show moon icon in light mode to switch to dark
                icon.style.color = '#343a40';
            }
        }
    </script>
</body>
</html>