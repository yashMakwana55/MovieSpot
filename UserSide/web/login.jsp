<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In - MovieSpot</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">
    
    <style>
        .auth-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, rgba(229, 9, 20, 0.4), rgba(0,0,0,0.8)), url('${pageContext.request.contextPath}/images/banner.png') center/cover;
        }
        
        .auth-card {
            max-width: 450px;
            width: 100%;
        }
    </style>
</head>
<body>

    <div class="auth-container p-3">
        <div class="glass-panel auth-card shadow-lg border-0">
            <div class="text-center mb-4">
                <a href="HomeServlet" class="text-decoration-none">
                    <h2 class="fw-bold" style="color: var(--primary-color);"><i class="fa-solid fa-film me-2"></i>MovieSpot</h2>
                </a>
                <p class="text-muted mt-2">Sign in to book your favorite movies</p>
            </div>
            
            <% 
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
            %>
                <div class="alert alert-danger p-2 text-center"><%= errorMessage %></div>
            <% } %>

            <% 
                String successMessage = (String) request.getAttribute("successMessage");
                if (successMessage != null) {
            %>
                <div class="alert alert-success p-2 text-center"><%= successMessage %></div>
            <% } %>

            <form action="LoginServlet" method="post">
                <div class="form-floating mb-3">
                    <input type="email" class="form-control form-control-custom" id="email" name="email" placeholder="name@example.com" required>
                    <label for="email">Email address</label>
                </div>
                
                <div class="form-floating mb-4">
                    <input type="password" class="form-control form-control-custom" id="password" name="password" placeholder="Password" required>
                    <label for="password">Password</label>
                </div>
                
                <button type="submit" class="btn btn-primary-custom w-100 py-3 fs-5 shadow">Sign In</button>
                
                <div class="text-center mt-4">
                    <span class="text-muted">Don't have an account? </span>
                    <a href="register.jsp" style="color: var(--primary-color); text-decoration: none; font-weight: bold;">Register here</a>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const htmlEl = document.documentElement;
        const savedTheme = localStorage.getItem('moviespot-theme') || 'dark';
        htmlEl.setAttribute('data-theme', savedTheme);
        htmlEl.setAttribute('data-bs-theme', savedTheme);
    </script>
</body>
</html>
