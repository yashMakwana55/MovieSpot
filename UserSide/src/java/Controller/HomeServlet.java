package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import Model.*;
import DBLogic.*;
import java.util.*;

public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        MovieDB m = new MovieDB();
        
        CityDB c = new CityDB();
        
        List<City> cities = c.getAllCities();
        request.setAttribute("cities", cities);
        
        List<Movie> list = new ArrayList<>();
        int selectedCityId = -1;
        
        String cityIdParam = request.getParameter("cityId");
        if (cityIdParam != null && !cityIdParam.isEmpty()) {
            try {
                selectedCityId = Integer.parseInt(cityIdParam);
            } catch (NumberFormatException e) {
                // Ignore and use default
            }
        }
        
        if (selectedCityId == -1 && !cities.isEmpty()) {
            selectedCityId = cities.get(0).getCityId();
        }
        
        if (selectedCityId != -1) {
            list = m.getMoviesByCity(selectedCityId);
        } else {
            list = m.getAllMovie();
        }
        
        request.setAttribute("selectedCityId", selectedCityId);
        request.setAttribute("movies", list);
        
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
