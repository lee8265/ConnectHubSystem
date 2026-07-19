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
    <title>Inventory Management - Supplier</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .nav { background: #333; overflow: hidden; padding: 10px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 20px auto; background: white; padding: 20px; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #17a2b8; color: white; }
        .low-stock { background: #fff3cd; color: #856404; }
        .out-stock { background: #f8d7da; color: #721c24; }
        .btn-update { background: #28a745; color: white; padding: 5px 10px; border: none; cursor: pointer; }
        input { width: 80px; padding: 5px; }
    </style>
</head>
<body>
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="products.jsp">My Products</a>
        <a href="inventory.jsp">Inventory</a>
        <a href="../LogoutWeb">Logout</a>
    </div>
    
    <div class="container">
        <h1>Inventory Management</h1>
        
        <h3>Stock Alerts</h3>
        <ul>
            <% for (Product p : products) { 
                if (p.getStockQuantity() < 10) { %>
                    <li><%= p.getProductName() %> - Only <%= p.getStockQuantity() %> left in stock!</li>
            <%  }
               } %>
        </ul>
        
        <table>
            <thead>
                <tr><th>ID</th><th>Product Name</th><th>Current Stock</th><th>Update Stock</th><th>Status</th></tr>
            </thead>
            <tbody>
                <% for (Product p : products) { 
                    String status = "";
                    if (p.getStockQuantity() <= 0) status = "OUT OF STOCK";
                    else if (p.getStockQuantity() < 10) status = "LOW STOCK";
                    else status = "In Stock";
                    
                    String rowClass = "";
                    if (p.getStockQuantity() <= 0) rowClass = "out-stock";
                    else if (p.getStockQuantity() < 10) rowClass = "low-stock";
                %>
                <tr class="<%= rowClass %>">
                    <td><%= p.getProductId() %></td>
                    <td><%= p.getProductName() %></td>
                    <td><%= p.getStockQuantity() %></td>
                    <td>
                        <form action="../ProductWeb" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="updateStock">
                            <input type="hidden" name="id" value="<%= p.getProductId() %>">
                            <input type="number" name="stock" value="<%= p.getStockQuantity() %>" min="0">
                            <input type="submit" value="Update" class="btn-update">
                        </form>
                    </td>
                    <td><strong><%= status %></strong></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>