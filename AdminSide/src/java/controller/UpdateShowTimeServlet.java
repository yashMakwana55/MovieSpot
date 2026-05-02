package controller;

import java.io.IOException;
import java.sql.Time;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import model.ShowTime;
import DBlogic.ShowTimeDB;

public class UpdateShowTimeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ShowTimeDB db = new ShowTimeDB();

        String action = request.getParameter("action");

        // ================= DELETE =================
        if ("delete".equals(action)) {

            int showId = Integer.parseInt(request.getParameter("showTimeId"));

            boolean result = db.deleteShowTime(showId);

            if (result) {
                response.sendRedirect("GetShowTimeServlet?message=Deleted Successfully");
            } else {
                response.sendRedirect("GetShowTimeServlet?error=Delete Failed");
            }
        }

        // ================= UPDATE =================
        else if ("update".equals(action)) {

            try {
                ShowTime s = new ShowTime();

                // ✔ IDs
                s.setShowId(Integer.parseInt(request.getParameter("showId")));
                s.setScreenId(Integer.parseInt(request.getParameter("screen_id")));

                // (optional) movie_id if needed
                // s.setMovieId(Integer.parseInt(request.getParameter("movie_id")));

                // ✔ Date
                String dateStr = request.getParameter("showDate");
                Date utilDate = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);
                s.setShowDate(utilDate);

                // ✔ Time
                s.setStartTime(Time.valueOf(request.getParameter("startTime") + ":00"));
                s.setEndTime(Time.valueOf(request.getParameter("endTime") + ":00"));

                // ✔ Status (BOOLEAN FIX)
                String statusParam = request.getParameter("status");
                boolean status = statusParam.equals("1") || statusParam.equalsIgnoreCase("true");
                s.setStatus(status);

                // ✔ Update DB
                boolean result = db.updateShowTime(s);

                if (result) {
                    response.sendRedirect("GetShowTimeServlet?message=Updated Successfully");
                } else {
                    response.sendRedirect("GetShowTimeServlet?error=Update Failed");
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("GetShowTimeServlet?error=Invalid Data");
            }
        }
    }
}