<%@page import="za.ac.tut.model.User"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User loggedUser = (User) session.getAttribute("user");
    if(loggedUser == null || !loggedUser.getUserType().equals("Admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
    List<User> users = (List<User>) request.getAttribute("users");
    User editUser = (User) request.getAttribute("editUser");
    boolean isEdit = request.getAttribute("isEdit") != null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Users - Admin</title>
    <style>
        body { font-family: Arial; margin: 0; padding: 20px; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 15px; margin-bottom: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .card { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #34495e; color: white; }
        input, select { width: 100%; padding: 8px; margin: 5px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { background: #3498db; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }
        .success { background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 10px; }
        .nav-links a { color: white; text-decoration: none; margin-left: 15px; }
        .active-badge { color: green; font-weight: bold; }
        .inactive-badge { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Admin - User Management</h2>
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
        
        <!-- Edit User Form (appears when editing) -->
        <% if(isEdit && editUser != null) { %>
        <div class="card">
            <h3>Edit User: <%= editUser.getUsername() %></h3>
            <form action="users" method="POST">
                <input type="hidden" name="userId" value="<%= editUser.getUserId() %>">
                <input type="text" name="fullName" value="<%= editUser.getFullName() %>" placeholder="Full Name" required>
                <input type="email" name="email" value="<%= editUser.getEmail() %>" placeholder="Email" required>
                <input type="text" name="phone" value="<%= editUser.getPhone() %>" placeholder="Phone">
                <textarea name="address" rows="2" placeholder="Address"><%= editUser.getAddress() %></textarea>
                <label>
                    <input type="checkbox" name="isActive" <%= editUser.isActive() ? "checked" : "" %>> Active Account
                </label>
                <button type="submit">Update User</button>
                <a href="users" style="margin-left: 10px;">Cancel</a>
            </form>
        </div>
        <% } %>
        
        <!-- Users List Table -->
        <div class="card">
            <h3>All Users</h3>
            <table border="1" style="width:100%; border-collapse: collapse;">
                <tr style="background-color: #34495e; color: white;">
                    <th>ID</th>
                    <th>Username</th>
                    <th>Full Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>User Type</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                <% if(users != null && !users.isEmpty()) {
                    for(User u : users) { %>
                        <tr>
                            <td><%= u.getUserId() %></td>
                            <td><%= u.getUsername() %></td>
                            <td><%= u.getFullName() %></td>
                            <td><%= u.getEmail() %></td>
                            <td><%= u.getPhone() %></td>
                            <td><%= u.getUserType() %></td>
                            <td>
                                <% if(u.isActive()) { %>
                                    <span class="active-badge">Active</span>
                                <% } else { %>
                                    <span class="inactive-badge">Inactive</span>
                                <% } %>
                            </td>
                            <td>
                                <a href="users?action=edit&id=<%= u.getUserId() %>" style="background:#f39c12; color:white; padding:5px 10px; text-decoration:none; border-radius:3px;">Edit</a>
                                <% if(u.getUserId() != loggedUser.getUserId()) { %>
                                    <a href="users?action=delete&id=<%= u.getUserId() %>" style="background:#e74c3c; color:white; padding:5px 10px; text-decoration:none; border-radius:3px; margin-left:5px;" onclick="return confirm('Delete this user?')">Delete</a>
                                <% } %>
                            </td>
                        </tr>
                <%  }
                } else { %>
                    <tr>
                        <td colspan="8" style="text-align: center;">No users found</td>
                    </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>