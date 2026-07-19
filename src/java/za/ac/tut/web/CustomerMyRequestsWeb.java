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

@WebServlet("/customer/myRequests")
public class CustomerMyRequestsWeb extends HttpServlet {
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
        if (userType == null || (!userType.equals("BusinessCustomer") && !userType.equals("IndividualCustomer"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        // Get all requests and filter for this customer
        List<Request> allRequests = requestDAO.getAllRequests();
        List<Request> myRequests = new ArrayList<>();
        
        for (Request r : allRequests) {
            if (r.getCustomerId() == user.getUserId()) {
                myRequests.add(r);
            }
        }
        
        request.setAttribute("requests", myRequests);
        request.getRequestDispatcher("/customer/myRequests.jsp").forward(request, response);
    }
}