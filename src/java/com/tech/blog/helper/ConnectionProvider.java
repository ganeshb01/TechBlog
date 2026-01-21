package com.tech.blog.helper;
import java.sql.*;
public class ConnectionProvider {
    private static Connection conn ; 
    public static Connection getConnection()
    {
        try {
           if(conn == null )
           {
                // driver load 
            Class.forName("com.mysql.jdbc.Driver");
            //create a connection 
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/techblog" , "root" , "Success@24");
            
           }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return conn ; 
    }
}
