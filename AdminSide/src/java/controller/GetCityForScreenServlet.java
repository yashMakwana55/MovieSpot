package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.City;
import DBlogic.CityDB;
import java.util.*;

public class GetCityForScreenServlet extends HttpServlet {

    @Override   
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CityDB ct = new CityDB();

        // 1. Fetch cities
        List<City> cities = ct.getAllCities();
        request.setAttribute("cities", cities);

        // 2. Get messages from URL
        String error = request.getParameter("error");
        String success = request.getParameter("success");

        if (error != null) {
            request.setAttribute("error", error);
        }

        if (success != null) {
            request.setAttribute("success", success);
        }

        // 3. Forward to JSP
        request.getRequestDispatcher("ManageScreen.jsp").forward(request, response);
    }
}