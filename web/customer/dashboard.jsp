<%@page import="za.ac.tut.model.User"%>
<%@page import="za.ac.tut.model.Product"%>
<%@page import="za.ac.tut.model.ProductDAO"%>
<%@page import="za.ac.tut.model.Service"%>
<%@page import="za.ac.tut.model.ServiceDAO"%>
<%@page import="java.util.*"%>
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
    
    ProductDAO productDAO = new ProductDAO();
    ServiceDAO serviceDAO = new ServiceDAO();
    List<Product> products = productDAO.getAllProducts();
    List<Service> services = serviceDAO.getAllServices();
    
    // Get recent products (last 4)
    List<Product> recentProducts = new ArrayList<>();
    if (products != null && products.size() > 0) {
        int count = Math.min(4, products.size());
        for (int i = 0; i < count; i++) {
            recentProducts.add(products.get(i));
        }
    }
    
    // Get recent services (last 4)
    List<Service> recentServices = new ArrayList<>();
    if (services != null && services.size() > 0) {
        int count = Math.min(4, services.size());
        for (int i = 0; i < count; i++) {
            recentServices.add(services.get(i));
        }
    }
    
    // Determine customer type display
    String customerTypeDisplay = userType.equals("BusinessCustomer") ? "Business Customer" : "Individual Customer";
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Dashboard - ConnectHub</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        
        /* Header */
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px 30px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; }
        .header h2 { margin: 0; font-size: 24px; }
        .header .user-info { text-align: right; }
        .header .user-name { font-size: 18px; font-weight: bold; }
        .header .user-type { font-size: 14px; opacity: 0.9; }
        
        /* Navigation */
        .nav { background: #2c3e50; padding: 12px 30px; display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; }
        .nav-links a { color: white; text-decoration: none; margin-right: 20px; padding: 8px 15px; border-radius: 5px; transition: background 0.3s; }
        .nav-links a:hover { background: #34495e; }
        .logout-btn { background: #e74c3c; padding: 8px 20px; border-radius: 5px; }
        .logout-btn:hover { background: #c0392b; }
        
        /* Container */
        .container { max-width: 1400px; margin: 30px auto; padding: 0 20px; }
        
        /* Welcome Banner */
        .welcome-banner { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 40px; border-radius: 15px; margin-bottom: 30px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .welcome-banner h1 { font-size: 32px; margin-bottom: 10px; }
        .welcome-banner p { font-size: 16px; opacity: 0.9; margin-bottom: 20px; }
        .btn { display: inline-block; background: white; color: #667eea; padding: 12px 25px; border-radius: 8px; text-decoration: none; font-weight: bold; margin-right: 15px; transition: transform 0.3s; }
        .btn:hover { transform: translateY(-2px); }
        .btn-outline { background: transparent; border: 2px solid white; color: white; }
        .btn-outline:hover { background: white; color: #667eea; }
        
        /* Stats Cards */
        .stats { display: flex; gap: 20px; margin-bottom: 30px; flex-wrap: wrap; }
        .stat-card { background: white; padding: 25px; border-radius: 12px; flex: 1; min-width: 150px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.05); transition: transform 0.3s; }
        .stat-card:hover { transform: translateY(-3px); box-shadow: 0 5px 20px rgba(0,0,0,0.1); }
        .stat-card h3 { font-size: 36px; color: #667eea; margin-bottom: 5px; }
        .stat-card p { color: #666; font-size: 14px; }
        
        /* Sections */
        .section { background: white; border-radius: 12px; padding: 25px; margin-bottom: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .section h2 { color: #333; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 3px solid #667eea; display: inline-block; }
        
        /* Product/Service Grid */
        .product-grid, .service-grid { display: flex; flex-wrap: wrap; gap: 20px; margin-top: 20px; }
        .product-card, .service-card { background: #f8f9fa; border-radius: 10px; padding: 20px; width: calc(25% - 15px); transition: transform 0.3s; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        .product-card:hover, .service-card:hover { transform: translateY(-5px); box-shadow: 0 5px 15px rgba(0,0,0,0.15); }
        .product-card h3, .service-card h3 { color: #333; margin-bottom: 10px; font-size: 18px; }
        .product-card p, .service-card p { color: #666; font-size: 14px; margin-bottom: 10px; line-height: 1.4; }
        .price { font-size: 22px; color: #27ae60; font-weight: bold; margin: 10px 0; }
        .btn-small { background: #667eea; color: white; padding: 8px 15px; border-radius: 6px; text-decoration: none; display: inline-block; font-size: 13px; border: none; cursor: pointer; }
        .btn-small:hover { background: #5a67d8; }
        .view-all { text-align: right; margin-top: 15px; }
        .view-all a { color: #667eea; text-decoration: none; font-weight: bold; }
        
        @media (max-width: 1024px) {
            .product-card, .service-card { width: calc(33.33% - 14px); }
        }
        @media (max-width: 768px) {
            .product-card, .service-card { width: calc(50% - 10px); }
            .header { flex-direction: column; text-align: center; }
            .header .user-info { text-align: center; margin-top: 10px; }
            .nav { flex-direction: column; gap: 10px; }
            .nav-links { text-align: center; }
        }
        @media (max-width: 480px) {
            .product-card, .service-card { width: 100%; }
        }
    </style>
</head>
<body>

<!-- Header -->
<div class="header">
    <h2>? ConnectHub - Customer Portal</h2>
    <div class="user-info">
        <div class="user-name">Welcome, <%= user.getFullName() != null ? user.getFullName() : user.getUsername() %>!</div>
        <div class="user-type">(<%= customerTypeDisplay %>)</div>
    </div>
</div>

<!-- Navigation -->
<div class="nav">
    <div class="nav-links">
        <a href="dashboard.jsp">? Dashboard</a>
        <a href="searchProducts.jsp">? Browse Products</a>
        <a href="searchServices.jsp">?? Browse Services</a>
        <a href="myRequests">? My Requests</a>
    </div>
    <a href="../logout" class="logout-btn">? Logout</a>
</div>

<!-- Main Container -->
<div class="container">

    <!-- Welcome Banner -->
    <div class="welcome-banner">
        <h1>Welcome back, <%= user.getFullName() != null ? user.getFullName() : user.getUsername() %>!</h1>
        <p>Find the best products and services from trusted local suppliers and service providers.</p>
        <a href="searchProducts.jsp" class="btn">? Browse Products</a>
        <a href="searchServices.jsp" class="btn btn-outline">?? Browse Services</a>
    </div>

    <!-- Statistics -->
    <div class="stats">
        <div class="stat-card">
            <h3><%= products != null ? products.size() : 0 %></h3>
            <p>Products Available</p>
        </div>
        <div class="stat-card">
            <h3><%= services != null ? services.size() : 0 %></h3>
            <p>Services Available</p>
        </div>
        <div class="stat-card">
            <h3>24/7</h3>
            <p>Customer Support</p>
        </div>
    </div>

    <!-- Recent Products Section -->
    <div class="section">
        <h2>? Featured Products</h2>
        <div class="product-grid">
            <% if (recentProducts != null && !recentProducts.isEmpty()) {
                for (Product p : recentProducts) { %>
                    <div class="product-card">
                        <h3><%= p.getProductName() %></h3>
                        <p><%= p.getDescription() != null && p.getDescription().length() > 60 ? p.getDescription().substring(0, 60) + "..." : (p.getDescription() != null ? p.getDescription() : "No description") %></p>
                        <div class="price">R<%= String.format("%.2f", p.getPrice()) %></div>
                        <p>? Stock: <%= p.getStockQuantity() %> units</p>
                        <a href="productDetails.jsp?id=<%= p.getProductId() %>" class="btn-small">View Details</a>
                    </div>
            <%  }
              } else { %>
                <p style="color: #999;">No products available yet. Check back soon!</p>
            <% } %>
        </div>
        <% if (recentProducts != null && !recentProducts.isEmpty()) { %>
            <div class="view-all">
                <a href="searchProducts.jsp">View All Products ?</a>
            </div>
        <% } %>
    </div>

    <!-- Recent Services Section -->
    <div class="section">
        <h2>? Popular Services</h2>
        <div class="service-grid">
            <% if (recentServices != null && !recentServices.isEmpty()) {
                for (Service s : recentServices) { %>
                    <div class="service-card">
                        <h3><%= s.getServiceName() %></h3>
                        <p><%= s.getDescription() != null && s.getDescription().length() > 60 ? s.getDescription().substring(0, 60) + "..." : (s.getDescription() != null ? s.getDescription() : "No description") %></p>
                        <div class="price">R<%= String.format("%.2f", s.getPrice()) %></div>
                        <p>?? <%= s.getDuration() != null ? s.getDuration() : "Flexible" %></p>
                        <a href="serviceDetails.jsp?id=<%= s.getServiceId() %>" class="btn-small">View Details</a>
                    </div>
            <%  }
              } else { %>
                <p style="color: #999;">No services available yet. Check back soon!</p>
            <% } %>
        </div>
        <% if (recentServices != null && !recentServices.isEmpty()) { %>
            <div class="view-all">
                <a href="searchServices.jsp">View All Services ?</a>
            </div>
        <% } %>
    </div>
</div>

</body>
</html>