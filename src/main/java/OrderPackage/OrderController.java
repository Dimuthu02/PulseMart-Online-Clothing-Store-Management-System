package OrderPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderController {
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt =null;
	private static ResultSet rs = null;
	
	//Insert Data Function
		public static boolean insertdata(String product_name, String shipping_name, String shipping_address, String quantity, String total_amount) {
			
			boolean isSuccess = false;
			try {
				//DM Connection Call
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL Query
				String sql = "INSERT INTO orders VALUES (0, ?, ?, ?, ?, ?)";
				PreparedStatement ps = con.prepareStatement(sql);
				ps.setString(1, product_name);
				ps.setString(2, shipping_name);
				ps.setString(3, shipping_address);
				ps.setString(4, quantity);
				ps.setString(5, total_amount);
	String sql1 = "INSERT INTO orders VALUES (0, '"+product_name+"', '"+shipping_name+"', '"+shipping_address+"', '"+quantity+"','"+total_amount+"')";

                int rs = stmt.executeUpdate(sql1);
				if(rs >0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
			}
				catch(Exception e) {
					e.printStackTrace();
				}
				return isSuccess;

		}
		
	public static List<OrderModel> getById (String Id){
		
		int convertedId = Integer.parseInt(Id);
		
		ArrayList <OrderModel> order = new ArrayList<>();
		
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "select * from orders where id '"+convertedId+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id =rs.getInt(1);
				String product_name = rs.getString(2);
				String shipping_name = rs.getString(3);
				String shipping_address = rs.getString(4);
				String quantity = rs.getString(5);
				String total_amount = rs.getString(6);
				
				OrderModel od = new OrderModel(id,product_name,shipping_name,shipping_address,quantity,total_amount);
				order.add(od);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return order;
	}
	
	//GetAll Data
	public static List<OrderModel> getAllOrder (){
		
		ArrayList <OrderModel> order1 = new ArrayList<>();
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "select * from orders";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id =rs.getInt(1);
				String product_name = rs.getString(2);
				String shipping_name = rs.getString(3);
				String shipping_address = rs.getString(4);
				String quantity = rs.getString(5);
				String total_amount = rs.getString(6);
				
				OrderModel od = new OrderModel(id,product_name,shipping_name,shipping_address,quantity,total_amount);
				order1.add(od);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return order1;
		
	}
	public static boolean updatedata(String id, String product_name, String shipping_name, String shipping_address, String quantity, String total_amount) {
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "UPDATE orders SET  product_name='" + product_name + "', shipping_name='" + shipping_name + "', shipping_address='" + shipping_address + "', quantity='" + quantity + "',  total_amount='" + total_amount + "' "   // <--- Notice the space at the end
		             +"WHERE id='" + id + "'";

			
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//Delete data
	public static boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			String sql ="delete from orders where id='"+convID+"'";
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
}
