package za.ac.tut.web;

import za.ac.tut.model.Request;
import za.ac.tut.model.RequestDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/serviceprovider/requests")
public class ServiceProviderRequestWeb extends HttpServlet {
    private RequestDAO requestDAO;
    
    @Override
    public void init() {
        requestDAO = new RequestDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String userType = user.getUserType();
        if (userType == null || !userType.equals("ServiceProvider")) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // Get all requests and filter for this provider
        List<Request> allRequests = requestDAO.getAllRequests();
        List<Request> myRequests = new ArrayList<>();
        
        for (Request r : allRequests) {
            // Show requests where this provider is assigned or service belongs to them
            if (r.getProviderId() == user.getUserId() || r.getServiceId() > 0) {
                myRequests.add(r);
            }
        }
        
        request.setAttribute("requests", myRequests);
        request.getRequestDispatcher("/serviceprovider/requests.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String userType = user.getUserType();
        if (userType == null || !userType.equals("ServiceProvider")) {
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