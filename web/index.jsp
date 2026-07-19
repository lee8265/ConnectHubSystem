<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Connect Hub System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .header {
            background-color: #2c3e50;
            color: white;
            padding: 20px;
            text-align: center;
        }
        .nav {
            background-color: #34495e;
            padding: 10px;
            text-align: center;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
            padding: 5px 10px;
        }
        .nav a:hover {
            background-color: #2c3e50;
            border-radius: 5px;
        }
        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px;
            text-align: center;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .feature {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin: 20px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .features {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }
        .footer {
            background-color: #2c3e50;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }
        button {
            background-color: #3498db;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Connect Hub System</h1>
        <p>Connecting Suppliers, Service Providers and Customers</p>
    </div>
    
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
    </div>
    
    <div class="hero">
        <h2>Welcome to Connect Hub</h2>
        <p>Find products and services from local suppliers and service providers</p>
        <button onclick="location.href='register.jsp'">Get Started</button>
        <button onclick="location.href='login.jsp'" style="margin-left: 10px;">Login</button>
    </div>
    
    <div class="container">
        <h2 style="text-align: center;">What We Offer</h2>
        <div class="features">
            <div class="feature">
                <h3>For Suppliers</h3>
                <p>List your products and reach more customers</p>
            </div>
            <div class="feature">
                <h3>For Service Providers</h3>
                <p>Showcase your skills and find clients</p>
            </div>
            <div class="feature">
                <h3>For Customers</h3>
                <p>Find products and services easily</p>
            </div>
        </div>
    </div>
    
    <div class="footer">
        <p>&copy; 2024 Connect Hub System - Empowering South African Entrepreneurs</p>
    </div>
</body>
</html>