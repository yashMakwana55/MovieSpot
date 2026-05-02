package DBlogic;

import java.util.*;
import model.Theater;
import java.sql.*;

public class TheaterDB 
{
    // =========================
    // GET ALL THEATERS
    // =========================
    public List<Theater> getTheaters()
    {
        List<Theater> list = new ArrayList<>();
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM theater"))
        {
            ResultSet rs = ps.executeQuery();
            
            while(rs.next())
            {
                Theater t = new Theater();
                
                t.setTheaterId(rs.getInt("theater_id"));
                t.setTheaterName(rs.getString("theater_name"));
                t.setCityId(rs.getInt("city_id"));
                
                list.add(t);
            }
        }
        catch(SQLException e)
        {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        return list;
    }
    
    // =========================
    // GET THEATER BY CITY ID
    // =========================
    public List<Theater> getTheaterByCityId(int id)
    {
        List<Theater> list = new ArrayList<>();
        
        String query = "select * from theater where city_id = ?";
        
        try(Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(query)){
            ps.setInt(1, id);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next())
            {
                Theater t = new Theater();
                
                t.setTheaterId(rs.getInt("theater_id"));
                t.setTheaterName(rs.getString("theater_name"));
                t.setCityId(rs.getInt("city_id"));
                
                list.add(t);
            }
        }catch(SQLException e){
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }
    
    // =========================
    // INSERT THEATER
    // =========================
    public boolean addTheater(Theater t)
    {
        boolean status = false;
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO theater (theater_name, city_id) VALUES (?, ?)"))
        {
            ps.setString(1, t.getTheaterName());
            ps.setInt(2, t.getCityId());
            
            int rows = ps.executeUpdate();
            if(rows > 0)
            {
                status = true;
            }
        }
        catch(SQLException e)
        {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        return status;
    }

    // =========================
    // UPDATE THEATER
    // =========================
    public boolean updateTheater(Theater t)
    {
        boolean status = false;
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE theater SET theater_name=?, city_id=? WHERE theater_id=?"))
        {
            ps.setString(1, t.getTheaterName());
            ps.setInt(2, t.getCityId());
            ps.setInt(3, t.getTheaterId());
            
            int rows = ps.executeUpdate();
            if(rows > 0)
            {
                status = true;
            }
        }
        catch(SQLException e)
        {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        return status;
    }

    // =========================
    // DELETE THEATER
    // =========================
    public boolean deleteTheater(int theaterId)
    {
        boolean status = false;
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM theater WHERE theater_id=?"))
        {
            ps.setInt(1, theaterId);
            
            int rows = ps.executeUpdate();
            if(rows > 0)
            {
                status = true;
            }
        }
        catch(SQLException e)
        {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        return status;
    }
}