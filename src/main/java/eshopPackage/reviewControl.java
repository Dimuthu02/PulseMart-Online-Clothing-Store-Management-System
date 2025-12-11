package eshopPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class reviewControl {
    // connect DB
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt= null;
    private static ResultSet rs = null;
    
    //Insert Data Function
    public static boolean insertdata(String item_name, String review_text, String customer_name, int star_mark) {
        boolean isSuccess = false;
        try {
            //DB Connection call
            con=DBconnection.getConnection();
            stmt=con.createStatement();
            
            //sql query
            String sql= "insert into review values(0,'"+item_name+"','"+review_text+"','"+customer_name+"',"+star_mark+")";
            int rs = stmt.executeUpdate(sql);
            if(rs>0) {
                isSuccess = true;
            }
            else {
                isSuccess = false;
            }
        }catch(Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
    
    //GetById
    public static List<reviewModel>getById(String review_Id){
        int convertedId = Integer.parseInt(review_Id);
        ArrayList <reviewModel> review = new ArrayList<>();
        try {
            //DBConnection
            con=DBconnection.getConnection();
            stmt = con.createStatement();
            //Query
            String sql = "select * from review where review_id = '"+convertedId+"' ";
            rs = stmt.executeQuery(sql);
            
            while(rs.next()) {
                int review_id=rs.getInt(1);
                String item_name = rs.getString(2);
                String review_text = rs.getString(3);
                String customer_name = rs.getString(4);
                int star_mark = rs.getInt(5);
                
                reviewModel bk = new reviewModel(review_id,item_name,review_text,customer_name,star_mark);
                review.add(bk);
            }
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        return review;
    }
    
    //GetAll Data
    public static List<reviewModel>getAllreview(){
        ArrayList <reviewModel> reviews = new ArrayList<>();    
        try {
            //DBConnection
            con=DBconnection.getConnection();
            stmt = con.createStatement();
            //Query
            String sql = "select * from review" ;
            rs = stmt.executeQuery(sql);
            
            while(rs.next()) {
                int review_id=rs.getInt(1);
                String item_name = rs.getString(2);
                String review_text = rs.getString(3);
                String customer_name = rs.getString(4);
                int star_mark = rs.getInt(5);
                
                reviewModel bk = new reviewModel(review_id,item_name,review_text,customer_name,star_mark);
                reviews.add(bk);
            }
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        return reviews;
    }

    // update data
    public static boolean updatedata(String review_id, String item_name, String review_text, String customer_name, int star_mark) {
        try {
            //DBConnection
            con=DBconnection.getConnection();
            stmt = con.createStatement();
            //sql Query
            String sql = "update review set item_name='"+item_name+"',review_text='"+review_text+"',customer_name='"+customer_name+"',star_mark="+star_mark+" "
            +"where review_id='"+review_id+"'";
            int rs = stmt.executeUpdate(sql);
            if(rs>0) {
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
    public static boolean deletedata(String review_id) {
        int convID =Integer.parseInt(review_id);
        try {
            //DBConnection
            con=DBconnection.getConnection();
            stmt=con.createStatement();
            String sql = "delete from review where review_id='"+convID+"'";
            int rs = stmt.executeUpdate(sql);
            if(rs>0) {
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