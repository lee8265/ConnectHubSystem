package za.ac.tut.web;

import za.ac.tut.model.Product;
import za.ac.tut.model.ProductDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/products")
public class ProductWeb extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() {
        productDAO = new ProductDAO();
    }
    
    // LIST products (READ)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Admin")) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("id"));
            if (productDAO.deleteProduct(productId)) {
                session.setAttribute("success", "Product deleted successfully");
            } else {
                session.setAttribute("error", "Failed to delete product");
            }
            response.sendRedirect("products");
            return;
        } 
        else if ("edit".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("id"));
            Product product = productDAO.getProductById(productId);
            request.setAttribute("product", product);
            request.setAttribute("isEdit", true);
        }
        
        List<Product> products = productDAO.getAllProducts();
        request.setAttribute("products", products);
        request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
    }
    
    // INSERT and UPDATE product
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Admin")) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        String productName = request.getParameter("productName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String category = request.getParameter("category");
        int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        
        if ("update".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            Product product = new Product();
            product.setProductId(productId);
            product.setProductName(productName);
            product.setDescription(description);
            product.setPrice(price);
            product.setCategory(category);
            product.setStockQuantity(stockQuantity);
            
            if (productDAO.updateProduct(product)) {
                session.setAttribute("success", "Product updated successfully");
            } else {
                session.setAttribute("error", "Failed to update product");
            }
        } else {
            Product product = new Product(1, productName, description, price, category, stockQuantity);
            if (productDAO.addProduct(product)) {
                session.setAttribute("success", "Product added successfully");
            } else {
                session.setAttribute("error", "Failed to add product");
            }
        }
        
        response.sendRedirect("products");
    }
}