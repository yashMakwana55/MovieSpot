package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.*;
import model.*;
import DBlogic.*;

public class GetShowTimeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        ShowTimeDB s = new ShowTimeDB();
        MovieDB mdb = new MovieDB();
        TheaterDB tdb = new TheaterDB();
        ScreenDB sc = new ScreenDB();
        
        List<ShowTime> list = s.getShowTimeWithDetails();
        request.setAttribute("data", list);
        
        String message = request.getParameter("message");
        String error = request.getParameter("error");

        if (message != null) {
            request.setAttribute("message", message);
        }

        if (error != null) {
            request.setAttribute("error", error);
        }
        
        List<Movie> movieList = mdb.getAllMovie();
        List<Theater> theaterList = tdb.getTheaters();
        List<Screen> screen = sc.getAllScreens();

        request.setAttribute("movieList", movieList);
        request.setAttribute("theaterList", theaterList);
        request.setAttribute("screens", screen);
        
        request.getRequestDispatcher("UpdateShowTime.jsp").forward(request, response);
    }
}
