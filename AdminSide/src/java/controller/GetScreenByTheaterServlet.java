package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Screen;
import DBlogic.ScreenDB;
import com.google.gson.Gson;
import java.io.PrintWriter;
import java.util.*;

public class GetScreenByTheaterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ScreenDB sc = new ScreenDB();

        String theaterId = request.getParameter("theaterId");

        if (theaterId == null || theaterId.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing theaterId");
            return;
        }

        int tId;
        try {
            tId = Integer.parseInt(theaterId);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid theaterId");
            return;
        }

        List<Screen> screens = sc.getScreenByTheater(tId);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try (PrintWriter out = response.getWriter()) {
            out.print(new Gson().toJson(screens));
        }
    }
}
