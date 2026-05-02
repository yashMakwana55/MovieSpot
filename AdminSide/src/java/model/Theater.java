package model;

public class Theater 
{
    private int theaterId , cityId;
    private String theaterName;
    
    public int getTheaterId(){ return theaterId; }
    public void setTheaterId(int id){ this.theaterId = id; }
    
    public int getCityId(){ return cityId; }
    public void setCityId(int id){ this.cityId = id; }
    
    public String getTheaterName(){ return theaterName; }
    public void setTheaterName(String name){ this.theaterName = name; }
    
}
