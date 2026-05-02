package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.Theater;
import DBlogic.TheaterDB;

public class TheaterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        TheaterDB db = new TheaterDB();

        if ("add".equals(action)) {

            Theater t = new Theater();
            t.setTheaterName(request.getParameter("theaterName"));
            t.setCityId(Integer.parseInt(request.getParameter("cityId")));

            db.addTheater(t);

        } else if ("update".equals(action)) {

            Theater t = new Theater();
            t.setTheaterId(Integer.parseInt(request.getParameter("theaterId")));
            t.setTheaterName(request.getParameter("theaterName"));
            t.setCityId(Integer.parseInt(request.getParameter("cityId")));

            db.updateTheater(t);

        } else if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("theaterId"));
            db.deleteTheater(id);
        }

        response.sendRedirect("GetCitiesForTheaterServlet");
    }
}