package DBLogic;

import Model.Feedback;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class FeedbackDB {
    
    public boolean addFeedback(Feedback feedback) {
        boolean isSuccess = false;
        String query = "INSERT INTO feedback (name, email, rating, feedback_message) VALUES (?, ?, ?, ?)";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
             
            pst.setString(1, feedback.getName());
            pst.setString(2, feedback.getEmail());
            pst.setInt(3, feedback.getRating());
            pst.setString(4, feedback.getFeedbackMessage());
            
            int rowsAffected = pst.executeUpdate();
            if (rowsAffected > 0) {
                isSuccess = true;
            }
            
        } catch (SQLException e) {
            System.out.println("Error adding feedback: " + e.getMessage());
            e.printStackTrace();
        }
        
        return isSuccess;
    }
}
