<%@ page import="za.ac.tut.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Debug - Check User Type</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .info { background: #e3f2fd; padding: 15px; border-radius: 5px; margin: 10px 0; }
        .error { background: #ffebee; color: red; padding: 15px; border-radius: 5px; }
        .success { background: #e8f5e9; color: green; padding: 15px; border-radius: 5px; }
    </style>
</head>
<body>
    <h1>Session Debug Information</h1>
    
    <div class="info">
        <h3>Logged In User:</h3>
        <p><strong>Is user null?</strong> <%= loggedInUser == null ? "YES - NOT LOGGED IN" : "NO - LOGGED IN" %></p>
        
        <% if (loggedInUser != null) { %>
            <p><strong>User Name:</strong> <%= loggedInUser.getUsername() %></p>
            <p><strong>User Type:</strong> <%= loggedInUser.getUserType() %></p>
            <p><strong>User ID:</strong> <%= loggedInUser.getUserId() %></p>
            <p><strong>Email:</strong> <%= loggedInUser.getEmail() %></p>
            <p><strong>Full Name:</strong> <%= loggedInUser.getFullName() %></p>
            
            <% 
                String userType = loggedInUser.getUserType();
                if (userType == null) { 
            %>
                <div class="error">
                    <strong>PROBLEM:</strong> getUserType() returns NULL!<br>
                    The user type is not set in the database for this user.
                </div>
            <% } else if (userType.equals("admin")) { %>
                <div class="success">
                    <strong>SUCCESS:</strong> User type is "admin" - You should have access!
                </div>
            <% } else { %>
                <div class="error">
                    <strong>PROBLEM:</strong> User type is "<%= userType %>" not "admin"<br>
                    You logged in as a <%= userType %>, not an admin.
                </div>
            <% } %>
        <% } else { %>
            <div class="error">
                <strong>PROBLEM:</strong> You are NOT logged in!<br>
                Please <a href="../login.jsp">login here</a> as admin.
            </div>
        <% } %>
    </div>
    
    <div class="info">
        <h3>All Session Attributes:</h3>
        <ul>
            <%
                java.util.Enumeration<String> names = session.getAttributeNames();
                boolean hasAttributes = false;
                while(names.hasMoreElements()) {
                    hasAttributes = true;
                    String name = names.nextElement();
                    out.println("<li>" + name + " = " + session.getAttribute(name) + "</li>");
                }
                if (!hasAttributes) {
                    out.println("<li>No session attributes found</li>");
                }
            %>
        </ul>
    </div>
    
    <div class="info">
        <h3>Quick Fix Options:</h3>
        <ul>
            <li><a href="../login.jsp">Go to Login Page</a></li>
            <li><a href="../LogoutWeb">Logout and Login Again</a></li>
        </ul>
    </div>
</body>
</html>