<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Product" %>
<%@ page import="za.ac.tut.model.ProductDAO" %>
<%@ page import="java.util.*" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    
    if (loggedInUser == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String userType = loggedInUser.getUserType();
    if (userType == null || !userType.equals("supplier")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Products - Supplier</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .nav { background: #333; overflow: hidden; padding: 10px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 20px auto; background: white; padding: 20px; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #17a2b8; color: white; }
        .btn-edit { background: #ffc107; padding: 5px 10px; border: none; cursor: pointer; }
        .btn-delete { background: #dc3545; color: white; padding: 5px 10px; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="products.jsp">My Products</a>
        <a href="../LogoutWeb">Logout</a>
    </div>
    
    <div class="container">
        <h1>My Products</h1>
        
        <table>
            <thead>
                <tr><th>ID</th><th>Name</th><th>Description</th><th>Price</th><th>Category</th><th>Stock</th><th>Actions</th></tr>
            </thead>
            <tbody>
                <% for (Product p : products) { %>
                <tr>
                    <td><%= p.getProductId() %></td>
                    <td><strong><%= p.getProductName() %></strong></td>
                    <td><%= p.getDescription() != null ? p.getDescription() : "-" %></td>
                    <td>R<%= String.format("%.2f", p.getPrice()) %></td>
                    <td><%= p.getCategory() != null ? p.getCategory() : "-" %></td>
                    <td><%= p.getStockQuantity() %></td>
                    <td>
                        <button class="btn-edit" onclick="editProduct(<%= p.getProductId() %>)">Edit</button>
                        <button class="btn-delete" onclick="deleteProduct(<%= p.getProductId() %>)">Delete</button>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    
    <script>
        function editProduct(id) {
            window.location.href = "editProduct.jsp?id=" + id;
        }
        
        function deleteProduct(id) {
            if (confirm("Delete this product?")) {
                window.location.href = "../ProductWeb?action=delete&id=" + id;
            }
        }
    </script>
</body>
</html>