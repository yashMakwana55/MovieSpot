package controller;

import DBlogic.MovieDB;
import model.Movie;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig
public class AddMovieServlet extends HttpServlet {
    
    MovieDB db = new MovieDB();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException , IOException{
        
        String action = request.getParameter("action");
        
        // ================== DELETE ==================
        if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));
            db.deleteMovie(id);

            response.sendRedirect("MovieServlet");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        
        // ================== COMMON DATA ==================
        String movieName = request.getParameter("movieName");
        String director = request.getParameter("director");
        String category = request.getParameter("category");
        String language = request.getParameter("language");
        String description = request.getParameter("description");

        String trailerUrl = request.getParameter("trailerUrl");
        String embedUrl = convertToEmbedURL(trailerUrl);

        Part filePart = request.getPart("poster");

        String uploadPath = "D:/MovieSpot/uploads/images";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String fileName = null;

        // ================== FILE CHECK ==================
        if (filePart != null && filePart.getSize() > 0) {
            fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
            filePart.write(uploadPath + File.separator + fileName);
        }

        // ================== MODEL ==================
        Movie m = new Movie();
        m.setMovieName(movieName);
        m.setDirector(director);
        m.setCategory(category);
        m.setLanguage(language);
        m.setDescription(description);
        m.setTrailerUrl(embedUrl);

        boolean status = false;

        // ================== ADD ==================
        if ("add".equals(action)) {

            m.setPoster(fileName); // required for add
            status = db.addMovie(m);
        }

        // ================== UPDATE ==================
        else if ("update".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));
            m.setId(id);

            if (fileName != null) {
                // new image uploaded
                m.setPoster(fileName);
                status = db.updateMovie(m, true);
            } else {
                // keep old image
                status = db.updateMovie(m, false);
            }
        }

        // ================== RESPONSE ==================
        if (status) {
            response.sendRedirect("MovieServlet");
        } else {
            response.getWriter().println("Error processing movie");
        }
    }

    // ================== YOUTUBE EMBED ==================
    private String convertToEmbedURL(String url) {
        if (url == null || url.isEmpty()) return "";

        String videoId = "";

        if (url.contains("watch?v=")) {
            videoId = url.split("v=")[1];
            int ampIndex = videoId.indexOf("&");
            if (ampIndex != -1) {
                videoId = videoId.substring(0, ampIndex);
            }
        } else if (url.contains("youtu.be/")) {
            videoId = url.split("youtu.be/")[1];
        }

        return "https://www.youtube.com/embed/" + videoId;
    }
}   