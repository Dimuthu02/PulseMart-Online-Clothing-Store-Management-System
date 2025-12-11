package ClothingStorePackege;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       


	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String id = request.getParameter("id");

	    // Check if id is null or empty before proceeding
	    if (id == null || id.trim().isEmpty()) {
		    response.getWriter().println("<script>alert('Error: ID is missing!'); window.location.href='GetAllServlet';</script>");
		    return; // Stop execution
		}

		boolean isTrue = ClothController.deletedata(id);

		  
		if(isTrue==true)
		{
			String alertMessage="Data Delete Successful";
			response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='GetAllServlet';</script>");
		}
		else
		{
			List <ClothModel> clothDetails=ClothController.getById(id);
			request.setAttribute("clothDetails",clothDetails);
			
			RequestDispatcher dispathcer=request.getRequestDispatcher("Wrong.jsp");
			dispathcer.forward(request, response);
		}
		
	}

}
