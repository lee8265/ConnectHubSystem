<%@page import="za.ac.tut.model.Product"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("user");
    if(user == null || !user.getUserType().equals("Admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    List<Product> products = (List<Product>) request.getAttribute("products");
    Product editProduct = (Product) request.getAttribute("product");
    boolean isEdit = request.getAttribute("isEdit") != null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Products - Admin</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px; margin-bottom: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .card { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #34495e; color: white; }
        input, textarea { width: 100%; padding: 8px; margin: 5px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { background: #3498db; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .nav-links a { color: white; text-decoration: none; margin-left: 15px; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Admin - Product Management</h2>
       <div class="nav-links">
    <a href="dashboard.jsp">Dashboard</a>
    <a href="products">Products</a>
    <a href="services">Services</a>
    <a href="requests">Requests</a>
    <a href="users">Users</a>
    <a href="../logout">Logout</a>
</div>
    </div>
    
    <div class="container">
        <% if(session.getAttribute("success") != null) { %>
            <div class="success"><%= session.getAttribute("success") %></div>
            <% session.removeAttribute("success"); %>
        <% } %>
        <% if(session.getAttribute("error") != null) { %>
            <div class="error"><%= session.getAttribute("error") %></div>
            <% session.removeAttribute("error"); %>
        <% } %>
        
        <!-- Form for INSERT or UPDATE -->
        <div class="card">
            <h3><%= isEdit ? "Edit Product" : "Add New Product" %></h3>
            <form action="products" method="POST">
                <% if(isEdit) { %>
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="productId" value="<%= editProduct.getProductId() %>">
                <% } else { %>
                    <input type="hidden" name="action" value="insert">
                <% } %>
                <input type="text" name="productName" placeholder="Product Name" value="<%= isEdit ? editProduct.getProductName() : "" %>" required>
                <textarea name="description" rows="3" placeholder="Description"><%= isEdit ? editProduct.getDescription() : "" %></textarea>
                <input type="number" step="0.01" name="price" placeholder="Price" value="<%= isEdit ? editProduct.getPrice() : "" %>" required>
                <input type="text" name="category" placeholder="Category" value="<%= isEdit ? editProduct.getCategory() : "" %>">
                <input type="number" name="stockQuantity" placeholder="Stock Quantity" value="<%= isEdit ? editProduct.getStockQuantity() : "" %>" required>
                <button type="submit"><%= isEdit ? "Update Product" : "Add Product" %></button>
                <% if(isEdit) { %>
                    <a href="products" style="margin-left: 10px;">Cancel</a>
                <% } %>
            </form>
        </div>
        
        <!-- Table to LIST all products -->
        <div class="card">
            <h3>All Products</h3>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Product Name</th>
                    <th>Description</th>
                    <th>Price</th>
                    <th>Category</th>
                    <th>Stock</th>
                    <th>Actions</th>
                </tr>
                <% if(products != null) {
                    for(Product p : products) { %>
                        <tr>
                            <td><%= p.getProductId() %></td>
                            <td><%= p.getProductName() %></td>
                            <td><%= p.getDescription() %></td>
                            <td>R<%= p.getPrice() %></td>
                            <td><%= p.getCategory() %></td>
                            <td><%= p.getStockQuantity() %></td>
                            <td>
                                <a href="products?action=edit&id=<%= p.getProductId() %>" style="background:#f39c12; color:white; padding:5px 10px; text-decoration:none; border-radius:3px;">Edit</a>
                                <a href="products?action=delete&id=<%= p.getProductId() %>" style="background:#e74c3c; color:white; padding:5px 10px; text-decoration:none; border-radius:3px; margin-left:5px;" onclick="return confirm('Delete this product?')">Delete</a>
                            </td>
                        </tr>
                <%  }
                } %>
            </table>
        </div>
    </div>
</body>
</html>