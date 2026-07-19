package za.ac.tut.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConfig {
    // CHANGE THIS IP to your Database PC 3 IP address
    private static final String DB_HOST = "10.241.16.21";
    //private static final String DB_HOST = "localhost";
    private static final String DB_PORT = "3306";
    
    private static final String DB_NAME = "ConnectHubDB";
    private static final String DB_URL = "jdbc:mysql://" + DB_HOST + ":" + DB_PORT + "/" + DB_NAME + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
            + ""
            + "";
    private static final String DB_USER = "connect_user";
    //private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "admin123";
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Driver not found. Make sure mysql-connector jar is in GlassFish lib folder");
            e.printStackTrace();
            throw new SQLException("Driver not found");
        }
    }
}