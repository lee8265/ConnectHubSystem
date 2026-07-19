package za.ac.tut.web;

import za.ac.tut.model.Request;
import za.ac.tut.model.RequestDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/requests")
public class RequestWeb extends HttpServlet {
    private RequestDAO requestDAO;
    
    @Override
    public void init() {
        requestDAO = new RequestDAO();
    }
    
    // LIST requests (GET)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        // FIXED: Use "user" not "loggedInUser"
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Admin")) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // LIST all requests
        List<Request> requests = requestDAO.getAllRequests();
        request.setAttribute("requests", requests);
        request.getRequestDispatcher("/admin/requests.jsp").forward(request, response);
    }
    
    // UPDATE request status (POST)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Admin")) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        int requestId = Integer.parseInt(request.getParameter("requestId"));
        String status = request.getParameter("status");
        
        if (requestDAO.updateRequestStatus(requestId, status)) {
            session.setAttribute("success", "Request status updated successfully");
        } else {
            session.setAttribute("error", "Failed to update status");
        }
        
        response.sendRedirect("requests");
    }
}