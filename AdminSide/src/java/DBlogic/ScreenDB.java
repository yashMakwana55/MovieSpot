package DBlogic;

import model.Screen;
import java.sql.*;
import java.util.*;

public class ScreenDB 
{
    // ================= ADD SCREEN =================
    public boolean addScreen(Screen s)
    {
        boolean status = false;
        String query = "INSERT INTO screen(screen_number, theater_id, status) VALUES (?, ?, ?)";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){

            ps.setInt(1, s.getScreenNumber());
            ps.setInt(2, s.getTheaterId());
            ps.setString(3, s.getStatus());

            int row = ps.executeUpdate();
            status = row > 0;

        }catch(SQLException e){
            System.out.print("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return status;
    }

    // ================= UPDATE SCREEN =================
    public boolean updateScreen(Screen s)
    {
        boolean status = false;
        String query = "UPDATE screen SET screen_number=?, theater_id=?, status=? WHERE screen_id=?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){

            ps.setInt(1, s.getScreenNumber());
            ps.setInt(2, s.getTheaterId());
            ps.setString(3, s.getStatus());
            ps.setInt(4, s.getScreenId());

            int row = ps.executeUpdate();
            status = row > 0;

        }catch(SQLException e){
            System.out.print("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return status;
    }

    // ================= DELETE SCREEN =================
    public boolean deleteScreen(int id)
    {
        boolean status = false;
        String query = "DELETE FROM screen WHERE screen_id=?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){

            ps.setInt(1, id);

            int row = ps.executeUpdate();
            status = row > 0;

        }catch(SQLException e){
            System.out.print("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return status;
    }

    // ================= GET SINGLE SCREEN =================
    public Screen getScreenById(int id)
    {
        Screen s = null;
        String query = "SELECT * FROM screen WHERE screen_id=?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                s = new Screen();
                s.setScreenId(rs.getInt("screen_id"));
                s.setScreenNumber(rs.getInt("screen_number"));
                s.setTheaterId(rs.getInt("theater_id"));
                s.setStatus(rs.getString("status"));
            }

        }catch(SQLException e){
            System.out.print("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return s;
    }

    // ================= GET ALL SCREENS =================
    public List<Screen> getAllScreens()
    {
        List<Screen> list = new ArrayList<>();
        String query = "SELECT * FROM screen";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery()){

            while(rs.next()){
                Screen s = new Screen();
                s.setScreenId(rs.getInt("screen_id"));
                s.setScreenNumber(rs.getInt("screen_number"));
                s.setTheaterId(rs.getInt("theater_id"));
                s.setStatus(rs.getString("status"));

                list.add(s);
            }

        }catch(SQLException e){
            System.out.print("Error: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    // ================= JOIN (SCREEN + THEATER) =================
    public List<Screen> getScreensWithTheater()
    {
        List<Screen> list = new ArrayList<>();

        String query = "SELECT s.*, t.theater_name FROM screen s " +
                       "JOIN theater t ON s.theater_id = t.theater_id";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery()){

            while(rs.next()){
                Screen s = new Screen();

                s.setScreenId(rs.getInt("screen_id"));
                s.setScreenNumber(rs.getInt("screen_number"));
                s.setTheaterId(rs.getInt("theater_id"));
                s.setStatus(rs.getString("status"));
                s.setTheaterName(rs.getString("theater_name"));

                list.add(s);
            }

        }catch(SQLException e){
            System.out.print("Error: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }
    
    // ================= GET SCREENS BY THEATER =================
    public List<Screen> getScreenByTheater(int id)
    {
        List<Screen> list = new ArrayList<>();
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from screen where theater_id=?")){
            
            ps.setInt(1, id);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                Screen s = new Screen();
                
                s.setScreenId(rs.getInt("screen_id"));
                s.setScreenNumber(rs.getInt("screen_number"));
                s.setTheaterId(rs.getInt("theater_id"));
                s.setStatus(rs.getString("status"));
                
                list.add(s);
            }
        }catch(SQLException e){
            e.printStackTrace();
        }
        return list;
    }
}