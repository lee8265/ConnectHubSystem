<%@page import="za.ac.tut.model.Product"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("user");
    if(user == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String userType = user.getUserType();
    if(userType == null || (!userType.equals("BusinessCustomer") && !userType.equals("IndividualCustomer"))) {
        response.sendRedirect("../login.jsp");
        return;
    }
    List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Browse Products - Customer</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px; display: flex; justify-content: space-between; align-items: center; }
        .nav { background: #34495e; padding: 10px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; }
        .search-form { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 20px; padding: 15px; background: #f8f9fa; border-radius: 8px; }
        .search-form input, .search-form select { padding: 10px; border: 1px solid #ddd; border-radius: 5px; flex: 1; }
        button { background: #3498db; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .product { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; }
        .price { color: #27ae60; font-size: 20px; font-weight: bold; }
        .btn-small { background: #27ae60; color: white; padding: 8px 15px; text-decoration: none; border-radius: 5px; display: inline-block; margin-top: 10px; border: none; cursor: pointer; }
        .btn-small:hover { background: #219a52; }
        .btn-details { background: #3498db; margin-right: 10px; }
        .btn-details:hover { background: #2980b9; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Browse Products</h2>
        <div>Welcome, <%= user.getFullName() != null ? user.getFullName() : user.getUsername() %></div>
    </div>
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="searchProducts.jsp">Products</a>
        <a href="searchServices.jsp">Services</a>
        <a href="myRequests">My Requests</a>
        <a href="../logout">Logout</a>
    </div>
    
    <div class="container">
        <h3>Find Products</h3>
        <form action="searchProducts" method="GET" class="search-form">
            <input type="text" name="keyword" placeholder="Search by name...">
            <input type="text" name="category" placeholder="Category">
            <input type="number" name="minPrice" placeholder="Min Price" step="0.01">
            <input type="number" name="maxPrice" placeholder="Max Price" step="0.01">
            <button type="submit">🔍 Search</button>
        </form>
        
        <% if(products != null && !products.isEmpty()) { %>
            <h3> Results (<%= products.size() %> products)</h3>
            <% for(Product p : products) { %>
                <div class="product">
                    <h4><%= p.getProductName() %></h4>
                    <p><%= p.getDescription() != null ? p.getDescription() : "No description" %></p>
                    <p><strong>Category:</strong> <%= p.getCategory() != null ? p.getCategory() : "General" %></p>
                    <p class="price">R<%= String.format("%.2f", p.getPrice()) %></p>
                    <p>Stock: <%= p.getStockQuantity() %> units</p>
                    
                    <a href="productDetails.jsp?id=<%= p.getProductId() %>" class="btn-small btn-details">View Details</a>
                    
                    <% if(p.getStockQuantity() > 0) { %>
                        <button class="btn-small" onclick="requestProduct(<%= p.getProductId() %>, '<%= p.getProductName() %>', <%= p.getStockQuantity() %>)">Request This Product</button>
                    <% } else { %>
                        <button class="btn-small" style="background: #95a5a6;" disabled>Out of Stock</button>
                    <% } %>
                </div>
            <% } %>
        <% } else if(products != null) { %>
            <p>No products found. Try different search terms.</p>
        <% } else { %>
            <p> Enter search criteria above to find products.</p>
        <% } %>
    </div>
    
    <script>
        function requestProduct(productId, productName, maxStock) {
            let quantity = prompt("How many " + productName + " would you like? (Max: " + maxStock + ")", "1");
            if (quantity != null && quantity > 0 && quantity <= maxStock) {
                window.location.href = "requestProduct?productId=" + productId + "&quantity=" + quantity;
            } else if (quantity != null && quantity > maxStock) {
                alert("Sorry, only " + maxStock + " units available.");
            }
        }
    </script>
</body>
</html>