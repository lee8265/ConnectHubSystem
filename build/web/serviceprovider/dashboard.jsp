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
    <title>Service Provider Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 0; background: #f5f5f5; }
        .header { background: #28a745; color: white; padding: 15px; text-align: center; }
        .nav { background: #333; overflow: hidden; }
        .nav a { float: left; color: white; padding: 14px 20px; text-decoration: none; }
        .nav a:hover { background: #575757; }
        .nav .right { float: right; }
        .container { max-width: 1200px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; }
        h2 { color: #28a745; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { background: #e8f5e9; padding: 20px; border-radius: 8px; flex: 1; text-align: center; }
        .stat-card h3 { margin: 0; font-size: 32px; color: #28a745; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #28a745; color: white; }
        tr:hover { background: #f5f5f5; }
        .btn { padding: 5px 10px; margin: 2px; cursor: pointer; border: none; border-radius: 3px; }
        .btn-edit { background: #ffc107; }
        .btn-delete { background: #dc3545; color: white; }
        .btn-add { background: #28a745; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .form-section { background: #f9f9f9; padding: 20px; border-radius: 8px; margin-top: 30px; }
        input, textarea, select { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ddd; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>ConnectHub - Service Provider Portal</h1>
        <p>Welcome, <%= loggedInUser.getFullName() != null ? loggedInUser.getFullName() : loggedInUser.getUsername() %></p>
    </div>
    
    <div class="nav">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="services">My Services</a>
        <a href="requests">Service Requests</a>
        <a href="../logout" class="right">Logout</a>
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
        
        <h2>Service Provider Dashboard</h2>
        
        <div class="stats">
            <div class="stat-card">
                <h3><%= services != null ? services.size() : 0 %></h3>
                <p>Services Offered</p>
            </div>
            <div class="stat-card">
                <h3>0</h3>
                <p>Pending Requests</p>
            </div>
            <div class="stat-card">
                <h3>0</h3>
                <p>Completed Jobs</p>
            </div>
            <div class="stat-card">
                <h3>R0</h3>
                <p>Total Earnings</p>
            </div>
        </div>
        
        <h3>My Services</h3>
        <table>
            <thead>
                <tr><th>ID</th><th>Service Name</th><th>Price</th><th>Duration</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
                <% if (services != null && !services.isEmpty()) { 
                    for (Service s : services) { %>
                        <tr>
                            <td><%= s.getServiceId() %></td>
                            <td><strong><%= s.getServiceName() %></strong></td>
                            <td>R<%= String.format("%.2f", s.getPrice()) %></td>
                            <td><%= s.getDuration() != null ? s.getDuration() : "-" %></td>
                            <td><%= s.isAvailable() ? "Available" : "Unavailable" %></td>
                            <td>
                                <button class="btn btn-edit" onclick="editService(<%= s.getServiceId() %>)">Edit</button>
                                <button class="btn btn-delete" onclick="deleteService(<%= s.getServiceId() %>)">Delete</button>
                            </td>
                        </tr>
                <%      } 
                  } else { %>
                    <tr><td colspan="6" style="text-align:center;">No services found. Add your first service below!</td></tr>
                <% } %>
            </tbody>
        </table>
        
        <!-- Add New Service Form -->
        <div class="form-section">
            <h3>Add New Service</h3>
            <form action="services" method="post">
                <input type="hidden" name="action" value="insert">
                
                <label>Service Name:</label>
                <input type="text" name="serviceName" placeholder="e.g., PC Repair, Web Design" required>
                
                <label>Description:</label>
                <textarea name="description" rows="3" placeholder="Describe what you offer..."></textarea>
                
                <label>Price (R):</label>
                <input type="number" name="price" step="0.01" placeholder="0.00" required>
                
                <label>Category:</label>
                <select name="category">
                    <option value="Tech Support">Tech Support</option>
                    <option value="Data Services">Data Services</option>
                    <option value="Networking">Networking</option>
                    <option value="Web Services">Web Services</option>
                    <option value="Consulting">Consulting</option>
                    <option value="Repair">Repair</option>
                    <option value="Training">Training</option>
                </select>
                
                <label>Duration:</label>
                <input type="text" name="duration" placeholder="e.g., 2 hours, 1 day, 30 minutes">
                
                <input type="submit" value="Add Service" class="btn-add">
            </form>
        </div>
    </div>
    
    <script>
        function editService(id) {
            window.location.href = "services?action=edit&id=" + id;
        }
        
        function deleteService(id) {
            if (confirm("Are you sure you want to delete this service?")) {
                window.location.href = "services?action=delete&id=" + id;
            }
        }
    </script>
</body>
</html>