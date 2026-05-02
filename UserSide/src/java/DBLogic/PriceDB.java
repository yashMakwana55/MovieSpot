package DBLogic;

import Model.CategoryPrice;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class PriceDB {

    public List<CategoryPrice> getPricesByShowId(int showId) {
        List<CategoryPrice> prices = new ArrayList<>();
        
        String query = "SELECT sc.category_id, sc.category_name, p.price " +
                       "FROM show_category_price p " +
                       "JOIN seat_category sc ON p.category_id = sc.category_id " +
                       "WHERE p.show_id = ? ORDER BY FIELD(sc.category_name, 'Platinum', 'Gold', 'Silver');";
                       
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setInt(1, showId);
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()) {
                CategoryPrice cp = new CategoryPrice();
                cp.setCategoryId(rs.getInt("category_id"));
                cp.setCategoryName(rs.getString("category_name"));
                cp.setPrice(rs.getDouble("price"));
                prices.add(cp);
            }
            
            // FALLBACK: If Admin side has not populated show_category_price, provide default prices
            // based on the seat categories so that the UI can still render seats and booking works.
            if(prices.isEmpty()) {
                String fallbackQuery = "SELECT category_id, category_name FROM seat_category ORDER BY category_id ASC";
                try(PreparedStatement ps2 = con.prepareStatement(fallbackQuery)) {
                    ResultSet rs2 = ps2.executeQuery();
                    while(rs2.next()) {
                        CategoryPrice cp = new CategoryPrice();
                        cp.setCategoryId(rs2.getInt("category_id"));
                        cp.setCategoryName(rs2.getString("category_name"));
                        
                        // Assigning sensible default prices based on category name
                        String catName = rs2.getString("category_name").toLowerCase();
                        if (catName.contains("vip") || catName.contains("premium") || catName.contains("gold")) {
                            cp.setPrice(350.0);
                        } else if (catName.contains("executive") || catName.contains("silver")) {
                            cp.setPrice(250.0);
                        } else {
                            cp.setPrice(150.0);
                        }
                        prices.add(cp);
                    }
                }
            }
            
        } catch(Exception e) {
            e.printStackTrace();
        }
        
        return prices;
    }
}
