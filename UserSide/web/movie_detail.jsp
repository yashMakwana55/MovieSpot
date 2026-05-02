<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Details - MovieSpot</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">
    
    <style>
        .movie-poster-large {
            width: 100%;
            border-radius: 12px;
            box-shadow: var(--shadow);
            margin-bottom: 20px;
        }
        
        .showtime-pill {
            display: inline-block;
            padding: 10px 20px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            border-radius: 8px;
            color: var(--text-main);
            font-weight: 600;
            text-align: center;
            transition: all 0.3s;
            margin-right: 10px;
            margin-bottom: 10px;
            text-decoration: none;
        }

        .showtime-pill:hover {
            background: var(--primary-color);
            color: white !important;
            border-color: var(--primary-color);
            transform: translateY(-2px);
        }

        .showtime-pill span {
            display: block;
            font-size: 12px;
            font-weight: 400;
            opacity: 0.8;
            margin-top: 3px;
        }

        .theater-block {
            margin-bottom: 30px;
        }

        .theater-title {
            color: var(--primary-color);
            font-weight: 600;
            border-bottom: 1px dashed var(--border-color);
            padding-bottom: 10px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <!-- NAVBAR (Identical to index) -->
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

    <!-- MAIN CONTENT -->
    <div class="container my-5">
        <a href="HomeServlet" class="btn btn-outline-secondary mb-4 rounded-pill">
            <i class="fa-solid fa-arrow-left me-2"></i>Back to Movies
        </a>

        <c:if test="${not empty movie}">
            <div class="row g-5 glass-panel mb-5">
                <div class="col-md-4 col-lg-3">
                    <img src="${pageContext.request.contextPath}/uploads/images/${movie.poster}" alt="Poster" class="movie-poster-large">
                </div>
                <div class="col-md-8 col-lg-9">
                    <h1 class="display-5 fw-bold mb-3">${movie.movieName}</h1>
                    <div class="d-flex flex-wrap gap-2 mb-4">
                        <span class="badge bg-danger fs-6">${movie.category}</span>
                        <span class="badge bg-secondary fs-6">${movie.language}</span>
                    </div>
                    <p class="fs-5"><strong>Director:</strong> ${movie.director}</p>
                    <p class="lead">${movie.description}</p>
                    
                    <c:if test="${not empty movie.trailerUrl}">
                        <a href="${movie.trailerUrl}" target="_blank" class="btn btn-primary-custom mt-3">
                            <i class="fa-brands fa-youtube me-2"></i>Watch Trailer
                        </a>
                    </c:if>
                </div>
            </div>

            <!-- SHOWTIMES SECTION -->
            <div class="glass-panel">
                <h3 class="fw-bold mb-4 border-start border-danger border-4 ps-3">Available Showtimes</h3>
                
                <c:if test="${empty showtimes}">
                    <div class="alert alert-warning" role="alert">
                        <i class="fa-solid fa-circle-exclamation me-2"></i>Sorry, no shows available for this movie in the selected city.
                    </div>
                </c:if>

                <c:if test="${not empty showtimes}">
                    <c:set var="currentTheater" value="" />
                    
                    <c:forEach var="s" items="${showtimes}" varStatus="status">
                        <c:if test="${s.theaterName != currentTheater}">
                            <c:if test="${not status.first}">
                                </div> <!-- close theater-block -->
                            </c:if>
                            
                            <div class="theater-block">
                                <h5 class="theater-title"><i class="fa-solid fa-building me-2"></i>${s.theaterName}</h5>
                                <c:set var="currentTheater" value="${s.theaterName}" />
                        </c:if>
                        
                        <a href="SeatSelectionServlet?showId=${s.showId}" class="showtime-pill">
                            ${s.startTime}
                            <span>Screen ${s.screenNumber} | ${s.showDate}</span>
                        </a>

                        <c:if test="${status.last}">
                            </div> <!-- close theater-block -->
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>
        </c:if>

        <c:if test="${empty movie}">
            <div class="alert alert-danger text-center">Movie details could not be loaded. Please go back and try again.</div>
        </c:if>

    </div>

    <!-- FOOTER -->
    <footer class="footer">
        <div class="container text-center">
            <p class="mb-0">© 2026 MovieSpot. All rights reserved.</p>
        </div>
    </footer>

    <!-- Bootstrap JS & Theme Script -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const themeBtn = document.getElementById('themeToggleBtn');
        const icon = themeBtn.querySelector('i');
        const htmlEl = document.documentElement;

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
                icon.className = 'fa-solid fa-sun';
                icon.style.color = '#ffc107';
            } else {
                icon.className = 'fa-solid fa-moon';
                icon.style.color = '#343a40';
            }
        }
    </script>
</body>
</html>
