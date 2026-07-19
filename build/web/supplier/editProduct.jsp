<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Product" %>
<%@ page import="za.ac.tut.model.ProductDAO" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    
    if (loggedInUser == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String userType = loggedInUser.getUserType();
    if (userType == null || !userType.equals("Supplier")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    int productId = Integer.parseInt(request.getParameter("id"));
    ProductDAO productDAO = new ProductDAO();
    Product product = productDAO.getProductById(productId);
    
    if (product == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        input, textarea, select { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ddd; border-radius: 4px; }
        .btn-save { background: #28a745; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        .btn-cancel { background: #6c757d; color: white; padding: 10px 20px; border: none; cursor: pointer; text-decoration: none; display: inline-block; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Edit Product</h1>
        
        <form action="../supplier/products" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="productId" value="<%= product.getProductId() %>">
            
            <label>Product Name:</label>
            <input type="text" name="productName" value="<%= product.getProductName() %>" required>
            
            <label>Description:</label>
            <textarea name="description" rows="4"><%= product.getDescription() != null ? product.getDescription() : "" %></textarea>
            
            <label>Price (R):</label>
            <input type="number" name="price" step="0.01" value="<%= product.getPrice() %>" required>
            
            <label>Category:</label>
            <select name="category">
                <option value="Electronics" <%= "Electronics".equals(product.getCategory()) ? "selected" : "" %>>Electronics</option>
                <option value="Furniture" <%= "Furniture".equals(product.getCategory()) ? "selected" : "" %>>Furniture</option>
                <option value="Accessories" <%= "Accessories".equals(product.getCategory()) ? "selected" : "" %>>Accessories</option>
                <option value="Clothing" <%= "Clothing".equals(product.getCategory()) ? "selected" : "" %>>Clothing</option>
            </select>
            
            <label>Stock:</label>
            <input type="number" name="stockQuantity" value="<%= product.getStockQuantity() %>">
            
            <br><br>
            <input type="submit" value="Save Changes" class="btn-save">
            <a href="dashboard.jsp" class="btn-cancel">Cancel</a>
        </form>
    </div>
</body>
</html>