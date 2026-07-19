<%@page import="za.ac.tut.model.Service"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User user = (User) session.getAttribute("user");
    if(user == null || !user.getUserType().equals("Admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    List<Service> services = (List<Service>) request.getAttribute("services");
    Service editService = (Service) request.getAttribute("service");
    boolean isEdit = request.getAttribute("isEdit") != null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Services - Admin</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px; margin-bottom: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .card { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #34495e; color: white; }
        input, textarea, select { width: 100%; padding: 8px; margin: 5px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { background: #3498db; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .nav-links a { color: white; text-decoration: none; margin-left: 15px; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Admin - Service Management</h2>
        <div class="nav-links">
    <a href="dashboard.jsp">Dashboard</a>
    <a href="products">Products</a>
    <a href="services">Services</a>
    <a href="requests">Requests</a>
    <a href="users">Users</a>
    <a href="../logout">Logout</a>
</div>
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
        
        <!-- Form for INSERT or UPDATE -->
        <div class="card">
            <h3><%= isEdit ? "Edit Service" : "Add New Service" %></h3>
            <form action="services" method="POST">
                <% if(isEdit) { %>
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="serviceId" value="<%= editService.getServiceId() %>">
                <% } else { %>
                    <input type="hidden" name="action" value="insert">
                <% } %>
                <input type="text" name="serviceName" placeholder="Service Name" value="<%= isEdit ? editService.getServiceName() : "" %>" required>
                <textarea name="description" rows="3" placeholder="Service Description"><%= isEdit ? editService.getDescription() : "" %></textarea>
                <input type="number" step="0.01" name="price" placeholder="Price (R)" value="<%= isEdit ? editService.getPrice() : "" %>" required>
                <input type="text" name="category" placeholder="Category" value="<%= isEdit ? editService.getCategory() : "" %>">
                <input type="text" name="duration" placeholder="Duration (e.g., 2 hours, 1 day)" value="<%= isEdit ? editService.getDuration() : "" %>">
                <button type="submit"><%= isEdit ? "Update Service" : "Add Service" %></button>
                <% if(isEdit) { %>
                    <a href="services" style="margin-left: 10px;">Cancel</a>
                <% } %>
            </form>
        </div>
        
        <!-- Table to LIST all services -->
        <div class="card">
            <h3>All Services</h3>
            <table border="1" style="width:100%; border-collapse: collapse;">
                <tr style="background-color: #34495e; color: white;">
                    <th>ID</th>
                    <th>Service Name</th>
                    <th>Description</th>
                    <th>Price</th>
                    <th>Category</th>
                    <th>Duration</th>
                    <th>Actions</th>
                </tr>
                <% if(services != null && !services.isEmpty()) {
                    for(Service s : services) { %>
                        <tr>
                            <td><%= s.getServiceId() %></td>
                            <td><%= s.getServiceName() %></td>
                            <td><%= s.getDescription() %></td>
                            <td>R<%= s.getPrice() %></td>
                            <td><%= s.getCategory() %></td>
                            <td><%= s.getDuration() %></td>
                            <td>
                                <a href="services?action=edit&id=<%= s.getServiceId() %>" style="background:#f39c12; color:white; padding:5px 10px; text-decoration:none; border-radius:3px;">Edit</a>
                                <a href="services?action=delete&id=<%= s.getServiceId() %>" style="background:#e74c3c; color:white; padding:5px 10px; text-decoration:none; border-radius:3px; margin-left:5px;" onclick="return confirm('Delete this service?')">Delete</a>
                            </td>
                        </tr>
                <%  }
                } else { %>
                    <tr>
                        <td colspan="7" style="text-align: center;">No services found</td>
                    </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>