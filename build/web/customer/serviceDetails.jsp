<%@page import="za.ac.tut.model.Service"%>
<%@page import="za.ac.tut.model.ServiceDAO"%>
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
    
    int serviceId = Integer.parseInt(request.getParameter("id"));
    ServiceDAO serviceDAO = new ServiceDAO();
    Service service = serviceDAO.getServiceById(serviceId);
    
    if(service == null) {
        response.sendRedirect("searchServices.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Service Details - ConnectHub</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .nav { background: #34495e; padding: 10px 20px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1000px; margin: 30px auto; padding: 20px; background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .service-image { text-align: center; margin-bottom: 20px; }
        .service-image span { font-size: 100px; }
        .service-name { font-size: 28px; color: #2c3e50; margin-bottom: 10px; }
        .price { font-size: 32px; color: #27ae60; font-weight: bold; margin: 15px 0; }
        .description { color: #666; line-height: 1.6; margin: 15px 0; }
        .info-row { display: flex; padding: 10px 0; border-bottom: 1px solid #eee; }
        .info-label { width: 150px; font-weight: bold; color: #555; }
        .info-value { flex: 1; color: #333; }
        .btn-request { background: #27ae60; color: white; padding: 12px 30px; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; margin-top: 20px; }
        .btn-request:hover { background: #219a52; }
        .btn-back { background: #95a5a6; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; margin-right: 10px; }
        .btn-back:hover { background: #7f8c8d; }
        .available { color: green; font-weight: bold; }
        .unavailable { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <div class="header">
        <h2>️ ConnectHub - Service Details</h2>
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
        <a href="searchServices.jsp" class="btn-back">← Back to Services</a>
        
        <div class="service-image">
            <span>️</span>
        </div>
        
        <h1 class="service-name"><%= service.getServiceName() %></h1>
        
        <div class="price">R<%= String.format("%.2f", service.getPrice()) %></div>
        
        <div class="description">
            <h3>Description:</h3>
            <p><%= service.getDescription() != null ? service.getDescription() : "No description available." %></p>
        </div>
        
        <div class="info-row">
            <div class="info-label">Category:</div>
            <div class="info-value"><%= service.getCategory() != null ? service.getCategory() : "General" %></div>
        </div>
        
        <div class="info-row">
            <div class="info-label">Duration:</div>
            <div class="info-value"><%= service.getDuration() != null ? service.getDuration() : "To be confirmed" %></div>
        </div>
        
        <div class="info-row">
            <div class="info-label">Availability:</div>
            <div class="info-value">
                <% if(service.isAvailable()) { %>
                    <span class="available">Available</span>
                <% } else { %>
                    <span class="unavailable" Currently Unavailable</span>
                <% } %>
            </div>
        </div>
        
        <div class="info-row">
            <div class="info-label">Service ID:</div>
            <div class="info-value"><%= service.getServiceId() %></div>
        </div>
        
        <% if(service.isAvailable()) { %>
            <div style="margin-top: 30px;">
                <button class="btn-request" onclick="requestService()"> Request This Service</button>
            </div>
        <% } else { %>
            <div style="margin-top: 30px; padding: 15px; background: #f8d7da; color: #721c24; border-radius: 5px;">
                ⚠️ This service is currently unavailable. Please check back later.
            </div>
        <% } %>
    </div>
    <button class="btn-request" onclick="requestService()"> Request This Service</button>

<script>
    function requestService() {
        if(confirm("Would you like to request this service?")) {
            window.location.href = "requestService?serviceId=<%= service.getServiceId() %>";
        }
    }
</script>
</body>
</html>