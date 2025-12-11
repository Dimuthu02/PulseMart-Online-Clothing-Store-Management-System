package eshopPackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReviewUpdateServlet")
public class ReviewUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String review_id = request.getParameter("review_id");
        String item_name = request.getParameter("item_name");
        String review_text = request.getParameter("review_text");
        String customer_name = request.getParameter("customer_name");
        int star_mark = Integer.parseInt(request.getParameter("star_mark"));
        
        boolean isTrue;
        isTrue = reviewControl.updatedata(review_id, item_name, review_text, customer_name, star_mark);
        
        if(isTrue == true) {
            // Set success notification
            request.setAttribute("notification", "success");
            request.setAttribute("message", "Review updated successfully!");
            
            // Redirect to ReviewGetAllServlet to show updated list
            RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewGetAllServlet");
            dispatcher.forward(request, response);
        }
        else {
            // Set error notification
            request.setAttribute("notification", "error");
            request.setAttribute("message", "Failed to update review. Please try again.");
            
            // Forward back to update page with the same data
            List<reviewModel> reviewDetails = reviewControl.getById(review_id);
            request.setAttribute("reviewDetails", reviewDetails);
            
            RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewUpdate.jsp");
            dispatcher.forward(request, response);
        }
    }
}