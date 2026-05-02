package model;

public class Screen 
{
    private int screen_id , screen_number , theater_id;
    private String status , theater_name;
    
    public int getScreenId(){ return screen_id; }
    public void setScreenId(int id){ this.screen_id = id; }
    
    public int getTheaterId(){ return theater_id; }
    public void setTheaterId(int id){ this.theater_id = id; }
    
    public int getScreenNumber(){ return screen_number; }
    public void setScreenNumber(int number){ this.screen_number = number; }
    
    public String getStatus(){ return status; }
    public void setStatus(String status){ this.status = status; }
    
    public String getTheaterName(){ return theater_name; }
    public void setTheaterName(String name){ this.theater_name = name; }
}
