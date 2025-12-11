package eshopPackage;


import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/ReviewDeleteServlet")
public class ReviewDeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String review_id = request.getParameter("review_id");
		 boolean isTrue;
	        isTrue = reviewControl.deletedata(review_id);
	        
	        if (isTrue) {
	            // Set success notification
	            request.setAttribute("notification", "success");
	            request.setAttribute("message", "Review deleted successfully!");
	            
	            // Redirect to ReviewGetAllServlet to show updated list
	            RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewGetAllServlet");
	            dispatcher.forward(request, response);
	        }
	        else {
	            // Set error notification
	            request.setAttribute("notification", "error");
	            request.setAttribute("message", "Failed to delete review. Please try again.");
	            
	            // Forward back to display page
	            RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewGetAllServlet");
	            dispatcher.forward(request, response);
	        }
	}

}