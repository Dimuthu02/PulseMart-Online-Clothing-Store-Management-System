package faqpackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class faqcontroller {

	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;

	// Insert data 
	public static boolean insertdata(String question, String answer, String category, String publishedDate) {
		boolean isSuccess = false;
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();

			String sql = "INSERT INTO faq (question, answer, category, publisheddate) VALUES ('" + question + "', '"
					+ answer + "', '" + category + "', '" + publishedDate + "')";
			int rs = stmt.executeUpdate(sql);
			if (rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Get data by ID 
	public static List<faqModel> getById(String Id) {
		int convertedID = Integer.parseInt(Id);

		ArrayList<faqModel> faq = new ArrayList<>();

		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();

			String sql = "SELECT * FROM faq WHERE id = '" + convertedID + "'";
			rs = stmt.executeQuery(sql);

			while (rs.next()) {
				int id = rs.getInt(1);
				String question = rs.getString(2);
				String answer = rs.getString(3);
				String category = rs.getString(4);
				String publishedDate = rs.getString(5);

				faqModel bk = new faqModel(id, question, answer, category, publishedDate);
				faq.add(bk);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return faq;
	}

	// Get all data
	public static List<faqModel> getallfaq() {
		ArrayList<faqModel> faqs = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();

			String sql = "SELECT * FROM faq";
			rs = stmt.executeQuery(sql);

			while (rs.next()) {
				int id = rs.getInt(1);
				String question = rs.getString(2);
				String answer = rs.getString(3);
				String category = rs.getString(4);
				String publishedDate = rs.getString(5); 

				faqModel faq = new faqModel(id, question, answer, category, publishedDate);
				faqs.add(faq);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return faqs;
	}

	// Update data 
	public static boolean updatedata(String id, String question, String answer, String category, String publishedDate) {
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();

			String sql = "UPDATE faq SET " + "question='" + question + "'," + "answer='" + answer + "', " + "category='"
					+ category + "', " + "publisheddate='" + publishedDate + "' " 
					+ "WHERE id='" + id + "'";

			int rs = stmt.executeUpdate(sql);

			if (rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Delete data
	public static boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "DELETE FROM faq WHERE id = '" + convID + "'";
			int rs = stmt.executeUpdate(sql);
			if (rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
}
