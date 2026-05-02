<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings - MovieSpot</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">
    
    <style>
        .booking-card {
            border-left: 5px solid var(--primary-color);
            transition: transform 0.2s;
        }
        .booking-card:hover {
            transform: translateX(10px);
        }
        .ticket-icon {
            font-size: 3rem;
            color: var(--primary-color);
            opacity: 0.8;
        }
    </style>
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
                    <button class="theme-toggle" id="themeToggleBtn" title="Toggle Light/Dark Mode">
                        <i class="fa-solid fa-moon"></i>
                    </button>
                    <c:choose>
                        <c:when test="${empty sessionScope.user}">
                            <a href="login.jsp" class="btn btn-primary-custom text-nowrap ms-2">Sign In</a>
                        </c:when>
                        <c:otherwise>
                            <a href="MyBookingsServlet" class="btn btn-outline-light text-nowrap fw-bold border-0">My Bookings</a>
                            <span class="text-muted fw-bold ms-2 me-3">Welcome, ${sessionScope.user.name}</span>
                            <a href="LogoutServlet" class="btn btn-outline-danger text-nowrap">Logout</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </nav>

    <!-- MAIN CONTENT -->
    <div class="container my-5" style="min-height: 60vh;">
        <h2 class="fw-bold mb-4 border-start border-danger border-4 ps-3">My Ticket Bookings</h2>

        <c:if test="${empty bookings}">
            <div class="alert alert-info text-center glass-panel border-0 fs-5">
                <i class="fa-solid fa-ticket-simple mb-3 d-block fs-1 text-muted"></i>
                You haven't booked any tickets yet. <br>
                <a href="HomeServlet" class="btn btn-primary-custom mt-3">Browse Movies</a>
            </div>
        </c:if>

        <c:if test="${not empty bookings}">
            <div class="row g-4">
                <c:forEach var="b" items="${bookings}">
                    <div class="col-md-6 col-lg-6">
                        <div class="glass-panel booking-card h-100 p-4">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <h4 class="fw-bold mb-1">${b.movieName}</h4>
                                    <p class="text-muted mb-3"><i class="fa-solid fa-location-dot me-2"></i>${b.theaterName} - Screen ${b.screenNumber}</p>
                                    
                                    <div class="d-flex flex-wrap gap-3 mb-3">
                                        <div class="bg-dark text-light px-3 py-1 rounded">
                                            <i class="fa-regular fa-calendar me-2"></i>${b.showDate}
                                        </div>
                                        <div class="bg-dark text-light px-3 py-1 rounded">
                                            <i class="fa-regular fa-clock me-2"></i>${b.startTime}
                                        </div>
                                    </div>
                                    
                                    <p class="mb-1"><strong>Seats:</strong> <span style="color: var(--primary-color);">${b.seats}</span></p>
                                    <p class="mb-0"><strong>Total Paid:</strong> Rs. ${b.totalAmount}</p>
                                </div>
                                <div class="text-end">
                                    <i class="fa-solid fa-ticket ticket-icon mb-3"></i>
                                    <br>
                                    <span class="badge bg-success mb-2">Confirmed</span>
                                    <br>
                                    <a href="TicketServlet?id=${b.bookingId}" class="btn btn-outline-danger btn-sm rounded-pill mt-2">
                                        <i class="fa-solid fa-download me-1"></i> Get Ticket
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>

    <!-- FOOTER -->
    <footer class="footer mt-auto">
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
