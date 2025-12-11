package ClothingStorePackege;


import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve parameters from the request
        String id = request.getParameter("id"); // Corrected variable name
        String name = request.getParameter("name");
        String brand = request.getParameter("brand");
        String price = request.getParameter("price");
        String discription = request.getParameter("discription");
        String imagePath = request.getParameter("imagePath");

        // Call the update method in ClothController
        boolean isTrue = ClothController.updatedata(id, name, brand, price, discription, imagePath);

        if (isTrue) {
            // Fetch updated data by ID
            List<ClothModel> clothdetails = ClothController.getById(id); // Use 'id' instead of 'id1'
            request.setAttribute("clothdetails", clothdetails);

            // Show success alert and redirect
            String alertMessage = "Data update successful";
            response.getWriter().println("<script> alert('" + alertMessage + "');window.location.href='GetAllServlet'</script>");
        } else {
            // Redirect to error page if update fails
            RequestDispatcher dis2 = request.getRequestDispatcher("Wrong.jsp");
            dis2.forward(request, response);
        }
    }
}