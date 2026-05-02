<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seats - MovieSpot</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">
    
    <style>
        .screen-container {
            perspective: 1000px;
            margin-bottom: 50px;
        }

        .screen {
            background: #fff;
            height: 70px;
            width: 100%;
            transform: rotateX(-45deg);
            box-shadow: 0 3px 20px rgba(255, 255, 255, 0.5);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #333;
            font-weight: bold;
            font-size: 20px;
            letter-spacing: 5px;
        }

        .seat-map-wrapper {
            overflow-x: auto;
            padding-bottom: 20px;
        }

        .category-row {
            margin-bottom: 20px;
            border-bottom: 1px dashed var(--border-color);
            padding-bottom: 20px;
            text-align: center;
        }

        .category-title {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .seat-row {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 10px;
            min-width: 500px; /* Force minimum width to enable horizontal scroll on tiny screens */
        }

        .seat-checkbox {
            display: none;
        }

        .seat-label {
            background-color: var(--border-color);
            color: var(--text-main);
            height: 35px;
            width: 45px;
            border-radius: 6px 6px 2px 2px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            transition: all 0.2s;
            border: 2px solid transparent;
        }

        .seat-label:hover {
            transform: scale(1.1);
        }

        .seat-checkbox:checked + .seat-label {
            background-color: var(--primary-color);
            color: #fff;
            border-color: #fff;
            box-shadow: 0 0 10px rgba(255, 51, 102, 0.5);
        }

        .seat-checkbox:disabled + .seat-label {
            background-color: #222;
            color: #555;
            cursor: not-allowed;
            text-decoration: line-through;
        }

        .legend-box {
            width: 20px;
            height: 20px;
            border-radius: 4px;
            display: inline-block;
            margin-right: 8px;
            vertical-align: middle;
        }
        
        .checkout-box {
            position: sticky;
            top: 100px;
        }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg navbar-custom sticky-top">
        <div class="container">
            <a class="navbar-brand" href="HomeServlet"><i class="fa-solid fa-film me-2"></i>MovieSpot</a>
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
    </nav>

    <div class="container my-5">
        <a href="HomeServlet" class="btn btn-outline-secondary mb-4 rounded-pill">
            <i class="fa-solid fa-arrow-left me-2"></i>Back to Home
        </a>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success d-flex align-items-center" role="alert">
                <i class="fa-solid fa-circle-check fs-4 me-3"></i>
                <div>${successMessage}</div>
            </div>
        </c:if>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger d-flex align-items-center" role="alert">
                <i class="fa-solid fa-circle-xmark fs-4 me-3"></i>
                <div>${errorMessage}</div>
            </div>
        </c:if>

        <c:if test="${empty successMessage}">
            <div class="row g-5">
                
                <!-- SEAT MAP (LEFT ON DESKTOP, TOP ON MOBILE) -->
                <div class="col-lg-8">
                    <div class="glass-panel text-center">
                        <h3 class="fw-bold mb-4 border-start border-danger border-4 text-start ps-3">Select Seats</h3>

                        <div class="d-flex justify-content-center gap-4 mb-4 flex-wrap">
                            <div><div class="legend-box" style="background: var(--border-color);"></div><small>Available</small></div>
                            <div><div class="legend-box" style="background: var(--primary-color);"></div><small>Selected</small></div>
                            <div><div class="legend-box" style="background: #222;"></div><small>Booked</small></div>
                        </div>

                        <div class="seat-map-wrapper">
                            <div class="screen-container">
                                <div class="screen">SCREEN</div>
                            </div>

                            <% char rowChar = 'A'; %>
                                
                                <c:forEach var="cat" items="${prices}">
                                    <div class="category-row">
                                        <div class="category-title">${cat.categoryName} - Rs. ${cat.price}</div>

                                        <c:forEach var="r" begin="0" end="1">
                                            <div class="seat-row">

                                                <c:forEach var="c" begin="1" end="8">

                                                    <c:set var="seatId" value="${fn:substring('ABCDEFGHIJKLMNOPQRSTUVWXYZ', rowCharIndex, rowCharIndex+1)}${c}" />

                                                    <c:set var="isBooked" value="false" />
                                                    <c:forEach var="booked" items="${bookedSeats}">
                                                        <c:if test="${booked eq seatId}">
                                                            <c:set var="isBooked" value="true" />
                                                        </c:if>
                                                    </c:forEach>

                                                    <input type="checkbox" class="seat-checkbox"
                                                        id="seat_${seatId}"
                                                        value="${seatId}"
                                                        data-price="${cat.price}"
                                                        onchange="updateTotal()"
                                                        ${isBooked ? 'disabled' : ''}>

                                                    <label class="seat-label" for="seat_${seatId}">
                                                        ${seatId}
                                                    </label>

                                                </c:forEach>

                                            </div>

                                            <c:set var="rowCharIndex" value="${rowCharIndex + 1}" />
                                        </c:forEach>

                                    </div>
                                </c:forEach>
                        </div>
                    </div>
                </div>

                <!-- CHECKOUT BOX (RIGHT ON DESKTOP, BOTTOM ON MOBILE) -->
                <div class="col-lg-4">
                    <form action="SeatSelectionServlet" method="POST" id="bookingForm">
                        <input type="hidden" name="showId" value="${showId}">
                        <input type="hidden" name="totalAmount" id="totalAmountInput" value="0">
                        <input type="hidden" name="selectedSeats" id="selectedSeatsInput" value="">
                        <input type="hidden" name="categoryId" value="${not empty prices ? prices[0].categoryId : 0}">
                        <input type="hidden" name="razorpay_payment_id" id="razorpay_payment_id" value="">
                        
                    <div class="glass-panel checkout-box">
                        <h4 class="fw-bold mb-4 border-bottom pb-3 border-secondary">Booking Summary</h4>
                        
                        <div class="mb-3">
                            <label class="form-label text-muted">Name</label>
                            <input type="text" name="name" class="form-control form-control-custom" required value="${sessionScope.user.name}" readonly>
                        </div>
                        
                        <div class="mb-4">
                            <label class="form-label text-muted">Email</label>
                            <input type="email" name="email" class="form-control form-control-custom" required value="${sessionScope.user.email}" readonly>
                        </div>

                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Selected Seats</span>
                            <span class="fw-bold" id="seatsDisplay">None</span>
                        </div>
                        
                        <div class="d-flex justify-content-between mb-4 mt-3 pt-3 border-top border-secondary">
                            <span class="fs-5">Total Amount</span>
                            <span class="fs-4 fw-bold" style="color: var(--primary-color);">Rs. <span id="priceDisplay">0.00</span></span>
                        </div>
                        
                        <button type="button" class="btn btn-primary-custom w-100 py-3 fs-5 shadow" id="bookBtn" disabled onclick="openRazorpay()">
                            <i class="fa-solid fa-credit-card me-2"></i>Pay & Book Tickets
                        </button>
                        
                        </form> <!-- END FORM -->
                    </div>
                </div>

            </div>
        </c:if>
    </div>

    <!-- FOOTER -->
    <footer class="footer">
        <div class="container text-center">
            <p class="mb-0">© 2026 MovieSpot. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <script>
        function openRazorpay() {
            var totalAmountStr = document.getElementById('totalAmountInput').value;
            var totalAmount = parseFloat(totalAmountStr);
            
            if (totalAmount <= 0) {
                alert("Please select at least one seat to proceed with payment.");
                return;
            }

            // Razorpay accepts amount in subunits (paise for INR)
            var amountInPaise = Math.round(totalAmount * 100);

            var options = {
                "key": "rzp_test_SjMKdK2yaaqlp8", // Test Key provided by user
                "amount": amountInPaise,
                "currency": "INR",
                "name": "MovieSpot",
                "description": "Movie Ticket Booking",
                "image": "https://cdn-icons-png.flaticon.com/512/860/860335.png", // Generic movie icon
                "handler": function (response) {
                    // This function is called after successful payment
                    document.getElementById('razorpay_payment_id').value = response.razorpay_payment_id;
                    
                    // Submit the booking form
                    document.getElementById('bookingForm').submit();
                },
                "prefill": {
                    "name": document.querySelector('input[name="name"]').value,
                    "email": document.querySelector('input[name="email"]').value
                },
                "theme": {
                    "color": "#ff3366" // Matching your primary-color from CSS
                }
            };
            
            var rzp1 = new Razorpay(options);
            
            rzp1.on('payment.failed', function (response){
                alert("Payment Failed! Reason: " + response.error.description);
            });
            
            rzp1.open();
        }

        function updateTotal() {
            var checkboxes = document.querySelectorAll('.seat-checkbox:checked');
            var total = 0;
            var seats = [];
            
            checkboxes.forEach(function(cb) {
                total += parseFloat(cb.getAttribute('data-price'));
                seats.push(cb.value);
            });
            
            document.getElementById('priceDisplay').innerText = total.toFixed(2);
            document.getElementById('totalAmountInput').value = total.toFixed(2);
            
            document.getElementById('seatsDisplay').innerText = seats.length > 0 ? seats.join(', ') : 'None';
            document.getElementById('selectedSeatsInput').value = seats.join(',');
            
            document.getElementById('bookBtn').disabled = seats.length === 0;
        }

        // Theme Script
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
