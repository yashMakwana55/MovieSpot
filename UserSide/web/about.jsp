<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - MovieSpot</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">

    <style>
        .about-header {
            background: linear-gradient(135deg, rgba(229, 9, 20, 0.8), rgba(0,0,0,0.8)), url('${pageContext.request.contextPath}/images/banner.png') center/cover;
            padding: 100px 0;
            color: white;
            text-align: center;
            border-bottom: 5px solid var(--primary-color);
        }

        .feature-box {
            padding: 40px 20px;
            text-align: center;
            border-radius: 12px;
            transition: transform 0.3s;
            height: 100%;
        }

        .feature-box:hover {
            transform: translateY(-10px);
            border-color: var(--primary-color);
        }

        .feature-icon {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 20px;
        }

        .team-member {
            text-align: center;
            margin-bottom: 30px;
        }

        .team-member img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid var(--primary-color);
            margin-bottom: 15px;
            box-shadow: var(--shadow);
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
                    <li class="nav-item"><a class="nav-link fw-bold text-danger" href="about.jsp">About Us</a></li>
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

    <!-- ABOUT HEADER -->
    <div class="about-header">
        <div class="container">
            <h1 class="display-3 fw-bold mb-3">Welcome to MovieSpot</h1>
            <p class="lead fs-4">Redefining your cinematic experience, one ticket at a time.</p>
        </div>
    </div>

    <!-- MAIN CONTENT -->
    <div class="container my-5">
        
        <!-- Our Mission Section -->
        <div class="row align-items-center mb-5 pb-5 border-bottom border-secondary">
            <div class="col-lg-6 mb-4 mb-lg-0">
                <h2 class="fw-bold border-start border-danger border-4 ps-3 mb-4">Our Mission</h2>
                <p class="fs-5 text-muted" style="line-height: 1.8;">
                    At <strong>MovieSpot</strong>, we believe that watching a movie should be a seamless, magical experience from start to finish. Our mission is to provide movie lovers with the fastest, easiest, and most reliable platform to book tickets, discover new releases, and secure the best seats in town.
                </p>
                <p class="fs-5 text-muted" style="line-height: 1.8;">
                    Gone are the days of standing in long queues. With MovieSpot's cutting-edge technology and premium interface, the cinema is always just a click away!
                </p>
            </div>
            <div class="col-lg-6 text-center">
                <img src="https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=800&auto=format&fit=crop" class="img-fluid rounded shadow-lg" alt="Cinema Hall">
            </div>
        </div>

        <!-- Why Choose Us -->
        <div class="text-center mb-5">
            <h2 class="fw-bold d-inline-block border-bottom border-danger pb-2">Why Choose MovieSpot?</h2>
        </div>
        <div class="row g-4 mb-5 pb-5 border-bottom border-secondary">
            <div class="col-md-4">
                <div class="glass-panel feature-box">
                    <i class="fa-solid fa-bolt feature-icon"></i>
                    <h4 class="fw-bold mb-3">Lightning Fast Booking</h4>
                    <p class="text-muted">Book your tickets in under 60 seconds with our optimized and responsive platform.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="glass-panel feature-box">
                    <i class="fa-solid fa-couch feature-icon"></i>
                    <h4 class="fw-bold mb-3">Interactive Seat Selection</h4>
                    <p class="text-muted">Choose your favorite spot with our real-time interactive theater map. VIP or Executive, your choice!</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="glass-panel feature-box">
                    <i class="fa-solid fa-moon feature-icon"></i>
                    <h4 class="fw-bold mb-3">Premium Dark Mode</h4>
                    <p class="text-muted">Enjoy browsing movies without straining your eyes using our elegant, cinema-inspired dark theme.</p>
                </div>
            </div>
        </div>

    </div>

    <!-- FOOTER -->
    <footer class="footer mt-0">
        <div class="container text-center">
            <h3 class="fw-bold" style="color: var(--primary-color);">MovieSpot</h3>
            <p class="mb-3">Your one-stop destination for booking movie tickets easily.</p>
            <p class="mb-0 text-muted">© 2026 MovieSpot. All rights reserved.</p>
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
