package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Screen;
import DBlogic.ScreenDB;

public class ScreenServlet extends HttpServlet {

        protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException 
        {

            ScreenDB screenDB = new ScreenDB();

            String screennumber = request.getParameter("screen_number");
            String theaterId = request.getParameter("theater_id");
            String status = request.getParameter("status");
            String action = request.getParameter("action");

            if (!"insert".equals(action)) {
                response.sendRedirect("GetCityForScreenServlet?error=Invalid Action");
                return;
            }

            if (theaterId == null || theaterId.isEmpty()) {
                response.sendRedirect("GetCityForScreenServlet?error=Select Theater");
                return;
            }

            if (screennumber == null || screennumber.isEmpty()) {
                response.sendRedirect("GetCityForScreenServlet?error=Enter Screen Number");
                return;
            }

            try {
                Screen s = new Screen();

                s.setTheaterId(Integer.parseInt(theaterId));
                s.setScreenNumber(Integer.parseInt(screennumber));

                if (!"Active".equals(status) && !"Inactive".equals(status)) {
                    status = "Inactive";
                }
                s.setStatus(status);

                boolean result = screenDB.addScreen(s);

                if (result) {
                    response.sendRedirect("GetCityForScreenServlet?success=added");
                } else {
                    response.sendRedirect("GetCityForScreenServlet?error=failed");
                }

            } catch (NumberFormatException e) {
                response.sendRedirect("GetCityForScreenServlet?error=Invalid Input");
            }

        }   
 }
