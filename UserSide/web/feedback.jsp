<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback - MovieSpot</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">

    <style>
        .feedback-card {
            max-width: 600px;
            margin: auto;
        }
        
        .rating-stars {
            display: flex;
            flex-direction: row-reverse;
            justify-content: center;
            gap: 10px;
            font-size: 2rem;
            margin: 20px 0;
        }

        .rating-stars input {
            display: none;
        }

        .rating-stars label {
            color: #555; /* Default inactive star color */
            cursor: pointer;
            transition: color 0.2s, transform 0.2s;
        }

        /* Hover and checked states */
        .rating-stars label:hover,
        .rating-stars label:hover ~ label,
        .rating-stars input:checked ~ label {
            color: #ffc107; /* Golden star */
            text-shadow: 0 0 10px rgba(255, 193, 7, 0.5);
        }

        .rating-stars label:hover {
            transform: scale(1.2);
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
        
        <% 
            String message = (String) request.getAttribute("message");
            if (message != null) {
        %>
            <div class="alert alert-success text-center border-0 shadow-sm mx-auto" style="max-width: 600px;" role="alert">
                <i class="fa-solid fa-circle-check fs-4 mb-2 d-block mx-auto text-success"></i>
                <%= message %>
            </div>
        <% 
            } 
        %>

        <div class="glass-panel feedback-card shadow-lg border-0">
            <div class="text-center mb-4">
                <i class="fa-solid fa-comment-dots fs-1 mb-3" style="color: var(--primary-color);"></i>
                <h2 class="fw-bold m-0">We Value Your Feedback</h2>
                <p class="text-muted">Tell us about your experience with MovieSpot.</p>
            </div>

            <form action="FeedbackServlet" method="post">
                <div class="form-floating mb-3">
                    <input type="text" class="form-control form-control-custom" id="name" name="name" placeholder="John Doe" required>
                    <label for="name">Full Name</label>
                </div>
                
                <div class="form-floating mb-3">
                    <input type="email" class="form-control form-control-custom" id="email" name="email" placeholder="name@example.com" required>
                    <label for="email">Email address</label>
                </div>

                <div class="text-center mt-4">
                    <label class="form-label text-muted d-block fw-semibold mb-0">Rate your experience</label>
                    <div class="rating-stars">
                        <input type="radio" id="star5" name="rating" value="5" required>
                        <label for="star5" title="Excellent"><i class="fa-solid fa-star"></i></label>
                        
                        <input type="radio" id="star4" name="rating" value="4">
                        <label for="star4" title="Good"><i class="fa-solid fa-star"></i></label>
                        
                        <input type="radio" id="star3" name="rating" value="3">
                        <label for="star3" title="Average"><i class="fa-solid fa-star"></i></label>
                        
                        <input type="radio" id="star2" name="rating" value="2">
                        <label for="star2" title="Poor"><i class="fa-solid fa-star"></i></label>
                        
                        <input type="radio" id="star1" name="rating" value="1">
                        <label for="star1" title="Terrible"><i class="fa-solid fa-star"></i></label>
                    </div>
                </div>

                <div class="form-floating mb-4">
                    <textarea class="form-control form-control-custom" id="message" name="message" placeholder="Leave a comment here" style="height: 120px" required></textarea>
                    <label for="message">Your Comments</label>
                </div>
                
                <button type="submit" class="btn btn-primary-custom w-100 py-3 fs-5 shadow">
                    <i class="fa-solid fa-paper-plane me-2"></i>Submit Feedback
                </button>
            </form>
        </div>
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
