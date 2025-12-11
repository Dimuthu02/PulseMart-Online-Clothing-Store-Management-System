package userPackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteServletuser")
public class DeleteServletuser extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {
            response.getWriter().println("<script>alert('User ID missing!'); window.location.href='UserProfile.jsp';</script>");
            return;
        }

        boolean isDeleted = UserController.deletedata(id);

        if (isDeleted) {
            
            request.setAttribute("status", "deleted");
            request.getRequestDispatcher("Login.jsp").forward(request, response);
        } else {
            
            request.setAttribute("status", "delete-fail");
            request.getRequestDispatcher("UserProfile.jsp").forward(request, response);
        }
    }
}
