package DBLogic;

import Model.ShowtimeDisplay;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ShowtimeDB {

    public List<ShowtimeDisplay> getShowtimes(int movieId, int cityId) {
        List<ShowtimeDisplay> showtimes = new ArrayList<>();
        
        String query = "SELECT s.Show_id, s.show_date, s.start_time, s.end_time, t.theater_name, sc.screen_number " +
                       "FROM showtime s " +
                       "JOIN screen sc ON s.screen_id = sc.screen_id " +
                       "JOIN theater t ON sc.theater_id = t.theater_id " +
                       "WHERE s.movie_id = ? AND t.city_id = ? AND s.status = 1 " +
                       "ORDER BY t.theater_name, s.show_date, s.start_time";
                       
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setInt(1, movieId);
            ps.setInt(2, cityId);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()) {
                ShowtimeDisplay sd = new ShowtimeDisplay();
                sd.setShowId(rs.getInt("Show_id"));
                sd.setTheaterName(rs.getString("theater_name"));
                sd.setScreenNumber(rs.getInt("screen_number"));
                sd.setShowDate(rs.getString("show_date"));
                sd.setStartTime(rs.getString("start_time"));
                sd.setEndTime(rs.getString("end_time"));
                
                showtimes.add(sd);
            }
            
        } catch(Exception e) {
            e.printStackTrace();
        }
        
        return showtimes;
    }
}
