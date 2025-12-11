package eshopPackage;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnection {
	private static String url="jdbc:mysql://127.0.0.1:3306/eshopping_db";
	private static String user="root";
	private static String pass="osh1234";
	private static Connection con;
	
public static Connection getConnection() {
	try {
		Class.forName("com.mysql.jdbc.Driver");
		con= DriverManager.getConnection(url,user,pass);
	}
	catch(Exception e) {
		System.out.println("Database Noy Found !");
	}
	return con;
}

}
