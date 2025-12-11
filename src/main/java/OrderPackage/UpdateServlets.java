package OrderPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServlets")
public class UpdateServlets extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id= request.getParameter("id");
		String product_name= request.getParameter("product_name");
		String shipping_name= request.getParameter("shipping_name");
		String shipping_address= request.getParameter("shipping_address");
		String quantity= request.getParameter("quantity");
		String total_amount= request.getParameter("total_amount");
		
		boolean isTrue;
		isTrue = OrderController.updatedata(id, product_name, shipping_name, shipping_address, quantity, total_amount);

		
		if(isTrue ==true) {
			List<OrderModel> display = OrderController.getById(id);
			request.setAttribute("display", display);
			
			String alertMessage = "Data Update Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='GetAllServlets'</script>");
			
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("Wrong.jsp");
			dis2.forward(request, response);
	}
	}
}
