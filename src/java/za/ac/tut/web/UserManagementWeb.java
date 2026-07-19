package za.ac.tut.web;

import za.ac.tut.model.User;
import za.ac.tut.model.UserDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/users")
public class UserManagementWeb extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() {
        userDAO = new UserDAO();
    }
    
    // LIST and DELETE users (GET)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("user");
        
        if (loggedUser == null || !loggedUser.getUserType().equals("Admin")) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        // DELETE user
        if ("delete".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("id"));
            if (userDAO.deleteUser(userId)) {
                session.setAttribute("success", "User deleted successfully");
            } else {
                session.setAttribute("error", "Failed to delete user");
            }
            response.sendRedirect("users");
            return;
        }
        // EDIT - get user for editing
        else if ("edit".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("id"));
            User user = userDAO.getUserById(userId);
            request.setAttribute("editUser", user);
            request.setAttribute("isEdit", true);
        }
        
        // LIST all users
        List<User> users = (List<User>) userDAO.getAllUsers();
        request.setAttribute("users", users);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }
    
    // UPDATE user (POST)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("user");
        
        if (loggedUser == null || !loggedUser.getUserType().equals("Admin")) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        int userId = Integer.parseInt(request.getParameter("userId"));
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        boolean isActive = request.getParameter("isActive") != null;
        
        User user = new User();
        user.setUserId(userId);
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        user.setActive(isActive);
        
        if (userDAO.updateUser(user)) {
            session.setAttribute("success", "User updated successfully");
        } else {
            session.setAttribute("error", "Failed to update user");
        }
        
        response.sendRedirect("users");
    }
}