package userPackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		try {
			// Hash the input password 
			String hashedPassword = PasswordUtil.hashPassword(password);

			// validate login
			List<UserModel> userLogin = UserController.loginValidate(email, hashedPassword);
			
            //Extract user model object
			if (userLogin != null && !userLogin.isEmpty()) {
				UserModel user = userLogin.get(0);

				
				HttpSession session = request.getSession();
				session.setAttribute("user", user);

				// Redirect based on role 
				String role = user.getRole();

				if ("admin".equalsIgnoreCase(role)) {
					response.sendRedirect("GetAllServlet?login=success");
				} else if ("user".equalsIgnoreCase(role)) {
					response.sendRedirect("GetdisplayServlet?login=success");
				} else {
					response.sendRedirect("Login.jsp");
				}

			} else {
				
				request.setAttribute("error", "Invalid Credentials, please try again.");
				RequestDispatcher dispatcher = request.getRequestDispatcher("Login.jsp");
				dispatcher.forward(request, response);
			}

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("error", "Something went wrong. Please try again.");
			RequestDispatcher dispatcher = request.getRequestDispatcher("Login.jsp");
			dispatcher.forward(request, response);
		}
	}
}
