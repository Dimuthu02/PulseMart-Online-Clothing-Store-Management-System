package userPackage;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UserInsertServlet")
public class UserInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Get all input parameters
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		String password = request.getParameter("password");
		String gender = request.getParameter("gender");
		String role = request.getParameter("role");

		RequestDispatcher dispatcher;

		// Check if email already exists
		if (UserController.checkEmailExists(email)) {
			request.setAttribute("status", "duplicate");
			dispatcher = request.getRequestDispatcher("Register.jsp");
			dispatcher.forward(request, response);
			return;
		}

		try {
			// Hash the password
			String hashedPassword = PasswordUtil.hashPassword(password);

			
			boolean isSuccess = UserController.insertdata(name, email, mobile, hashedPassword, gender, role);

			
			if (isSuccess) {
				request.setAttribute("status", "success");
			} else {
				request.setAttribute("status", "fail");
			}

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("status", "fail");
		}

		// Forward 
		dispatcher = request.getRequestDispatcher("Register.jsp");
		dispatcher.forward(request, response);
	}
}
