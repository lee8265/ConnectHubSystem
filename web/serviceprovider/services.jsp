<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Service" %>
<%@ page import="za.ac.tut.model.ServiceDAO" %>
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
    
    ServiceDAO serviceDAO = new ServiceDAO();
    List<Service> services = serviceDAO.getServicesByProvider(loggedInUser.getUserId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Services</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .nav { background: #333; padding: 10px; margin-bottom: 20px; }
        .nav a { color: white; margin-right: 15px; text-decoration: none; }
        .container { max-width: 1200px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #28a745; color: white; }
        .btn-edit { background: #ffc107; padding: 5px 10px; border: none; cursor: pointer; }
        .btn-delete { background: #dc3545; color: white; padding: 5px 10px; border: none; cursor: pointer; }
        .btn-back { background: #6c757d; color: white; padding: 10px 20px; border: none; cursor: pointer; margin-bottom: 20px; }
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
        <button class="btn-back" onclick="location.href='dashboard.jsp'">? Back to Dashboard</button>
        
        <h1>My Services</h1>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Service Name</th>
                    <th>Description</th>
                    <th>Price</th>
                    <th>Category</th>
                    <th>Duration</th>
                    <th>Availability</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% if (services != null && !services.isEmpty()) {
                    for (Service s : services) { %>
                        <tr>
                            <td><%= s.getServiceId() %></td>
                            <td><strong><%= s.getServiceName() %></strong></td>
                            <td><%= s.getDescription() != null ? s.getDescription() : "-" %></td>
                            <td>R<%= String.format("%.2f", s.getPrice()) %></td>
                            <td><%= s.getCategory() != null ? s.getCategory() : "-" %></td>
                            <td><%= s.getDuration() != null ? s.getDuration() : "-" %></td>
                            <td><%= s.isAvailable() ? " Available" : "Unavailable" %></td>
                            <td>
                                <button class="btn-edit" onclick="editService(<%= s.getServiceId() %>)">Edit</button>
                                <button class="btn-delete" onclick="deleteService(<%= s.getServiceId() %>)">Delete</button>
                            </td>
                        </tr>
                <%      }
                  } else { %>
                    <td><td colspan="8" style="text-align:center;">No services found</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
    
    <script>
        function editService(id) {
            window.location.href = "editService.jsp?id=" + id;
        }
        
        function deleteService(id) {
            if (confirm("Delete this service?")) {
                window.location.href = "services?action=delete&id=" + id;
            }
        }
    </script>
</body>
</html>