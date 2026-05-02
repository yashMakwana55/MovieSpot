package Controller;

import DBLogic.BookingDB;
import DBLogic.PriceDB;
import Model.CategoryPrice;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class SeatSelectionServlet extends HttpServlet {

    BookingDB bookingDB = new BookingDB();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            session.setAttribute("redirectUrl", "SeatSelectionServlet?showId=" + request.getParameter("showId"));
            response.sendRedirect("login.jsp");
            return;
        }
            
        String showIdStr = request.getParameter("showId");
        int showId = 0;
        
        try {
            if (showIdStr != null && !showIdStr.isEmpty()) {
                showId = Integer.parseInt(showIdStr);
            }
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
        
        if (showId > 0) {
            PriceDB priceDB = new PriceDB();
            List<CategoryPrice> prices = priceDB.getPricesByShowId(showId);
            
            BookingDB bookingDB = new BookingDB();
            List<String> bookedSeats = bookingDB.getBookedSeats(showId);
            
            request.setAttribute("showId", showId);
            request.setAttribute("prices", prices);
            request.setAttribute("bookedSeats", bookedSeats);
            request.getRequestDispatcher("seat_selection.jsp").forward(request, response);
        } else {
            response.sendRedirect("HomeServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
            
        int showId = Integer.parseInt(request.getParameter("showId"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        String selectedSeatsStr = request.getParameter("selectedSeats"); // e.g. "A1,A2,B1"
        int categoryId = Integer.parseInt(request.getParameter("categoryId")); // Primary category for transaction

        String[] selectedSeats = null;
        if (selectedSeatsStr != null && !selectedSeatsStr.trim().isEmpty()) {
            selectedSeats = selectedSeatsStr.split(",");
        }
        
        Model.User user = (Model.User) session.getAttribute("user");
        int userId = user.getUserId();

        String paymentId = request.getParameter("razorpay_payment_id");
        if (paymentId == null || paymentId.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Booking Failed! Invalid or missing Payment ID. Please complete the payment.");
        } else {
            BookingDB bookingDB = new BookingDB();
            boolean success = bookingDB.bookSeats(userId, showId, name, email, totalAmount, selectedSeats, categoryId);
            
            if (success) {
                request.setAttribute("successMessage", "Booking Successful! Your seats are reserved. Payment ID: " + paymentId);
            } else {
                request.setAttribute("errorMessage", "Booking Failed! Please try again.");
            }
        }
        
        // Reload page data
        PriceDB priceDB = new PriceDB();
        List<CategoryPrice> prices = priceDB.getPricesByShowId(showId);
        List<String> bookedSeats = bookingDB.getBookedSeats(showId);
        
        request.setAttribute("showId", showId);
        request.setAttribute("prices", prices);
        request.setAttribute("bookedSeats", bookedSeats);
        
        request.getRequestDispatcher("seat_selection.jsp").forward(request, response);
    }
}
