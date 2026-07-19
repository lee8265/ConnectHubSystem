<%@page import="za.ac.tut.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // FIXED: Use "user" not "loggedInUser"
    User user = (User) session.getAttribute("user");
    if(user == null || !user.getUserType().equals("Admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px; margin-bottom: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .card { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; text-align: center; display: inline-block; width: 200px; margin: 10px; }
        .nav-links a { color: white; text-decoration: none; margin-left: 15px; }
        a { text-decoration: none; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Admin Dashboard - Welcome <%= user.getFullName() %>!</h2>
        <div class="nav-links">
    <a href="dashboard.jsp">Home</a>
    <a href="products">Products</a>
    <a href="services">Services</a>
    <a href="requests">Requests</a>
    <a href="users">Users</a>
    <a href="../logout">Logout</a>
</div>
    </div>
    
    <div class="container">
        <div class="card">
            <h3>Products</h3>
            <p>Manage all products</p>
            <a href="products.jsp">Go →</a>
        </div>
        <div class="card">
            <h3>Users</h3>
            <p>Manage all users</p>
            <a href="users.jsp">Go →</a>
        </div>
        <div class="card">
            <h3>Requests</h3>
            <p>Manage customer requests</p>
            <a href="requests.jsp">Go →</a>
        </div>
    </div>
</body>
</html>
