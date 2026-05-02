import java.sql.*;

public class CheckBinLog {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/moviespot", "root", "")) {
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SHOW VARIABLES LIKE 'log_bin'");
            if (rs.next()) {
                System.out.println("log_bin is: " + rs.getString("Value"));
            }
        }
    }
}
