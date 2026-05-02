package Controller;

import DBLogic.BookingDB;
import Model.User;
import Model.UserBooking;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class MyBookingsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            session.setAttribute("redirectUrl", "MyBookingsServlet");
            response.sendRedirect("login.jsp");
            return;
        }
        
        BookingDB bookingDB = new BookingDB();
        List<UserBooking> bookings = bookingDB.getUserBookings(user.getUserId());
        
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("my_bookings.jsp").forward(request, response);
    }
}
