package DBlogic;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.HashMap;
import java.util.Map;

public class DashboardDB {
    
    public Map<String, Integer> getDashboardCounts() {
        Map<String, Integer> counts = new HashMap<>();
        
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement()) {
             
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM movieshow");
            if (rs.next()) counts.put("movies", rs.getInt(1));
            
            rs = stmt.executeQuery("SELECT COUNT(*) FROM theater");
            if (rs.next()) counts.put("theaters", rs.getInt(1));
            
            rs = stmt.executeQuery("SELECT COUNT(*) FROM showtime");
            if (rs.next()) counts.put("shows", rs.getInt(1));
            
            rs = stmt.executeQuery("SELECT COUNT(*) FROM booking");
            if (rs.next()) counts.put("bookings", rs.getInt(1));
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return counts;
    }
}
