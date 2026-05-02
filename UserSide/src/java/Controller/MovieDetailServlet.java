package Controller;

import DBLogic.CityDB;
import DBLogic.MovieDB;
import DBLogic.ShowtimeDB;
import Model.City;
import Model.Movie;
import Model.ShowtimeDisplay;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class MovieDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        String movieIdStr = request.getParameter("movieId");
        String cityIdStr = request.getParameter("cityId");
        
        int movieId = 0;
        int cityId = 0;
        
        try {
            if (movieIdStr != null) movieId = Integer.parseInt(movieIdStr);
            if (cityIdStr != null) cityId = Integer.parseInt(cityIdStr);
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }
        
        // Load Navbar Cities
        CityDB cDB = new CityDB();
        List<City> cities = cDB.getAllCities();
        request.setAttribute("cities", cities);
        
        // Fetch Movie Details
        MovieDB mDB = new MovieDB();
        Movie movie = mDB.getMovieById(movieId);
        request.setAttribute("movie", movie);
        
        // Fetch Showtimes
        if (movie != null && cityId > 0) {
            ShowtimeDB sDB = new ShowtimeDB();
            List<ShowtimeDisplay> showtimes = sDB.getShowtimes(movieId, cityId);
            request.setAttribute("showtimes", showtimes);
            request.setAttribute("selectedCityId", cityId);
        }
        
        request.getRequestDispatcher("movie_detail.jsp").forward(request, response);
    }
}
