<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Request" %>
<%@ page import="za.ac.tut.model.RequestDAO" %>
<%@ page import="java.util.*" %>

<%
    // FIXED: Use "user" not "loggedInUser" - matches LoginWeb.java
    User loggedInUser = (User) session.getAttribute("user");
    
    // Check if user is logged in
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    // Check if user is admin
    String userType = loggedInUser.getUserType();
    if (userType == null || !userType.equals("Admin")) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    // Get all requests
    RequestDAO requestDAO = new RequestDAO();
    List<Request> requests = requestDAO.getAllRequests();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Requests - Admin Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #007bff; color: white; padding: 15px; text-align: center; }
        .nav { background: #333; overflow: hidden; }
        .nav a { float: left; color: white; padding: 14px 20px; text-decoration: none; }
        .nav a:hover { background: #575757; }
        .nav .right { float: right; }
        .container { max-width: 1300px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #007bff; color: white; }
        .status-pending { color: orange; font-weight: bold; }
        .status-approved { color: green; font-weight: bold; }
        .status-completed { color: blue; font-weight: bold; }
        .status-cancelled { color: red; font-weight: bold; }
        .btn-update { background: #28a745; color: white; padding: 5px 10px; border: none; cursor: pointer; }
        .welcome { padding: 10px; text-align: right; background: #e9ecef; margin-bottom: 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>ConnectHub - Admin Portal</h1>
    </div>
    
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="products">Products</a>
        <a href="services">Services</a>
        <a href="requests">Requests</a>
        <a href="users">Users</a>
        <a href="../logout" class="right">Logout</a>
    </div>
    
    <div class="container">
        <div class="welcome">
            Welcome, <%= loggedInUser.getFullName() != null ? loggedInUser.getFullName() : loggedInUser.getUsername() %> (Admin)
        </div>
        
        <h1>Manage Customer Requests</h1>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Product ID</th>
                    <th>Service ID</th>
                    <th>Customer ID</th>
                    <th>Quantity</th>
                    <th>Status</th>
                    <th>Request Date</th>
                    <th>Update Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (requests != null && !requests.isEmpty()) { 
                    for (Request r : requests) { 
                        String statusClass = "";
                        String status = r.getStatus() != null ? r.getStatus() : "pending";
                        if (status.equals("pending")) statusClass = "status-pending";
                        else if (status.equals("approved")) statusClass = "status-approved";
                        else if (status.equals("completed")) statusClass = "status-completed";
                        else if (status.equals("cancelled")) statusClass = "status-cancelled";
                %>
                <tr>
                    <td><%= r.getRequestId() %></td>
                    <td><%= r.getProductId() != 0 ? r.getProductId() : "-" %></td>
                    <td><%= r.getServiceId() != 0 ? r.getServiceId() : "-" %></td>
                    <td><%= r.getCustomerId() %></td>
                    <td><%= r.getQuantity() %></td>
                    <td class="<%= statusClass %>"><%= status %></td>
                    <td><%= r.getRequestDate() != null ? r.getRequestDate() : "N/A" %></td>
                    <td>
                        <form action="requests" method="post" style="display:inline;">
                            <input type="hidden" name="requestId" value="<%= r.getRequestId() %>">
                            <select name="status">
                                <option value="pending" <%= status.equals("pending") ? "selected" : "" %>>Pending</option>
                                <option value="approved" <%= status.equals("approved") ? "selected" : "" %>>Approved</option>
                                <option value="completed" <%= status.equals("completed") ? "selected" : "" %>>Completed</option>
                                <option value="cancelled" <%= status.equals("cancelled") ? "selected" : "" %>>Cancelled</option>
                            </select>
                            <input type="submit" value="Update" class="btn-update">
                        </form>
                    </td>
                </tr>
                <%      } 
                  } else { %>
                    <tr><td colspan="8" style="text-align:center;">No requests found</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>