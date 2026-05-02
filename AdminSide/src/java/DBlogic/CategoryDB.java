package DBlogic;

import java.util.*;
import model.Category;
import java.sql.*;

public class CategoryDB 
{
    //Get Category
    public List<Category> GetAllCategory()
    {
        List<Category> list = new ArrayList<>();
        
        try(Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("select * from seat_category order by category_id")){
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                
                Category c = new Category();
                
                c.setCategoryId(rs.getInt("category_id"));
                c.setCategoryName(rs.getString("category_name"));
                
                list.add(c);
            }
        }catch(SQLException e){
            System.out.print("Error :"+e.getMessage());
            e.printStackTrace();
        }
        
        return list;
    }
    
    // Add Category
    public boolean addCategory(Category c) 
    {
        boolean status = false;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "INSERT INTO seat_category(category_name) VALUES(?)")) {

            ps.setString(1, c.getCategoryName());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
            }

        } catch (SQLException e) {
            System.out.println("Add Error: " + e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
    
    // Update Category
    public boolean updateCategory(Category c) 
    {
        boolean status = false;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE seat_category SET category_name=? WHERE category_id=?")) {

            ps.setString(1, c.getCategoryName());
            ps.setInt(2, c.getCategoryId());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
            }

        } catch (SQLException e) {
            System.out.println("Update Error: " + e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
    
    // Delete Category
    public boolean deleteCategory(int id) 
    {
        boolean status = false;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "DELETE FROM seat_category WHERE category_id=?")) {

            ps.setInt(1, id);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
            }

        } catch (SQLException e) {
            System.out.println("Delete Error: " + e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
}
