package userPackage;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ResetPassword")
public class ResetPassword extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		String email = (String) session.getAttribute("email");
		String newPassword = request.getParameter("newPassword");
		String confirmPassword = request.getParameter("confirmPassword");

		RequestDispatcher dispatcher = null;

		if (email == null) {
			response.sendRedirect("Login.jsp");
			return;
		}

		if (!newPassword.equals(confirmPassword)) {
			request.setAttribute("status", "error");
			dispatcher = request.getRequestDispatcher("ResetPassword.jsp");
			dispatcher.forward(request, response);
			return;
		}

		try {
			// Hash the new password before saving
			String hashedPassword = PasswordUtil.hashPassword(newPassword);

			Connection con = DBConnection.getConnection();
			PreparedStatement pst = con.prepareStatement("UPDATE users SET password=? WHERE email=?");
			pst.setString(1, hashedPassword);
			pst.setString(2, email);

			int rowCount = pst.executeUpdate();

			if (rowCount > 0) {
				request.setAttribute("status", "success");
				dispatcher = request.getRequestDispatcher("Login.jsp");
			} else {
				request.setAttribute("status", "error");
				dispatcher = request.getRequestDispatcher("ResetPassword.jsp");
			}

			dispatcher.forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("status", "error");
			dispatcher = request.getRequestDispatcher("ResetPassword.jsp");
			dispatcher.forward(request, response);
		}
	}
}
