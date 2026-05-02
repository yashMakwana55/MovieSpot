import java.sql.*;

public class GetSchema {
    public static void main(String[] args) throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/moviespot", "root", "")) {
            DatabaseMetaData metaData = con.getMetaData();
            String[] tables = {"city", "theater", "screen", "movieshow", "showtime"};
            for (String table : tables) {
                System.out.println("TABLE: " + table);
                ResultSet columns = metaData.getColumns(null, null, table, null);
                while (columns.next()) {
                    String name = columns.getString("COLUMN_NAME");
                    String type = columns.getString("TYPE_NAME");
                    System.out.println(" - " + name + " (" + type + ")");
                }
            }
        }
    }
}
