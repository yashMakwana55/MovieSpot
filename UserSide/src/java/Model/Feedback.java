package Model;

public class Feedback {
    private int id;
    private String name;
    private String email;
    private int rating;
    private String feedbackMessage;

    public Feedback() {
    }

    public Feedback(int id, String name, String email, int rating, String feedbackMessage) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.rating = rating;
        this.feedbackMessage = feedbackMessage;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getFeedbackMessage() {
        return feedbackMessage;
    }

    public void setFeedbackMessage(String feedbackMessage) {
        this.feedbackMessage = feedbackMessage;
    }
}
