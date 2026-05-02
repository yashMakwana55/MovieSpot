package DBlogic;

import java.sql.*;
import java.util.*;
import model.Movie;

public class MovieDB 
{
    //get movie list
    public List<Movie> getAllMovie()
    {
        List<Movie> movie = new ArrayList<>();
        
        String query = "select * from movieshow";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next())
            {
                Movie m = new Movie();
                
                m.setId(rs.getInt("movie_id"));
                m.setMovieName(rs.getString("MovieName"));
                m.setDirector(rs.getString("Director"));
                m.setCategory(rs.getString("Category"));
                m.setLanguage(rs.getString("Language"));
                m.setDescription(rs.getString("Description"));
                m.setPoster(rs.getString("Poster"));
                m.setTrailerUrl(rs.getString("trailer_url"));
                
                movie.add(m);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return movie;
    }
    
    //Add Movie 
    public boolean addMovie(Movie m) 
    {
        boolean status = false;

        String query = "INSERT INTO movieshow (movieName, director, category, language, description, poster, trailer_url) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, m.getMovieName());
            ps.setString(2, m.getDirector());
            ps.setString(3, m.getCategory());
            ps.setString(4, m.getLanguage());
            ps.setString(5, m.getDescription());
            ps.setString(6, m.getPoster());
            ps.setString(7, m.getTrailerUrl());

            int rows = ps.executeUpdate();
            status = rows > 0;

            System.out.println("Inserted rows: " + rows);

        } catch (SQLException e) {
            System.out.println("Error inserting movie:"+e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
    
    // Update Movie
    public boolean updateMovie(Movie m, boolean isPosterUpdated) 
    {
        boolean status = false;

        String query;

        if (isPosterUpdated) {
            query = "UPDATE movieshow SET movieName=?, director=?, category=?, language=?, description=?, poster=?, trailer_url=? WHERE movie_id=?";
        } else {
            query = "UPDATE movieshow SET movieName=?, director=?, category=?, language=?, description=?, trailer_url=? WHERE movie_id=?";
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, m.getMovieName());
            ps.setString(2, m.getDirector());
            ps.setString(3, m.getCategory());
            ps.setString(4, m.getLanguage());
            ps.setString(5, m.getDescription());

            if (isPosterUpdated) {
                ps.setString(6, m.getPoster());
                ps.setString(7, m.getTrailerUrl());
                ps.setInt(8, m.getId());
            } else {
                ps.setString(6, m.getTrailerUrl());
                ps.setInt(7, m.getId());
            }

            int rows = ps.executeUpdate();
            status = rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    //Remove Movie
    public boolean deleteMovie(int id)
    {
        boolean status = false;
        
        String query = "delete from movieshow where movie_id=?";
        
        try(Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setInt(1, id);
            
            int row = ps.executeUpdate();
            
            status = row>0;
            
        }catch(Exception e){
            System.out.print("Error :"+e.getMessage());
            e.printStackTrace();
        }
        return status;
    }
}
