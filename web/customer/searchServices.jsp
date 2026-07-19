<%@page import="za.ac.tut.model.Service"%>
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
    List<Service> services = (List<Service>) request.getAttribute("services");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Browse Services - Customer</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px; display: flex; justify-content: space-between; align-items: center; }
        .nav { background: #34495e; padding: 10px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; }
        .search-form { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 20px; padding: 15px; background: #f8f9fa; border-radius: 8px; }
        .search-form input, .search-form select { padding: 10px; border: 1px solid #ddd; border-radius: 5px; flex: 1; }
        button { background: #3498db; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .service { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; }
        .price { color: #27ae60; font-size: 20px; font-weight: bold; }
        .btn-small { background: #27ae60; color: white; padding: 8px 15px; text-decoration: none; border-radius: 5px; display: inline-block; margin-top: 10px; border: none; cursor: pointer; }
        .btn-small:hover { background: #219a52; }
        .btn-details { background: #3498db; margin-right: 10px; }
        .btn-details:hover { background: #2980b9; }
        .unavailable { background: #95a5a6; cursor: not-allowed; }
    </style>
</head>
<body>
    <div class="header">
        <h2>️ Browse Services</h2>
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
        <h3>Find Services</h3>
        <form action="searchServices" method="GET" class="search-form">
            <input type="text" name="keyword" placeholder="Search by name...">
            <input type="text" name="category" placeholder="Category">
            <input type="number" name="maxPrice" placeholder="Max Price" step="0.01">
            <button type="submit">🔍 Search</button>
        </form>
        
        <% if(services != null && !services.isEmpty()) { %>
            <h3> Results (<%= services.size() %> services)</h3>
            <% for(Service s : services) { %>
                <div class="service">
                    <h4><%= s.getServiceName() %></h4>
                    <p><%= s.getDescription() != null ? s.getDescription() : "No description" %></p>
                    <p><strong>Category:</strong> <%= s.getCategory() != null ? s.getCategory() : "General" %></p>
                    <p><strong>Duration:</strong> <%= s.getDuration() != null ? s.getDuration() : "Flexible" %></p>
                    <p class="price">R<%= String.format("%.2f", s.getPrice()) %></p>
                    
                    <a href="serviceDetails.jsp?id=<%= s.getServiceId() %>" class="btn-small btn-details">View Details</a>
                    
                    <% if(s.isAvailable()) { %>
                        <button class="btn-small" onclick="requestService(<%= s.getServiceId() %>, '<%= s.getServiceName() %>')">Request This Service</button>
                    <% } else { %>
                        <button class="btn-small unavailable" disabled>Currently Unavailable</button>
                    <% } %>
                </div>
            <% } %>
        <% } else if(services != null) { %>
        <p> No services found. Try different search terms.</p>
        <% } else { %>
            <p> Enter search criteria above to find services.</p>
        <% } %>
    </div>
    
    <script>
        function requestService(serviceId, serviceName) {
            if (confirm("Would you like to request: " + serviceName + "?")) {
                window.location.href = "requestService?serviceId=" + serviceId;
            }
        }
    </script>
</body>
</html>