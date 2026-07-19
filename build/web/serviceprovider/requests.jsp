<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Request" %>
<%@ page import="za.ac.tut.model.RequestDAO" %>
<%@ page import="java.util.*" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String userType = loggedInUser.getUserType();
    if (userType == null || !userType.equals("ServiceProvider")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    RequestDAO requestDAO = new RequestDAO();
    List<Request> allRequests = requestDAO.getAllRequests();
    
    // Filter requests for this provider
    List<Request> myRequests = new ArrayList<>();
    for (Request r : allRequests) {
        if (r.getProviderId() == loggedInUser.getUserId() || r.getServiceId() > 0) {
            myRequests.add(r);
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Service Requests</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .nav { background: #333; padding: 10px; margin-bottom: 20px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #28a745; color: white; }
        .status-pending { color: orange; font-weight: bold; }
        .status-approved { color: green; font-weight: bold; }
        .status-completed { color: blue; font-weight: bold; }
        .status-cancelled { color: red; font-weight: bold; }
        .btn-update { background: #28a745; color: white; padding: 5px 10px; border: none; cursor: pointer; }
        .btn-back { background: #6c757d; color: white; padding: 10px 20px; border: none; cursor: pointer; margin-bottom: 20px; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="services">My Services</a>
        <a href="requests">Service Requests</a>
        <a href="../logout">Logout</a>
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
        
        <button class="btn-back" onclick="location.href='dashboard.jsp'">? Back to Dashboard</button>
        
        <h1>Service Requests</h1>
        
        <table>
            <thead>
                <tr>
                    <th>Request ID</th>
                    <th>Customer ID</th>
                    <th>Service ID</th>
                    <th>Quantity</th>
                    <th>Status</th>
                    <th>Request Date</th>
                    <th>Update Status</th>
                </tr>
            </thead>
            <tbody>
                <% if (myRequests != null && !myRequests.isEmpty()) { 
                    for (Request r : myRequests) { 
                        String statusClass = "";
                        String status = r.getStatus() != null ? r.getStatus() : "pending";
                        if (status.equals("pending")) statusClass = "status-pending";
                        else if (status.equals("approved")) statusClass = "status-approved";
                        else if (status.equals("completed")) statusClass = "status-completed";
                        else if (status.equals("cancelled")) statusClass = "status-cancelled";
                %>
                <tr>
                    <td><%= r.getRequestId() %></td>
                    <td><%= r.getCustomerId() %></td>
                    <td><%= r.getServiceId() != 0 ? r.getServiceId() : "-" %></td>
                    <td><%= r.getQuantity() %></td>
                    <td class="<%= statusClass %>"><%= status %></td>
                    <td><%= r.getRequestDate() != null ? r.getRequestDate() : "N/A" %></td>
                    <td>
                        <form action="requests" method="post">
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
                    <tr><td colspan="7" style="text-align:center;">No service requests found</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>