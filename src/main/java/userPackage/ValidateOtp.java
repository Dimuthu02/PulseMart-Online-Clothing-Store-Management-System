package userPackage;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ValidateOtp")
public class ValidateOtp extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession mySession = request.getSession();
		RequestDispatcher dispatcher = null;

		// Get the OTP
		int enteredOtp = Integer.parseInt(request.getParameter("otp"));

		// Get the OTP stored in session
		Integer sessionOtp = (Integer) mySession.getAttribute("otp");
		String email = (String) mySession.getAttribute("email");

		if (sessionOtp != null && sessionOtp.equals(enteredOtp)) {

			mySession.setAttribute("email", email);
			dispatcher = request.getRequestDispatcher("ResetPassword.jsp");
			dispatcher.forward(request, response);
		} else {

			request.setAttribute("message", "Invalid OTP! Please try again.");
			dispatcher = request.getRequestDispatcher("ValidateOtp.jsp");
			dispatcher.forward(request, response);
		}
	}
}