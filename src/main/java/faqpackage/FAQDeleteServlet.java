package faqpackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FAQDeleteServlet")
public class FAQDeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		boolean isTrue = faqcontroller.deletedata(id);

		if (isTrue) {
			response.sendRedirect("faqAllservlet?msg=deleted");
		} else {
			response.sendRedirect("faqAllservlet?msg=deleteerror");
		}
	}
}
