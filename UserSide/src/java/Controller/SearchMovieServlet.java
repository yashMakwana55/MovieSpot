package Controller;

import DBLogic.MovieDB;
import Model.Movie;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SearchMovieServlet", urlPatterns = {"/SearchMovieServlet"})
public class SearchMovieServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String keyword = request.getParameter("keyword");
            if (keyword == null || keyword.trim().isEmpty()) {
                out.print("[]");
                return;
            }

            int cityId = -1;
            String cityIdStr = request.getParameter("cityId");
            if (cityIdStr != null && !cityIdStr.trim().isEmpty()) {
                try {
                    cityId = Integer.parseInt(cityIdStr);
                } catch (NumberFormatException e) {
                    // Ignore and use default -1
                }
            }

            MovieDB mdb = new MovieDB();
            List<Movie> movies = mdb.searchMovies(keyword.trim(), cityId);
            
            // Build JSON manually
            StringBuilder json = new StringBuilder("[");
            for (int i = 0; i < movies.size(); i++) {
                Movie m = movies.get(i);
                json.append("{");
                json.append("\"id\":").append(m.getId()).append(",");
                // Escape quotes in strings just in case
                json.append("\"movieName\":\"").append(m.getMovieName().replace("\"", "\\\"")).append("\",");
                json.append("\"category\":\"").append(m.getCategory().replace("\"", "\\\"")).append("\",");
                json.append("\"language\":\"").append(m.getLanguage().replace("\"", "\\\"")).append("\",");
                json.append("\"poster\":\"").append(m.getPoster().replace("\"", "\\\"")).append("\"");
                json.append("}");
                if (i < movies.size() - 1) {
                    json.append(",");
                }
            }
            json.append("]");
            
            out.print(json.toString());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
