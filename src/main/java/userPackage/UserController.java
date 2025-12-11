package userPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UserController {

	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;

	// Insert data
	public static boolean insertdata(String name, String email, String mobile, String password, String gender,
			String role) {
		boolean isSuccess = false;
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "INSERT INTO users (name, email, mobile, password, gender, role) VALUES ('" + name + "', '"
					+ email + "', '" + mobile + "', '" + password + "', '" + gender + "', '" + role + "')";
			int rs = stmt.executeUpdate(sql);
			if (rs > 0) {
				isSuccess = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Check if email exists
	public static boolean checkEmailExists(String email) {
		boolean exists = false;
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String query = "SELECT * FROM users WHERE email = '" + email + "'";
			rs = stmt.executeQuery(query);
			if (rs.next()) {
				exists = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return exists;
	}

	// Login validation
	public static List<UserModel> loginValidate(String email, String password) {
		List<UserModel> user = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "SELECT * FROM users WHERE email = '" + email + "' AND password = '" + password + "'";
			rs = stmt.executeQuery(sql);

			if (rs.next()) {
				user.add(mapResultSetToUserModel(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return user;
	}

	// Get profile by ID
	public static List<UserModel> UserProfile(String id) {
		int convertID = Integer.parseInt(id);
		List<UserModel> user = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "SELECT * FROM users WHERE id = '" + convertID + "'";
			rs = stmt.executeQuery(sql);
			if (rs.next()) {
				user.add(mapResultSetToUserModel(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return user;
	}

	// Get user by ID
	public static List<UserModel> getById(String id) {
		int convertID = Integer.parseInt(id);
		List<UserModel> user = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "SELECT * FROM users WHERE id = '" + convertID + "'";
			rs = stmt.executeQuery(sql);
			while (rs.next()) {
				user.add(mapResultSetToUserModel(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return user;
	}

	// Update user profile
	public static boolean updateprofile(String id, String name, String email, String mobile, String password,
			String gender, String role, int heightCm, int chestCm, int waistCm, String addressLine, String city,
			String postalCode) {
		boolean isSuccess = false;
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();

			String sql = "UPDATE users SET " + "name='" + name + "', " + "email='" + email + "', " + "mobile='" + mobile
					+ "', " + "password='" + password + "', " + "gender='" + gender + "', " + "role='" + role + "', "
					+ "height_cm=" + heightCm + ", " + "chest_cm=" + chestCm + ", " + "waist_cm=" + waistCm + ", "
					+ "address_line='" + addressLine + "', " + "city='" + city + "', " + "postal_code='" + postalCode
					+ "' " + "WHERE id='" + id + "'";

			int rs = stmt.executeUpdate(sql);
			if (rs > 0) {
				isSuccess = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Delete user 
	public static boolean deletedata(String id) {
		int convertID = Integer.parseInt(id);
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "DELETE FROM users WHERE id = " + convertID;
			int rs = stmt.executeUpdate(sql);
			isSuccess = rs > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Helper method to map ResultSet to UserModel
	private static UserModel mapResultSetToUserModel(ResultSet rs) throws Exception {
		int id = rs.getInt("id");
		String name = rs.getString("name");
		String email = rs.getString("email");
		String mobile = rs.getString("mobile");
		String password = rs.getString("password");
		String gender = rs.getString("gender");
		String role = rs.getString("role");
		int heightCm = rs.getInt("height_cm");
		int chestCm = rs.getInt("chest_cm");
		int waistCm = rs.getInt("waist_cm");
		String addressLine = rs.getString("address_line");
		String city = rs.getString("city");
		String postalCode = rs.getString("postal_code");

		return new UserModel(id, name, email, mobile, password, gender, role, heightCm, chestCm, waistCm, addressLine,
				city, postalCode);
	}
}
