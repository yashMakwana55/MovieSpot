package DBlogic;

import java.sql.*;
import java.util.*;
import model.ShowTime;

public class ShowTimeDB 
{
    //Get show time
    public List<ShowTime> getShowTime()
    {
        List<ShowTime> list = new ArrayList<>();
        
        try(Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("select * from showtime")){
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next())
            {
                ShowTime s = new ShowTime();
                
                s.setShowId(rs.getInt("show_id"));
                s.setMovieId(rs.getInt("movie_id"));
                s.setShowDate(rs.getDate("show_date"));
                s.setStartTime(rs.getTime("start_time"));
                s.setEndTime(rs.getTime("end_time"));
                s.setScreenId(rs.getInt("screen_id"));
                s.setStatus(rs.getBoolean("status"));
                
                list.add(s);
            }
        }catch(SQLException e){
            System.out.print("Error :"+e.getMessage());
            e.printStackTrace();
        }
        return list;
    }
    
    //Add ShowTime
    public boolean addShowTime(ShowTime s) 
    {
        boolean status = false;

        String sql = "INSERT INTO showtime (movie_id, screen_id, show_date, start_time, end_time, status) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, s.getMovieId());
            ps.setInt(2, s.getScreenId());
            ps.setDate(3, new java.sql.Date(s.getShowDate().getTime()));
            ps.setTime(4, s.getStartTime());
            ps.setTime(5, s.getEndTime());
            ps.setBoolean(6, s.isStatus());

            status = ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }
    
    //Update ShowTime
    public boolean updateShowTime(ShowTime s) 
    {
        boolean status = false;

        String sql = "UPDATE showtime SET screen_id=?, show_date=?, start_time=?, end_time=?, status=? WHERE show_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, s.getScreenId());
            ps.setDate(2, new java.sql.Date(s.getShowDate().getTime()));
            ps.setTime(3, s.getStartTime());
            ps.setTime(4, s.getEndTime());
            ps.setBoolean(5, s.isStatus());
            ps.setInt(6, s.getShowId());

            status = ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }
    
    //Remove ShowTime
    public boolean deleteShowTime(int id) 
    {
        boolean status = false;

        String sql = "DELETE FROM showtime WHERE show_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            status = ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }
    
    //Get ShowTime With Details
    public List<ShowTime> getShowTimeWithDetails() 
    {
        List<ShowTime> list = new ArrayList<>();

        String sql = "SELECT st.*, m.MovieName, m.movie_id, t.theater_id, t.theater_name,sc.* " +
                     "FROM showtime st " +
                     "JOIN movieshow m ON st.movie_id = m.movie_id " +
                     "JOIN screen sc ON st.screen_id = sc.screen_id " +
                     "JOIN theater t ON sc.theater_id = t.theater_id";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ShowTime s = new ShowTime();

                s.setShowId(rs.getInt("show_id"));
                s.setMovieId(rs.getInt("movie_id"));
                s.setScreenId(rs.getInt("screen_id"));
                s.setTheaterId(rs.getInt("theater_id"));
                s.setShowDate(rs.getDate("show_date"));
                s.setStartTime(rs.getTime("start_time"));
                s.setEndTime(rs.getTime("end_time"));
                s.setStatus(rs.getBoolean("status"));

                // Extra fields (for display)
                s.setMovieName(rs.getString("MovieName"));
                s.setTheaterName(rs.getString("theater_name"));
                s.SetScreenNumber(rs.getInt("screen_number"));

                list.add(s);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}
