<%@ page import="java.sql.*" %>
<%@ page import="za.ac.tut.model.DatabaseConfig" %>
<!DOCTYPE html>
<html>
<head><title>Test Database</title></head>
<body>
    <h1>Testing Local Database Connection</h1>
    <%
        try {
            Connection conn = DatabaseConfig.getConnection();
            out.println("<p style='color:green'> Connected to Database successfully!</p>");
            
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users");
            if (rs.next()) {
                out.println("<p>Total users in database: " + rs.getInt("count") + "</p>");
            }
            conn.close();
            out.println("<p>You can now login!</p>");
        } catch (Exception e) {
            out.println("<p style='color:red'> Database Error: " + e.getMessage() + "</p>");
        }
    %>
    <a href="login.jsp">Go to Login</a>
</body>
</html>