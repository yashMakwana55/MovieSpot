package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DBlogic.MovieDB;

public class DeleteMovie extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        MovieDB m = new MovieDB();
        
        String id = request.getParameter("id");
        
        if(id != null && !id.isEmpty())
        {
            m.deleteMovie(Integer.parseInt(id));
        }
        response.sendRedirect("MovieServlet");
    }
}
