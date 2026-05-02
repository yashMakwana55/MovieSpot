package Controller;

import DBLogic.CityDB;
import DBLogic.FeedbackDB;
import Model.City;
import Model.Feedback;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FeedbackServlet extends HttpServlet {

    private void loadCities(HttpServletRequest request) {
        CityDB c = new CityDB();
        List<City> cities = c.getAllCities();
        request.setAttribute("cities", cities);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadCities(request);
        request.getRequestDispatcher("feedback.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String ratingStr = request.getParameter("rating");
        String feedbackMessage = request.getParameter("feedbackMessage");
        
        int rating = 0;
        try {
            rating = Integer.parseInt(ratingStr);
        } catch (NumberFormatException e) {
            rating = 5; // Default if parsing fails
        }
        
        Feedback feedback = new Feedback(0, name, email, rating, feedbackMessage);
        FeedbackDB feedbackDB = new FeedbackDB();
        
        boolean isAdded = feedbackDB.addFeedback(feedback);
        
        if (isAdded) {
            request.setAttribute("successMessage", "Thank you for your valuable feedback!");
        } else {
            request.setAttribute("errorMessage", "Sorry, something went wrong. Please try again.");
        }
        
        loadCities(request);
        request.getRequestDispatcher("feedback.jsp").forward(request, response);
    }
}
