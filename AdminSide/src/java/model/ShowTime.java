package model;

import java.util.Date;
import java.sql.Time;

public class ShowTime 
{
    private int show_id, movie_id, screen_id, screenNumber, theater_id;  
    private String movie_name, theater_name;
    private Date show_date;
    private Time start_time, end_time;
    private boolean status;

    // Getter & Setter for show_id
    public int getShowId() {
        return show_id;
    }

    public void setShowId(int show_id) {
        this.show_id = show_id;
    }
    
    // movie_id
    public int getMovieId() {
        return movie_id;
    }

    public void setMovieId(int movie_id) {
        this.movie_id = movie_id;
    }

    // screen_id
    public int getScreenId() {
        return screen_id;
    }

    public void setScreenId(int screen_id) {
        this.screen_id = screen_id;
    }
    
    //screen number
    public int getScreenNumber(){
        return screenNumber;
    }
    
    public void SetScreenNumber(int number){
        this.screenNumber = number;
    }

    //theater Id
    public int getTheaterId(){
        return theater_id;
    }
    
    public void setTheaterId(int id){
        this.theater_id = id;
    }
    
    // movie_name
    public String getMovieName() {
        return movie_name;
    }

    public void setMovieName(String movie_name) {
        this.movie_name = movie_name;
    }

    // theater_name
    public String getTheaterName() {
        return theater_name;
    }

    public void setTheaterName(String theater_name) {
        this.theater_name = theater_name;
    }

    // show_date
    public Date getShowDate() {
        return show_date;
    }

    public void setShowDate(Date show_date) {
        this.show_date = show_date;
    }

    // start_time
    public Time getStartTime() {
        return start_time;
    }

    public void setStartTime(Time start_time) {
        this.start_time = start_time;
    }

    // end_time
    public Time getEndTime() {
        return end_time;
    }

    public void setEndTime(Time end_time) {
        this.end_time = end_time;
    }

    // status
    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }
}