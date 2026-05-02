package DBlogic;

import java.sql.*;
import model.Login;

public class LoginDB 
{
    public boolean checklogin(Login l)
    {
        boolean statu = false;
        
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from adminlogin where username = ? and password = ?")){
                
                ps.setString(1, l.getEmail());
                ps.setString(2, l.getPassword());
                
                ResultSet rs = ps.executeQuery();
                
                if(rs.next()){
                    statu = true;
                }
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return statu;
    }
}
