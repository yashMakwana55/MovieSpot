<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Ticket - MovieSpot</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        body {
            background-color: #f0f2f5;
            font-family: 'Courier New', Courier, monospace; /* Cinema ticket vibe */
        }

        .ticket-wrapper {
            max-width: 800px;
            margin: 50px auto;
        }

        .ticket {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            display: flex;
            overflow: hidden;
            position: relative;
        }

        /* Perforated edge effect */
        .ticket::before, .ticket::after {
            content: '';
            position: absolute;
            top: 50%;
            width: 40px;
            height: 40px;
            background-color: #f0f2f5;
            border-radius: 50%;
            transform: translateY(-50%);
            box-shadow: inset 0 0 10px rgba(0,0,0,0.1);
            z-index: 2;
        }
        
        .ticket::before { left: -20px; }
        .ticket::after { right: -20px; }

        .ticket-left {
            flex: 2;
            padding: 40px;
            border-right: 2px dashed #ddd;
            background: linear-gradient(to right, #fff, #fafafa);
        }

        .ticket-right {
            flex: 1;
            padding: 40px;
            background-color: #e50914; /* Brand color */
            color: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }

        .brand-logo {
            font-size: 24px;
            font-weight: bold;
            color: #e50914;
            font-family: Arial, sans-serif;
            margin-bottom: 20px;
        }

        .movie-title {
            font-size: 32px;
            font-weight: bold;
            color: #333;
            margin-bottom: 5px;
            text-transform: uppercase;
        }

        .theater-info {
            font-size: 16px;
            color: #777;
            margin-bottom: 30px;
        }

        .ticket-details {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 30px;
        }

        .detail-item {
            flex: 1;
            min-width: 100px;
        }

        .detail-label {
            font-size: 12px;
            color: #999;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }

        .detail-value {
            font-size: 18px;
            font-weight: bold;
            color: #222;
        }

        .seats-highlight {
            background: #ffebee;
            color: #e50914;
            padding: 10px;
            border-radius: 8px;
            font-size: 20px;
            text-align: center;
            margin-bottom: 20px;
            border: 1px solid #ffcdd2;
        }

        .barcode {
            margin-top: auto;
            text-align: center;
            letter-spacing: 5px;
            font-size: 40px;
            font-weight: normal;
        }

        .action-buttons {
            text-align: center;
            margin-top: 30px;
        }

        /* Hide buttons and styling tweaks during print */
        @media print {
            body {
                background: none;
                margin: 0;
            }
            .action-buttons {
                display: none !important;
            }
            .ticket-wrapper {
                margin: 0;
                box-shadow: none;
            }
            .ticket {
                box-shadow: none;
                border: 1px solid #ccc;
            }
            .ticket-right {
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
        }
    </style>
</head>
<body>

    <div class="ticket-wrapper">
        <div class="action-buttons mb-4">
            <a href="MyBookingsServlet" class="btn btn-outline-secondary me-2"><i class="fa-solid fa-arrow-left me-2"></i>Back to Bookings</a>
            <button onclick="window.print()" class="btn btn-danger"><i class="fa-solid fa-download me-2"></i>Download Ticket (PDF)</button>
        </div>

        <div class="ticket">
            <!-- Left Side: Details -->
            <div class="ticket-left">
                <div class="brand-logo"><i class="fa-solid fa-film me-2"></i>MovieSpot</div>
                
                <div class="movie-title">${ticket.movieName}</div>
                <div class="theater-info"><i class="fa-solid fa-location-dot me-2"></i>${ticket.theaterName}</div>
                
                <div class="seats-highlight">
                    <span style="font-size: 14px; text-transform: uppercase; color: #888;">Seats</span><br>
                    <strong>${ticket.seats}</strong>
                </div>

                <div class="ticket-details">
                    <div class="detail-item">
                        <div class="detail-label">Date</div>
                        <div class="detail-value">${ticket.showDate}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Time</div>
                        <div class="detail-value">${ticket.startTime}</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Screen</div>
                        <div class="detail-value">${ticket.screenNumber}</div>
                    </div>
                </div>

                <div style="font-size: 12px; color: #aaa;">Booking ID: #${ticket.bookingId} | Paid: Rs. ${ticket.totalAmount}</div>
            </div>

            <!-- Right Side: Stub & Barcode -->
            <div class="ticket-right">
                <div style="font-size: 14px; opacity: 0.8; margin-bottom: 10px;">ADMIT ONE</div>
                <h3 style="margin-bottom: 20px;">Screen ${ticket.screenNumber}</h3>
                <div class="barcode">||||||| | |||| |</div>
                <div style="font-size: 12px; margin-top: 10px;">${ticket.bookingId}-${ticket.screenNumber}</div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
