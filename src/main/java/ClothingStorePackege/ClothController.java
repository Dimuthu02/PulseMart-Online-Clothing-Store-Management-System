package ClothingStorePackege;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ClothController {

	//connect DB
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs=null;
	
	
	//insert data function
	public static boolean insertdata(String name, String brand,String price,String discription,String imagePath)
	
	{
		boolean isSuccess=false;
		
		
		try {
			//db connection call
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			
			//sql insert query
			String sql="insert into product values(0,'"+name+"','"+brand+"','"+price+"','"+discription+"','"+imagePath+"')";
			//sql query insert
			
			int rs=stmt.executeUpdate(sql);
			if(rs>0)
			{
				isSuccess=true;
				
			}
			else
			{
				isSuccess=false;
			}
		}
			catch(Exception e)
			{
				e.printStackTrace();
			}
			return isSuccess;
		}
	//create array list
	//get by id
	
	public static List<ClothModel> getById(String Id) {
	    int convertedID = Integer.parseInt(Id);
	    ArrayList<ClothModel> cloth = new ArrayList<>();

	    try {
	    	//DBConnection
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();

	        Connection connection = DBConnection.getConnection();
            PreparedStatement ps = connection.prepareStatement("SELECT * FROM product");
	        
	        // Corrected SQL query
	        String sql = "select * from product where id = '" + convertedID + "'";
	        rs = stmt.executeQuery(sql);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            int id = rs.getInt(1);
	            String name = rs.getString(2);
	            String brand = rs.getString(3);
	            String price = rs.getString(4);
	            String discription = rs.getString(5);
	            String imagePath = rs.getString(6);

	            //pass the value  model class
	            ClothModel bk = new ClothModel(id, name, brand, price, discription, imagePath);
	            cloth.add(bk);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return cloth;
	}
	
	
	public static List<ClothModel> getAllCloth()
	{
		ArrayList <ClothModel> cloths=new ArrayList<>(); 
		
		try
		{
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql="select * from product";
			
			rs=stmt.executeQuery(sql);
			
			while(rs.next())
			{
				int id1=rs.getInt(1);
				String name=rs.getString(2);
				String brand=rs.getString(3);
				String price=rs.getString(4);
				String discription=rs.getString(5);
				String imagePath=rs.getString(6);
				
				ClothModel bk=new ClothModel(id1,name,brand,price,discription,imagePath);
				cloths.add(bk);
				
				
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return cloths;
	}
	

	
	//update controller
	public static boolean updatedata(String id,String name,String brand,String price,String discription,String imagePath)
	{
		try
		{
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql="update product set name='"+name+"',brand='"+brand+"',price='"+price+"',discription='"+discription+"',imagePath='"+imagePath+"'"
		
		+"where id='"+id+"'";
		int rs=stmt.executeUpdate(sql);
		
		if(rs>0)
		{
			isSuccess=true;
		}
		else
		{
			isSuccess=false;
		}
		
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//delete data
	public static boolean deletedata(String id) {
	    if (id == null || id.trim().isEmpty()) {
	        System.out.println("Error: clothId is missing.");
	        return false;
	    }

	    int convID;
	    try {
	        convID = Integer.parseInt(id);
	    } catch (NumberFormatException e) {
	        System.out.println("Error: Invalid ID format - " + id);
	        return false;
	    }

	    try {
	        // DB Connection
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        String sql = "DELETE FROM product WHERE id=" + convID;
	        int rs = stmt.executeUpdate(sql);
	        isSuccess = rs > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return isSuccess;
	}
}
