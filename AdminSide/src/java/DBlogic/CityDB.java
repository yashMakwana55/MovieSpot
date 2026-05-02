package DBlogic;

import java.util.*;
import model.City;
import java.sql.*;

public class CityDB 
{
    //Add city
    public boolean addCity(City m)
    {
        boolean status = false ;
        String query = "insert into city(city_name) values (?)";
        
        try(Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, m.getCityName());
            
            int row = ps.executeUpdate();
            status = row>0;
        }catch(SQLException e){
            System.out.print("Error :"+e.getMessage());
            e.printStackTrace();
        }
        return status;
    }
    
    // View all cities
    public List<City> getAllCities() {
        List<City> list = new ArrayList<>();
        String query = "SELECT * FROM city";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                City c = new City();
                c.setCityId(rs.getInt("city_id"));
                c.setCityName(rs.getString("city_name"));
                list.add(c);
            }

        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }
    
    // Get single city by ID
    public City getCityById(int id) {
        City c = null;
        String query = "SELECT * FROM city WHERE city_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                c = new City();
                c.setCityId(rs.getInt("city_id"));
                c.setCityName(rs.getString("city_name"));
            }

        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }

        return c;
    }
    
    // Update city
    public boolean updateCity(City c) {
        boolean status = false;
        String query = "UPDATE city SET city_name = ? WHERE city_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, c.getCityName());
            ps.setInt(2, c.getCityId());

            int row = ps.executeUpdate();
            status = row > 0;

        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
    
    // Delete city
    public boolean deleteCity(int id) {
        boolean status = false;
        String query = "DELETE FROM city WHERE city_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, id);

            int row = ps.executeUpdate();
            status = row > 0;

        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
}
