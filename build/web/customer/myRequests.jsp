<%@page import="za.ac.tut.model.Request"%>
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
    
    List<Request> requests = (List<Request>) request.getAttribute("requests");
    String successMsg = (String) session.getAttribute("success");
    String errorMsg = (String) session.getAttribute("error");
    
    // Clear messages after reading
    session.removeAttribute("success");
    session.removeAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Requests - Customer</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .nav { background: #34495e; padding: 10px 20px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #3498db; color: white; }
        .status-pending { color: orange; font-weight: bold; }
        .status-approved { color: green; font-weight: bold; }
        .status-completed { color: blue; font-weight: bold; }
        .status-cancelled { color: red; font-weight: bold; }
        .btn-cancel { background: #dc3545; color: white; padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; }
        .btn-cancel:hover { background: #c82333; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 15px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 15px; }
        .no-requests { text-align: center; padding: 40px; color: #666; }
        .no-requests a { color: #3498db; text-decoration: none; }
    </style>
</head>
<body>
    <div class="header">
        <h2> My Requests</h2>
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
        <h3>Your Request History</h3>
        
        <% if(successMsg != null) { %>
            <div class="success">✅ <%= successMsg %></div>
        <% } %>
        <% if(errorMsg != null) { %>
            <div class="error">error <%= errorMsg %></div>
        <% } %>
        
        <% if(requests != null && !requests.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>Request ID</th>
                        <th>Type</th>
                        <th>Item ID</th>
                        <th>Quantity</th>
                        <th>Status</th>
                        <th>Request Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Request r : requests) { 
                        String statusClass = "";
                        String status = r.getStatus() != null ? r.getStatus() : "pending";
                        if(status.equals("pending")) statusClass = "status-pending";
                        else if(status.equals("approved")) statusClass = "status-approved";
                        else if(status.equals("completed")) statusClass = "status-completed";
                        else if(status.equals("cancelled")) statusClass = "status-cancelled";
                        
                        String itemType = r.getProductId() != 0 ? "Product" : "Service";
                        int itemId = r.getProductId() != 0 ? r.getProductId() : r.getServiceId();
                    %>
                        <tr>
                            <td><%= r.getRequestId() %></td>
                            <td><%= itemType %></td>
                            <td><%= itemId %></td>
                            <td><%= r.getQuantity() %></td>
                            <td class="<%= statusClass %>"><%= status %></td>
                            <td><%= r.getRequestDate() != null ? r.getRequestDate() : "N/A" %></td>
                            <td>
                                <% if(status.equals("pending")) { %>
                                    <button class="btn-cancel" onclick="cancelRequest(<%= r.getRequestId() %>)">Cancel</button>
                                <% } else { %>
                                    -
                                <% } %>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="no-requests">
                <p>📭 You have no requests yet.</p>
                <p><a href="searchProducts.jsp">Browse Products</a> or <a href="searchServices.jsp">Browse Services</a> to make a request.</p>
            </div>
        <% } %>
    </div>
    
    <script>
        function cancelRequest(requestId) {
            if(confirm("Are you sure you want to cancel this request?")) {
                window.location.href = "cancelRequest?requestId=" + requestId;
            }
        }
    </script>
</body>
</html>