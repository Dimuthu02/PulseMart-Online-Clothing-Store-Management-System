package eshopPackage;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReviewInsertServlet")
public class ReviewInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String item_name = request.getParameter("item_name");
        String review_text = request.getParameter("review_text");
        String customer_name = request.getParameter("customer_name");
        int star_mark = Integer.parseInt(request.getParameter("star_mark"));
        
        boolean isTrue;
        isTrue = reviewControl.insertdata(item_name, review_text, customer_name, star_mark);
        
        if(isTrue == true) {
            // Set success message as request attribute
            request.setAttribute("notification", "success");
            request.setAttribute("message", "Review submitted successfully!");
            RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewGetAllServlet");
            dispatcher.forward(request, response);
        }
        else {
            // Set error message as request attribute
            request.setAttribute("notification", "error");
            request.setAttribute("message", "Failed to submit review. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewInsert.jsp");
            dispatcher.forward(request, response);
        }
    }
}