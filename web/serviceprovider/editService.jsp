<%@ page import="za.ac.tut.model.User" %>
<%@ page import="za.ac.tut.model.Service" %>
<%@ page import="za.ac.tut.model.ServiceDAO" %>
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
    
    int serviceId = Integer.parseInt(request.getParameter("id"));
    ServiceDAO serviceDAO = new ServiceDAO();
    Service service = serviceDAO.getServiceById(serviceId);
    
    if (service == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Service</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        input, textarea, select { width: 100%; padding: 8px; margin: 5px 0 15px 0; border: 1px solid #ddd; border-radius: 4px; }
        .btn-save { background: #28a745; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        .btn-cancel { background: #6c757d; color: white; padding: 10px 20px; border: none; cursor: pointer; text-decoration: none; display: inline-block; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Edit Service</h1>
        
        <form action="services" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="serviceId" value="<%= service.getServiceId() %>">
            
            <label>Service Name:</label>
            <input type="text" name="serviceName" value="<%= service.getServiceName() %>" required>
            
            <label>Description:</label>
            <textarea name="description" rows="4"><%= service.getDescription() != null ? service.getDescription() : "" %></textarea>
            
            <label>Price (R):</label>
            <input type="number" name="price" step="0.01" value="<%= service.getPrice() %>" required>
            
            <label>Category:</label>
            <select name="category">
                <option value="Tech Support" <%= "Tech Support".equals(service.getCategory()) ? "selected" : "" %>>Tech Support</option>
                <option value="Data Services" <%= "Data Services".equals(service.getCategory()) ? "selected" : "" %>>Data Services</option>
                <option value="Networking" <%= "Networking".equals(service.getCategory()) ? "selected" : "" %>>Networking</option>
                <option value="Web Services" <%= "Web Services".equals(service.getCategory()) ? "selected" : "" %>>Web Services</option>
                <option value="Consulting" <%= "Consulting".equals(service.getCategory()) ? "selected" : "" %>>Consulting</option>
            </select>
            
            <label>Duration:</label>
            <input type="text" name="duration" value="<%= service.getDuration() != null ? service.getDuration() : "" %>" placeholder="e.g., 2 hours">
            
            <br><br>
            <input type="submit" value="Save Changes" class="btn-save">
            <a href="services" class="btn-cancel">Cancel</a>
        </form>
    </div>
</body>
</html>