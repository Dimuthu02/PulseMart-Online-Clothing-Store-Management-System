package OrderPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/InsertServletS")
public class InsertServletS extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String product_name = request.getParameter("product_name");
	    String shipping_name = request.getParameter("shipping_name");
	    String shipping_address = request.getParameter("shipping_address");
	    String quantity = request.getParameter("quantity");
	    String total_amount = request.getParameter("total_amount");
		boolean isTrue;
		
		isTrue = OrderController.insertdata(product_name, shipping_name, shipping_address, quantity, total_amount);
		
		if(isTrue ==true) {
			String alertMessage = "Data Insert Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='GetAllServlets'</script>");
			
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("Wrong.jsp");
			dis2.forward(request, response);
		}
	}

}
