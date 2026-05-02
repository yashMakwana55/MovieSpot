package Controller;

import DBLogic.BookingDB;
import Model.User;
import Model.UserBooking;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class TicketServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int bookingId = Integer.parseInt(idStr);
            BookingDB bookingDB = new BookingDB();
            UserBooking ticket = bookingDB.getTicketDetails(bookingId, user.getUserId());
            
            if (ticket != null) {
                request.setAttribute("ticket", ticket);
                request.getRequestDispatcher("ticket.jsp").forward(request, response);
                return;
            }
        }
        
        response.sendRedirect("MyBookingsServlet");
    }
}
