package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.*;
import DBlogic.*;
import java.util.*;

public class GetMovieForShowTimeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Screens
        ScreenDB s = new ScreenDB();
        List<Screen> list = s.getScreensWithTheater();
        request.setAttribute("screens", list);

        // Movies
        MovieDB m = new MovieDB();
        List<Movie> movies = m.getAllMovie();
        request.setAttribute("movies", movies);

        // ✅ Handle messages
        String message = request.getParameter("message");
        String error = request.getParameter("error");

        if (message != null) {
            request.setAttribute("message", message);
        }

        if (error != null) {
            request.setAttribute("error", error);
        }

        request.getRequestDispatcher("ManageShowTime.jsp").forward(request, response);
    }
}
