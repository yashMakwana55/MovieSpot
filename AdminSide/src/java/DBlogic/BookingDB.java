package DBlogic;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.AdminBooking;

public class BookingDB {
    
    public List<AdminBooking> getAllBookings() {
        List<AdminBooking> list = new ArrayList<>();
        String query = "SELECT b.booking_id, b.customer_name, b.customer_email, m.MovieName, t.theater_name, s.show_date, s.start_time, sc.screen_number, b.total_amount, b.booking_date, " +
                       "GROUP_CONCAT(bs.seat_number SEPARATOR ', ') as seats " +
                       "FROM booking b " +
                       "JOIN showtime s ON b.show_id = s.Show_id " +
                       "JOIN movieshow m ON s.movie_id = m.movie_id " +
                       "JOIN screen sc ON s.screen_id = sc.screen_id " +
                       "JOIN theater t ON sc.theater_id = t.theater_id " +
                       "LEFT JOIN booked_seats bs ON b.booking_id = bs.booking_id " +
                       "GROUP BY b.booking_id " +
                       "ORDER BY b.booking_date DESC";
                       
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)) {
            
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                list.add(new AdminBooking(
                    rs.getInt("booking_id"),
                    rs.getString("customer_name"),
                    rs.getString("customer_email"),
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
}
