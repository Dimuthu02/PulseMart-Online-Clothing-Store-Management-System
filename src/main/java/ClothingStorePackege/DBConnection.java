package ClothingStorePackege;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	
	private static String url="jdbc:mysql://127.0.0.1:3306/eshopping_db";
	private static String user="root";
	private static String pass="osh1234";
	private static Connection con;
	
	//  get a connection to the database
	public static Connection getConnection ()
	{
		try 
		{
			Class.forName("com.mysql.jdbc.Driver");
			con=DriverManager.getConnection(url,user,pass);
		}
		catch(Exception e)
		{
		
			// Print message if database connection fails
			System.out.println("DataBase not Connected !");
		}
		return con;
	}
}
