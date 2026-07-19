/*package za.ac.tut.web;

import za.ac.tut.model.User;
import za.ac.tut.model.UserDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginWeb extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Debug output to GlassFish log
        System.out.println("=== LOGIN ATTEMPT ===");
        System.out.println("Username: " + username);
        System.out.println("Password: " + password);
        
        User user = userDAO.loginUser(username, password);
        
        if (user != null) {
            System.out.println("LOGIN SUCCESS for: " + username);
            System.out.println("User Type: " + user.getUserType());
            
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userType", user.getUserType());
            
            String redirectPage = "index.jsp";
            String userType = user.getUserType();
            
            if (userType != null) {
                if (userType.equals("Admin")) {
                    redirectPage = "admin/dashboard.jsp";
                } else if (userType.equals("Supplier")) {
                    redirectPage = "supplier/dashboard.jsp";
                } else if (userType.equals("ServiceProvider")) {
                    redirectPage = "serviceprovider/dashboard.jsp";
                } else if (userType.equals("Customer")) {
                    redirectPage = "customer/dashboard.jsp";
                }
            }
            
            System.out.println("Redirecting to: " + redirectPage);
            response.sendRedirect(redirectPage);
        } else {
            System.out.println("LOGIN FAILED for: " + username);
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
}*/
package za.ac.tut.web;

import za.ac.tut.model.User;
import za.ac.tut.model.UserDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginWeb extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        User user = userDAO.loginUser(username, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userType", user.getUserType());
            
            String userType = user.getUserType();
            String redirectPage = "index.jsp";
            
            // FIXED: Match your database ENUM values
            if (userType != null) {
                switch(userType) {
                    case "Admin":
                        redirectPage = "admin/dashboard.jsp";
                        break;
                    case "Supplier":
                        redirectPage = "supplier/dashboard.jsp";
                        break;
                    case "ServiceProvider":
                        redirectPage = "serviceprovider/dashboard.jsp";
                        break;
                    case "BusinessCustomer":
                    case "IndividualCustomer":
                        redirectPage = "customer/dashboard.jsp";
                        break;
                    default:
                        redirectPage = "index.jsp";
                        break;
                }
            }
            
            response.sendRedirect(redirectPage);
        } else {
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
}