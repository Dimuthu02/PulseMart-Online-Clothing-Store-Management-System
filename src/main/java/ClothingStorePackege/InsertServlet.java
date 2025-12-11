package ClothingStorePackege;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
//pass to data to the database when i insert it
@MultipartConfig
@WebServlet("/InsertServlet")
public class InsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       
    	

String name = request.getParameter("name");
String brand = request.getParameter("brand");
String price = request.getParameter("price");
String description = request.getParameter("discription");
Part file = request.getPart("img");
String imgFileName = getFileName(file);

String imagePath = "images/" + imgFileName;  // relative path to your images folder




//call control file        
        boolean isSuccess = ClothController.insertdata(name, brand, price, description, imagePath);
     

        if (isSuccess==true) {
            response.sendRedirect("GetAllServlet");
        } else {
            RequestDispatcher dis = request.getRequestDispatcher("Wrong.jsp?success=true");
            dis.forward(request, response);
        }

       
        
    }
    
 
    private String getFileName(Part part) {
        for (String content : part.getHeader("content-disposition").split(";")) {
            if (content.trim().startsWith("filename")) {
                return content.substring(content.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return null;
    }

}
