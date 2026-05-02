package DBlogic;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.ShowCategoryPrice;

public class ShowCategoryPriceDB {
    
    // Get all records
    public List<ShowCategoryPrice> getAllShowCategoryPrices() {
        List<ShowCategoryPrice> list = new ArrayList<>();
        String sql = "SELECT scp.id, scp.show_id, scp.category_id, scp.price, " +
                     "st.show_date, st.start_time, " +
                     "m.MovieName, sc.screen_number, t.theater_name, c.category_name " +
                     "FROM show_category_price scp " +
                     "JOIN showtime st ON scp.show_id = st.show_id " +
                     "JOIN movieshow m ON st.movie_id = m.movie_id " +
                     "JOIN screen sc ON st.screen_id = sc.screen_id " +
                     "JOIN theater t ON sc.theater_id = t.theater_id " +
                     "JOIN seat_category c ON scp.category_id = c.category_id " +
                     "ORDER BY scp.id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ShowCategoryPrice scp = new ShowCategoryPrice();
                scp.setId(rs.getInt("id"));
                scp.setShowId(rs.getInt("show_id"));
                scp.setCategoryId(rs.getInt("category_id"));
                scp.setPrice(rs.getDouble("price"));
                scp.setShowDate(rs.getDate("show_date"));
                scp.setStartTime(rs.getTime("start_time"));
                scp.setMovieName(rs.getString("MovieName"));
                scp.setScreenNumber(rs.getInt("screen_number"));
                scp.setTheaterName(rs.getString("theater_name"));
                scp.setCategoryName(rs.getString("category_name"));
                
                list.add(scp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Add new price
    public boolean addShowCategoryPrice(ShowCategoryPrice scp) {
        boolean status = false;
        String sql = "INSERT INTO show_category_price (show_id, category_id, price) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, scp.getShowId());
            ps.setInt(2, scp.getCategoryId());
            ps.setDouble(3, scp.getPrice());

            status = ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return status;
    }

    // Update price
    public boolean updateShowCategoryPrice(ShowCategoryPrice scp) {
        boolean status = false;
        String sql = "UPDATE show_category_price SET show_id=?, category_id=?, price=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, scp.getShowId());
            ps.setInt(2, scp.getCategoryId());
            ps.setDouble(3, scp.getPrice());
            ps.setInt(4, scp.getId());

            status = ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return status;
    }

    // Delete price
    public boolean deleteShowCategoryPrice(int id) {
        boolean status = false;
        String sql = "DELETE FROM show_category_price WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            status = ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return status;
    }
}
