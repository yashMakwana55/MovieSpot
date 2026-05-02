package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.*;
import DBlogic.TheaterDB;
import com.google.gson.Gson;
import java.io.PrintWriter;
import model.Theater;

public class GetTheaterByCityServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        TheaterDB t = new TheaterDB();
        
        String id = request.getParameter("city_id");
        
        List<Theater> theaters = t.getTheaterByCityId(Integer.parseInt(id));
        
        response.setContentType("application/json");

        PrintWriter out = response.getWriter();
        out.print(new Gson().toJson(theaters));        
    }
}
