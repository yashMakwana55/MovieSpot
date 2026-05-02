import java.sql.*;

public class PopulateDB {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/moviespot", "root", "");
             Statement stmt = con.createStatement()) {
            
            System.out.println("Disabling foreign key checks...");
            stmt.execute("SET FOREIGN_KEY_CHECKS = 0;");
            
            System.out.println("Deleting old records...");
            stmt.executeUpdate("DELETE FROM booked_seats;");
            stmt.executeUpdate("DELETE FROM booking;");
            stmt.executeUpdate("DELETE FROM showtime;");
            stmt.executeUpdate("DELETE FROM screen;");
            stmt.executeUpdate("DELETE FROM theater;");
            stmt.executeUpdate("DELETE FROM city;");
            stmt.executeUpdate("DELETE FROM movieshow;");
            
            // Insert Cities
            System.out.println("Inserting Cities...");
            String[] cities = {"Ahmedabad", "Surat", "Vadodara", "Rajkot", "Gandhinagar"};
            PreparedStatement psCity = con.prepareStatement("INSERT INTO city (city_name) VALUES (?)", Statement.RETURN_GENERATED_KEYS);
            PreparedStatement psTheater = con.prepareStatement("INSERT INTO theater (theater_name, city_id) VALUES (?, ?)", Statement.RETURN_GENERATED_KEYS);
            PreparedStatement psScreen = con.prepareStatement("INSERT INTO screen (screen_number, theater_id, status) VALUES (?, ?, ?)", Statement.RETURN_GENERATED_KEYS);
            
            String[][] theaters = {
                {"PVR Acropolis", "Cinepolis AlphaOne", "Mukta A2"}, // Ahmedabad
                {"Inox VR Mall", "PVR Rahul Raj", "Cinemax"}, // Surat
                {"Inox Inorbit", "PVR Eva Mall"}, // Vadodara
                {"Inox Reliance Mall", "Cosmoplex"}, // Rajkot
                {"City Pulse", "Inox R-World"} // Gandhinagar
            };
            
            for (int i = 0; i < cities.length; i++) {
                psCity.setString(1, cities[i]);
                psCity.executeUpdate();
                ResultSet rsCity = psCity.getGeneratedKeys();
                rsCity.next();
                int cityId = rsCity.getInt(1);
                
                // Insert Theaters
                for (String tName : theaters[i]) {
                    psTheater.setString(1, tName);
                    psTheater.setInt(2, cityId);
                    psTheater.executeUpdate();
                    ResultSet rsTheater = psTheater.getGeneratedKeys();
                    rsTheater.next();
                    int theaterId = rsTheater.getInt(1);
                    
                    // Insert Screens (2 or 3)
                    int numScreens = (int)(Math.random() * 2) + 2; // 2 or 3 screens
                    for (int s = 1; s <= numScreens; s++) {
                        psScreen.setInt(1, s);
                        psScreen.setInt(2, theaterId);
                        psScreen.setString(3, "Active");
                        psScreen.executeUpdate();
                    }
                }
            }
            
            System.out.println("Inserting Movies...");
            String[][] movies = {
                {"Kalki 2898 AD", "Nag Ashwin", "Action", "Hindi, Telugu", "A modern sci-fi epic blending mythology and futurism.", "default.png", "https://www.youtube.com/embed/y1_jW5Siv6A"},
                {"Stree 2", "Amar Kaushik", "Comedy", "Hindi", "The horror-comedy sequel where Stree returns to haunt the town.", "default.png", "https://www.youtube.com/embed/KVnheXqwONs"},
                {"Pushpa 2: The Rule", "Sukumar", "Action", "Hindi, Telugu", "The clash between Pushpa and Shekhawat intensifies.", "default.png", "https://www.youtube.com/embed/1kYKQxT2tGE"},
                {"Jawan", "Atlee", "Action", "Hindi", "A high-octane action thriller starring Shah Rukh Khan.", "default.png", "https://www.youtube.com/embed/COv52Qyctws"},
                {"Bhool Bhulaiyaa 3", "Anees Bazmee", "Horror", "Hindi", "Rooh Baba returns for another spooky adventure.", "default.png", "https://www.youtube.com/embed/uNf4lTjW4J4"}
            };
            
            PreparedStatement psMovie = con.prepareStatement("INSERT INTO movieshow (MovieName, Director, Category, Language, Description, Poster, trailer_url) VALUES (?, ?, ?, ?, ?, ?, ?)", Statement.RETURN_GENERATED_KEYS);
            int[] movieIds = new int[5];
            for (int i = 0; i < movies.length; i++) {
                psMovie.setString(1, movies[i][0]);
                psMovie.setString(2, movies[i][1]);
                psMovie.setString(3, movies[i][2]);
                psMovie.setString(4, movies[i][3]);
                psMovie.setString(5, movies[i][4]);
                psMovie.setString(6, movies[i][5]);
                psMovie.setString(7, movies[i][6]);
                psMovie.executeUpdate();
                ResultSet rs = psMovie.getGeneratedKeys();
                rs.next();
                movieIds[i] = rs.getInt(1);
            }
            
            System.out.println("Inserting Showtimes (to link movies to cities)...");
            // Pick a few active screens
            ResultSet rsScreens = stmt.executeQuery("SELECT screen_id FROM screen LIMIT 15");
            PreparedStatement psShowtime = con.prepareStatement("INSERT INTO showtime (movie_id, show_date, start_time, end_time, screen_id, status) VALUES (?, ?, ?, ?, ?, ?)");
            
            int screenIdx = 0;
            while(rsScreens.next()) {
                int screenId = rsScreens.getInt(1);
                // Assign a random movie to this screen
                int movieId = movieIds[screenIdx % 5];
                
                // Show 1
                psShowtime.setInt(1, movieId);
                psShowtime.setString(2, "2026-05-01");
                psShowtime.setString(3, "09:00:00");
                psShowtime.setString(4, "12:00:00");
                psShowtime.setInt(5, screenId);
                psShowtime.setInt(6, 1); // 1 = Active
                psShowtime.executeUpdate();
                
                // Show 2
                psShowtime.setInt(1, movieId);
                psShowtime.setString(2, "2026-05-01");
                psShowtime.setString(3, "13:00:00");
                psShowtime.setString(4, "16:00:00");
                psShowtime.setInt(5, screenId);
                psShowtime.setInt(6, 1);
                psShowtime.executeUpdate();
                
                screenIdx++;
            }
            
            stmt.execute("SET FOREIGN_KEY_CHECKS = 1;");
            System.out.println("Database population completed successfully!");
            
        }
    }
}
