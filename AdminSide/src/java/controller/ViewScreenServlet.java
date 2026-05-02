package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.*;
import DBlogic.*;
import java.util.*;

public class ViewScreenServlet extends HttpServlet {

    ScreenDB sc = new ScreenDB();
    CityDB ct = new CityDB();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Screen> list = sc.getScreensWithTheater();
        request.setAttribute("screens", list);
        
        List<City> city = ct.getAllCities();
        request.setAttribute("cities", city);
        
        request.getRequestDispatcher("UpdateScreen.jsp").forward(request, response);
    }
}
