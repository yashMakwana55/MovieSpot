package DBLogic;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import Model.UserBooking;

public class BookingDB {

    public boolean bookSeats(int userId, int showId, String name, String email, double totalAmount, String[] selectedSeats, int categoryId) {
        boolean isSuccess = false;
        
        String insertBooking = "INSERT INTO booking (user_id, show_id, customer_name, customer_email, total_amount) VALUES (?, ?, ?, ?, ?)";
        String insertSeats = "INSERT INTO booked_seats (booking_id, show_id, seat_number, category_id) VALUES (?, ?, ?, ?)";
        
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); // Transaction start
            
            // 1. Insert Booking
            PreparedStatement psBooking = con.prepareStatement(insertBooking, Statement.RETURN_GENERATED_KEYS);
            psBooking.setInt(1, userId);
            psBooking.setInt(2, showId);
            psBooking.setString(3, name);
            psBooking.setString(4, email);
            psBooking.setDouble(5, totalAmount);
            psBooking.executeUpdate();
            
            ResultSet rs = psBooking.getGeneratedKeys();
            int bookingId = 0;
            if(rs.next()) {
                bookingId = rs.getInt(1);
            }
            
            // 2. Insert Booked Seats
            if(bookingId > 0 && selectedSeats != null) {
                PreparedStatement psSeats = con.prepareStatement(insertSeats);
                for(String seat : selectedSeats) {
                    psSeats.setInt(1, bookingId);
                    psSeats.setInt(2, showId);
                    psSeats.setString(3, seat);
                    psSeats.setInt(4, categoryId); // Assuming all selected seats in one transaction belong to one category for simplicity
                    psSeats.addBatch();
                }
                psSeats.executeBatch();
            }
            
            con.commit(); // Transaction commit
            isSuccess = true;
            
        } catch(Exception e) {
            e.printStackTrace();
            try { if(con != null) con.rollback(); } catch(Exception ex) {}
        } finally {
            try { if(con != null) con.setAutoCommit(true); } catch(Exception ex) {}
        }
        
        return isSuccess;
    }

    public List<String> getBookedSeats(int showId) {
        List<String> bookedSeats = new ArrayList<>();
        String query = "SELECT seat_number FROM booked_seats WHERE show_id = ?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, showId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                bookedSeats.add(rs.getString("seat_number"));
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return bookedSeats;
    }

    public List<UserBooking> getUserBookings(int userId) {
        List<UserBooking> list = new ArrayList<>();
        String query = "SELECT b.booking_id, m.MovieName, t.theater_name, s.show_date, s.start_time, sc.screen_number, b.total_amount, b.booking_date, " +
                       "GROUP_CONCAT(bs.seat_number SEPARATOR ', ') as seats " +
                       "FROM booking b " +
                       "JOIN showtime s ON b.show_id = s.Show_id " +
                       "JOIN movieshow m ON s.movie_id = m.movie_id " +
                       "JOIN screen sc ON s.screen_id = sc.screen_id " +
                       "JOIN theater t ON sc.theater_id = t.theater_id " +
                       "LEFT JOIN booked_seats bs ON b.booking_id = bs.booking_id " +
                       "WHERE b.user_id = ? " +
                       "GROUP BY b.booking_id " +
                       "ORDER BY b.booking_date DESC";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                list.add(new UserBooking(
                    rs.getInt("booking_id"),
                    rs.getString("MovieName"),
                    rs.getString("theater_name"),
                    rs.getString("show_date"),
                    rs.getString("start_time"),
                    rs.getInt("screen_number"),
                    rs.getDouble("total_amount"),
                    rs.getString("booking_date"),
                    rs.getString("seats")
                ));
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public UserBooking getTicketDetails(int bookingId, int userId) {
        UserBooking ticket = null;
        String query = "SELECT b.booking_id, m.MovieName, t.theater_name, s.show_date, s.start_time, sc.screen_number, b.total_amount, b.booking_date, " +
                       "GROUP_CONCAT(bs.seat_number SEPARATOR ', ') as seats " +
                       "FROM booking b " +
                       "JOIN showtime s ON b.show_id = s.Show_id " +
                       "JOIN movieshow m ON s.movie_id = m.movie_id " +
                       "JOIN screen sc ON s.screen_id = sc.screen_id " +
                       "JOIN theater t ON sc.theater_id = t.theater_id " +
                       "LEFT JOIN booked_seats bs ON b.booking_id = bs.booking_id " +
                       "WHERE b.booking_id = ? AND b.user_id = ? " +
                       "GROUP BY b.booking_id";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, bookingId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                ticket = new UserBooking(
                    rs.getInt("booking_id"),
                    rs.getString("MovieName"),
                    rs.getString("theater_name"),
                    rs.getString("show_date"),
                    rs.getString("start_time"),
                    rs.getInt("screen_number"),
                    rs.getDouble("total_amount"),
                    rs.getString("booking_date"),
                    rs.getString("seats")
                );
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return ticket;
    }
}
