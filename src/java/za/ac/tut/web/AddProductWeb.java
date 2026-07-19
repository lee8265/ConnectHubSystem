package za.ac.tut.web;

import za.ac.tut.model.Product;
import za.ac.tut.model.ProductDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/supplier/addProduct")
public class AddProductWeb extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Supplier")) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        String productName = request.getParameter("productName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String category = request.getParameter("category");
        int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        
        Product product = new Product(user.getUserId(), productName, description, price, category, stockQuantity);
        
        if (productDAO.addProduct(product)) {
            session.setAttribute("success", "Product added successfully!");
        } else {
            session.setAttribute("error", "Failed to add product");
        }
        
        response.sendRedirect("dashboard.jsp");
    }
}