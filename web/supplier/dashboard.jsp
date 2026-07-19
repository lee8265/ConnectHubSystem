<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Product" %>
<%@ page import="za.ac.tut.model.ProductDAO" %>
<%@ page import="java.util.*" %>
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
    
    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getProductsBySupplier(loggedInUser.getUserId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>Supplier Dashboard - ConnectHub</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #17a2b8; color: white; padding: 15px; text-align: center; }
        .nav { background: #333; overflow: hidden; }
        .nav a { float: left; color: white; padding: 14px 20px; text-decoration: none; }
        .nav a:hover { background: #575757; }
        .nav .right { float: right; }
        .container { max-width: 1200px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; }
        h2 { color: #17a2b8; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { background: #e3f2fd; padding: 20px; border-radius: 8px; flex: 1; text-align: center; }
        .stat-card h3 { margin: 0; font-size: 32px; color: #17a2b8; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #17a2b8; color: white; }
        tr:hover { background: #f5f5f5; }
        .btn { padding: 5px 10px; margin: 2px; cursor: pointer; border: none; border-radius: 3px; }
        .btn-edit { background: #ffc107; }
        .btn-delete { background: #dc3545; color: white; }
        .btn-add { background: #28a745; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .form-section { background: #f9f9f9; padding: 20px; border-radius: 8px; margin-top: 30px; }
        input, textarea, select { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ddd; border-radius: 4px; }
        .low-stock { color: orange; font-weight: bold; }
        .out-stock { color: red; font-weight: bold; }
        .in-stock { color: green; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>ConnectHub - Supplier Portal</h1>
        <p>Welcome, <%= loggedInUser.getFullName() != null ? loggedInUser.getFullName() : loggedInUser.getUsername() %></p>
    </div>
    
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="products.jsp">My Products</a>
        <a href="../logout" class="right">Logout</a>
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
        
        <h2>Supplier Dashboard</h2>
        
        <div class="stats">
            <div class="stat-card">
                <h3><%= products != null ? products.size() : 0 %></h3>
                <p>Total Products</p>
            </div>
            <div class="stat-card">
                <h3>0</h3>
                <p>Orders Received</p>
            </div>
            <div class="stat-card">
                <h3>0</h3>
                <p>Orders Shipped</p>
            </div>
        </div>
        
        <h3>My Products</h3>
        <table>
            <thead>
                <tr><th>ID</th><th>Product Name</th><th>Price</th><th>Stock</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
                <% if (products != null && !products.isEmpty()) { 
                    for (Product p : products) { 
                        String stockClass = "";
                        if (p.getStockQuantity() <= 0) stockClass = "out-stock";
                        else if (p.getStockQuantity() < 10) stockClass = "low-stock";
                        else stockClass = "in-stock";
                %>
                        <tr>
                            <td><%= p.getProductId() %></td>
                            <td><strong><%= p.getProductName() %></strong></td>
                            <td>R<%= String.format("%.2f", p.getPrice()) %></td>
                            <td class="<%= stockClass %>"><%= p.getStockQuantity() %></td>
                            <td><%= p.getStockQuantity() > 0 ? "In Stock" : "Out of Stock" %></td>
                            <td>
                                <button class="btn btn-edit" onclick="editProduct(<%= p.getProductId() %>)">Edit</button>
                                <button class="btn btn-delete" onclick="deleteProduct(<%= p.getProductId() %>)">Delete</button>
                            </td>
                        </tr>
                <%      } 
                  } else { %>
                    <tr><td colspan="6" style="text-align:center;">No products found. Add your first product below!</td></tr>
                <% } %>
            </tbody>
        </table>
        
        <!-- FIXED: Add New Product Form -->
        <div class="form-section">
            <h3>Add New Product</h3>
            <form action="../supplier/products" method="post">
                <input type="hidden" name="action" value="insert">
                <label>Product Name:</label>
                <input type="text" name="productName" required>
                
                <label>Description:</label>
                <textarea name="description" rows="3"></textarea>
                
                <label>Price (R):</label>
                <input type="number" name="price" step="0.01" required>
                
                <label>Category:</label>
                <select name="category">
                    <option value="Electronics">Electronics</option>
                    <option value="Furniture">Furniture</option>
                    <option value="Accessories">Accessories</option>
                    <option value="Clothing">Clothing</option>
                </select>
                
                <label>Stock Quantity:</label>
                <input type="number" name="stockQuantity" value="0">
                
                <input type="submit" value="Add Product" class="btn-add">
            </form>
        </div>
    </div>
    
    <script>
        function editProduct(id) {
            window.location.href = "editProduct.jsp?id=" + id;
        }
        
        function deleteProduct(id) {
            if (confirm("Are you sure you want to delete this product?")) {
                window.location.href = "../supplier/products?action=delete&id=" + id;
            }
        }
    </script>
</body>
</html>