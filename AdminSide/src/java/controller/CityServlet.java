package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.City;
import DBlogic.CityDB;

public class CityServlet extends HttpServlet {

    CityDB c = new CityDB();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String cityName = request.getParameter("cityName");

        if ("add".equals(action)) {

            City ct = new City();
            ct.setCityName(cityName);

            c.addCity(ct);

        } else if ("update".equals(action)) {

            int cityId = Integer.parseInt(request.getParameter("cityId"));

            City ct = new City();
            ct.setCityId(cityId);
            ct.setCityName(cityName);

            c.updateCity(ct);
        }

        response.sendRedirect("ViewCity");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));
            c.deleteCity(id);
        }

        response.sendRedirect("ViewCity");
    }
}