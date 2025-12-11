package userPackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateServletuser")
public class UpdateServletuser extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String mobile = request.getParameter("mobile");
		String password = request.getParameter("password");
		String gender = request.getParameter("gender");
		String role = request.getParameter("role");
		String heightCmStr = request.getParameter("height_cm");
		String chestCmStr = request.getParameter("chest_cm");
		String waistCmStr = request.getParameter("waist_cm");
		String addressLine = request.getParameter("addressLine");
		String city = request.getParameter("city");
		String postalCode = request.getParameter("postal_code");

		int heightCm = 0, chestCm = 0, waistCm = 0;
		try {
			heightCm = Integer.parseInt(heightCmStr);
			chestCm = Integer.parseInt(chestCmStr);
			waistCm = Integer.parseInt(waistCmStr);
		} catch (NumberFormatException e) {

		}

		boolean isTrue = UserController.updateprofile(id, name, email, mobile, password, gender, role, heightCm,
				chestCm, waistCm, addressLine, city, postalCode);
        
		//fetch updated user record
		if (isTrue) {
			List<UserModel> userdetails = UserController.getById(id);
			if (!userdetails.isEmpty()) {

				HttpSession session = request.getSession();
				session.setAttribute("user", userdetails.get(0));

				request.setAttribute("userdetails", userdetails);
				request.setAttribute("status", "success");
			} else {
				request.setAttribute("status", "error");
			}
		} else {
			request.setAttribute("status", "error");
		}

		RequestDispatcher dispatcher = request.getRequestDispatcher("UserProfile.jsp");
		dispatcher.forward(request, response);
	}
}
