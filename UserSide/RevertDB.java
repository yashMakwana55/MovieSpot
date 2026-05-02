import java.sql.*;

public class RevertDB {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/moviespot", "root", "");
             Statement stmt = con.createStatement()) {
            
            stmt.execute("SET FOREIGN_KEY_CHECKS = 0;");
            
            System.out.println("Clearing mock records...");
            stmt.executeUpdate("DELETE FROM booked_seats;");
            stmt.executeUpdate("DELETE FROM booking;");
            stmt.executeUpdate("DELETE FROM showtime;");
            stmt.executeUpdate("DELETE FROM screen;");
            stmt.executeUpdate("DELETE FROM theater;");
            stmt.executeUpdate("DELETE FROM city;");
            stmt.executeUpdate("DELETE FROM movieshow;");
            
            System.out.println("Restoring previous state...");
            
            // 1. City: Morbi
            PreparedStatement psCity = con.prepareStatement("INSERT INTO city (city_name) VALUES (?)", Statement.RETURN_GENERATED_KEYS);
            psCity.setString(1, "Morbi");
            psCity.executeUpdate();
            ResultSet rsCity = psCity.getGeneratedKeys();
            rsCity.next();
            int cityId = rsCity.getInt(1);
            
            // 2. Theater: Morbi Cinema
            PreparedStatement psTheater = con.prepareStatement("INSERT INTO theater (theater_name, city_id) VALUES (?, ?)", Statement.RETURN_GENERATED_KEYS);
            psTheater.setString(1, "Morbi Cinema");
            psTheater.setInt(2, cityId);
            psTheater.executeUpdate();
            ResultSet rsTheater = psTheater.getGeneratedKeys();
            rsTheater.next();
            int theaterId = rsTheater.getInt(1);
            
            // 3. Screen: Screen 1
            PreparedStatement psScreen = con.prepareStatement("INSERT INTO screen (screen_number, theater_id, status) VALUES (?, ?, ?)", Statement.RETURN_GENERATED_KEYS);
            psScreen.setInt(1, 1);
            psScreen.setInt(2, theaterId);
            psScreen.setString(3, "Active");
            psScreen.executeUpdate();
            ResultSet rsScreen = psScreen.getGeneratedKeys();
            rsScreen.next();
            int screenId = rsScreen.getInt(1);
            
            // 4. Movies: Dhurandhar & Bhooth Bangla
            PreparedStatement psMovie = con.prepareStatement("INSERT INTO movieshow (MovieName, Director, Category, Language, Description, Poster, trailer_url) VALUES (?, ?, ?, ?, ?, ?, ?)", Statement.RETURN_GENERATED_KEYS);
            
            // Movie 1
            psMovie.setString(1, "Dhurandhar- The Revenge");
            psMovie.setString(2, "Unknown");
            psMovie.setString(3, "Action");
            psMovie.setString(4, "Gujarati");
            psMovie.setString(5, "An epic revenge story.");
            psMovie.setString(6, "1775755348534_Dhurandhar-_The_Revenge_poster.jpg");
            psMovie.setString(7, "https://www.youtube.com/embed/dQw4w9WgXcQ");
            psMovie.executeUpdate();
            ResultSet rsM1 = psMovie.getGeneratedKeys();
            rsM1.next();
            int m1Id = rsM1.getInt(1);
            
            // Movie 2
            psMovie.setString(1, "Bhooth Bangla");
            psMovie.setString(2, "Unknown");
            psMovie.setString(3, "Horror");
            psMovie.setString(4, "Hindi");
            psMovie.setString(5, "A scary horror movie.");
            psMovie.setString(6, "1776459606547_Bhooth Bangla movie cast poster.jpg");
            psMovie.setString(7, "https://www.youtube.com/embed/dQw4w9WgXcQ");
            psMovie.executeUpdate();
            ResultSet rsM2 = psMovie.getGeneratedKeys();
            rsM2.next();
            int m2Id = rsM2.getInt(1);
            
            // 5. Showtimes
            PreparedStatement psShowtime = con.prepareStatement("INSERT INTO showtime (movie_id, show_date, start_time, end_time, screen_id, status) VALUES (?, ?, ?, ?, ?, ?)");
            psShowtime.setInt(1, m1Id);
            psShowtime.setString(2, "2026-05-01");
            psShowtime.setString(3, "10:00:00");
            psShowtime.setString(4, "13:00:00");
            psShowtime.setInt(5, screenId);
            psShowtime.setInt(6, 1);
            psShowtime.executeUpdate();
            
            psShowtime.setInt(1, m2Id);
            psShowtime.setString(2, "2026-05-01");
            psShowtime.setString(3, "14:00:00");
            psShowtime.setString(4, "17:00:00");
            psShowtime.setInt(5, screenId);
            psShowtime.setInt(6, 1);
            psShowtime.executeUpdate();
            
            stmt.execute("SET FOREIGN_KEY_CHECKS = 1;");
            System.out.println("Restoration completed successfully!");
        }
    }
}
