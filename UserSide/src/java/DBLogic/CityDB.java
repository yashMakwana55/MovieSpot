package DBLogic;

import java.util.*;
import Model.City;
import java.sql.*;

public class CityDB 
{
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
    
    
}
