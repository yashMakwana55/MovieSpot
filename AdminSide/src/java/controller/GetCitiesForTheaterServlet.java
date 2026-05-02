package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.*;
import model.*;
import DBlogic.*;

public class GetCitiesForTheaterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CityDB c = new CityDB();
        
        List<City> city = c.getAllCities();
        request.setAttribute("cities", city);
        
        TheaterDB t = new TheaterDB();
        
        List<Theater> theater = t.getTheaters();
        request.setAttribute("theaters", theater);
        
        request.getRequestDispatcher("ManageTheater.jsp").forward(request, response);
    }
}
