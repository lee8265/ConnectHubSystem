<%@page import="za.ac.tut.model.Product"%>
<%@page import="za.ac.tut.model.ProductDAO"%>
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
    
    int productId = Integer.parseInt(request.getParameter("id"));
    ProductDAO productDAO = new ProductDAO();
    Product product = productDAO.getProductById(productId);
    
    if(product == null) {
        response.sendRedirect("searchProducts.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Product Details - ConnectHub</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .nav { background: #34495e; padding: 10px 20px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1000px; margin: 30px auto; padding: 20px; background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .product-image { text-align: center; margin-bottom: 20px; }
        .product-image span { font-size: 100px; }
        .product-name { font-size: 28px; color: #2c3e50; margin-bottom: 10px; }
        .price { font-size: 32px; color: #27ae60; font-weight: bold; margin: 15px 0; }
        .description { color: #666; line-height: 1.6; margin: 15px 0; }
        .info-row { display: flex; padding: 10px 0; border-bottom: 1px solid #eee; }
        .info-label { width: 150px; font-weight: bold; color: #555; }
        .info-value { flex: 1; color: #333; }
        .btn-request { background: #27ae60; color: white; padding: 12px 30px; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; margin-top: 20px; }
        .btn-request:hover { background: #219a52; }
        .btn-back { background: #95a5a6; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; margin-right: 10px; }
        .btn-back:hover { background: #7f8c8d; }
        .stock-low { color: orange; }
        .stock-out { color: red; }
        .stock-in { color: green; }
    </style>
</head>
<body>
    <div class="header">
        <h2> ConnectHub - Product Details</h2>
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
        <a href="searchProducts.jsp" class="btn-back">← Back to Products</a>
        
        <div class="product-image">
            <span></span>
        </div>
        
        <h1 class="product-name"><%= product.getProductName() %></h1>
        
        <div class="price">R<%= String.format("%.2f", product.getPrice()) %></div>
        
        <div class="description">
            <h3>Description:</h3>
            <p><%= product.getDescription() != null ? product.getDescription() : "No description available." %></p>
        </div>
        
        <div class="info-row">
            <div class="info-label">Category:</div>
            <div class="info-value"><%= product.getCategory() != null ? product.getCategory() : "General" %></div>
        </div>
        
        <div class="info-row">
            <div class="info-label">Stock Quantity:</div>
            <div class="info-value">
                <%= product.getStockQuantity() %> units
                <% if(product.getStockQuantity() <= 0) { %>
                    <span class="stock-out">(Out of Stock)</span>
                <% } else if(product.getStockQuantity() < 10) { %>
                    <span class="stock-low">(Low Stock)</span>
                <% } else { %>
                    <span class="stock-in">(In Stock)</span>
                <% } %>
            </div>
        </div>
        
        <div class="info-row">
            <div class="info-label">Product ID:</div>
            <div class="info-value"><%= product.getProductId() %></div>
        </div>
        
        <% if(product.getStockQuantity() > 0) { %>
            <div style="margin-top: 30px;">
                <label>Quantity: </label>
                <input type="number" id="quantity" min="1" max="<%= product.getStockQuantity() %>" value="1" style="padding: 8px; width: 80px;">
                <button class="btn-request" onclick="requestProduct()">Request This Product</button>
            </div>
        <% } else { %>
            <div style="margin-top: 30px; padding: 15px; background: #f8d7da; color: #721c24; border-radius: 5px;">
                ⚠️ This product is currently out of stock. Please check back later.
            </div>
        <% } %>
    </div>
    
    <button class="btn-request" onclick="requestProduct()"> Request This Product</button>

<script>
    function requestProduct() {
        let quantity = document.getElementById("quantity").value;
        if(quantity > 0 && quantity <= <%= product.getStockQuantity() %>) {
            window.location.href = "requestProduct?productId=<%= product.getProductId() %>&quantity=" + quantity;
        } else {
            alert("Please enter a valid quantity (1 to <%= product.getStockQuantity() %>)");
        }
    }
</script>
</body>
</html>