package faqpackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/faqupdateservlet")
public class faqUpdateservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String id = request.getParameter("id");
		String question = request.getParameter("question");
		String answer = request.getParameter("answer");
		String category = request.getParameter("category");
		String publishedDate = request.getParameter("publishedDate"); 

		boolean isTrue = faqcontroller.updatedata(id, question, answer, category, publishedDate);

		if (isTrue) {
			response.sendRedirect("faqAllservlet?msg=updated");
		} else {
			response.sendRedirect("faqAllservlet?msg=updateerror");
		}
	}
}
