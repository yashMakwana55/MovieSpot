package DBLogic;

import java.sql.*;
import java.util.*;
import Model.Movie;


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

    //get single movie by id
    public Movie getMovieById(int movieId) {
        Movie m = null;
        String query = "select * from movieshow where movie_id = ?";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            
            if(rs.next())
            {
                m = new Movie();
                m.setId(rs.getInt("movie_id"));
                m.setMovieName(rs.getString("MovieName"));
                m.setDirector(rs.getString("Director"));
                m.setCategory(rs.getString("Category"));
                m.setLanguage(rs.getString("Language"));
                m.setDescription(rs.getString("Description"));
                m.setPoster(rs.getString("Poster"));
                m.setTrailerUrl(rs.getString("trailer_url"));
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return m;
    }

    // search movies by name and city
    public List<Movie> searchMovies(String keyword, int cityId) {
        List<Movie> movies = new ArrayList<>();
        String query = "";
        
        if (cityId > 0) {
            query = "SELECT DISTINCT m.* FROM movieshow m " +
                    "JOIN showtime s ON m.movie_id = s.movie_id " +
                    "JOIN screen sc ON s.screen_id = sc.screen_id " +
                    "JOIN theater t ON sc.theater_id = t.theater_id " +
                    "WHERE lower(m.MovieName) like lower(?) AND t.city_id = ? AND s.status = 1";
        } else {
            query = "select * from movieshow where lower(MovieName) like lower(?)";
        }
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, "%" + keyword + "%");
            if (cityId > 0) {
                ps.setInt(2, cityId);
            }
            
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
                movies.add(m);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return movies;
    }

    // get movies by city id
    public List<Movie> getMoviesByCity(int cityId) {
        List<Movie> movies = new ArrayList<>();
        String query = "SELECT DISTINCT m.* FROM movieshow m " +
                       "JOIN showtime s ON m.movie_id = s.movie_id " +
                       "JOIN screen sc ON s.screen_id = sc.screen_id " +
                       "JOIN theater t ON sc.theater_id = t.theater_id " +
                       "WHERE t.city_id = ? AND s.status = 1";
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setInt(1, cityId);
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
                movies.add(m);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return movies;
    }
}
