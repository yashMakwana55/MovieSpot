package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import DBlogic.MovieDB;
import model.Movie;
import java.util.*;

public class MovieServlet extends HttpServlet {

    MovieDB mv = new MovieDB();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Movie> m = mv.getAllMovie();
        request.setAttribute("movies", m);
        request.getRequestDispatcher("ManageMovies.jsp").forward(request, response);
    }
}
