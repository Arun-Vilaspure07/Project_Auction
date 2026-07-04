/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package db;

import java.sql.*;

/**
 *
 * @author David-Pc
 */
public class DB 
{
    public Connection Con()
    {
        Connection con=null;
        try 
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con=DriverManager.getConnection("jdbc:mysql://localhost/Project_Feature_Bugs","root","root123");
        }
        catch (ClassNotFoundException | SQLException e) 
        { 
            System.out.println(e);
        }
        return con;
    }

    public Connection Connect() {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }
}
