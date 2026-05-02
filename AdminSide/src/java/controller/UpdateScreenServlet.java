package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import DBlogic.ScreenDB;
import model.Screen;

public class UpdateScreenServlet extends HttpServlet {

    ScreenDB db = new ScreenDB();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action.equals("update")) {

            int id = Integer.parseInt(request.getParameter("screenId"));
            int number = Integer.parseInt(request.getParameter("screenNumber"));
            int theaterId = Integer.parseInt(request.getParameter("theaterId"));
            String status = request.getParameter("status");

            Screen s = new Screen();
            s.setScreenId(id);
            s.setScreenNumber(number);
            s.setTheaterId(theaterId);
            s.setStatus(status);

            db.updateScreen(s);

        } else if (action.equals("delete")) {

            int id = Integer.parseInt(request.getParameter("screenId"));
            db.deleteScreen(id);
        }

        // 🔁 Redirect after action
        response.sendRedirect("ViewScreenServlet");
    }
}