package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ShowTime;
import DBlogic.ShowTimeDB;

public class AddShowTimeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. Get parameters
            String movieId = request.getParameter("movie_id");
            String screenId = request.getParameter("screen_id");
            String showDate = request.getParameter("show_date");
            String startTime = request.getParameter("start_time");
            String endTime = request.getParameter("end_time");
            String statusParam = request.getParameter("status");

            // 2. Validation (basic)
            if (movieId == null || screenId == null || showDate == null ||
                startTime == null || endTime == null) {

                response.sendRedirect("GetMovieForShowTimeServlet?error=missing");
                return;
            }

            // 3. Convert types
            ShowTime s = new ShowTime();

            s.setMovieId(Integer.parseInt(movieId));
            s.setScreenId(Integer.parseInt(screenId));

            // Date
            java.util.Date utilDate = java.sql.Date.valueOf(showDate);
            s.setShowDate(utilDate);

            // Time
            s.setStartTime(java.sql.Time.valueOf(startTime + ":00"));
            s.setEndTime(java.sql.Time.valueOf(endTime + ":00"));

            // Status
            s.setStatus("1".equals(statusParam));

            // 4. Call DB
            ShowTimeDB db = new ShowTimeDB();
            boolean result = db.addShowTime(s);

            // 5. Redirect with message
            if (result) {
                response.sendRedirect("GetMovieForShowTimeServlet?message=added");
            } else {
                response.sendRedirect("GetMovieForShowTimeServlet?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("GetMovieForShowTimeServlet?error=server");
        }
    }
}
