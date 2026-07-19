package za.ac.tut.web;

import za.ac.tut.model.RequestDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/customer/cancelRequest")
public class CancelRequestWeb extends HttpServlet {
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
        
        int requestId = Integer.parseInt(request.getParameter("requestId"));
        
        if (requestDAO.updateRequestStatus(requestId, "cancelled")) {
            session.setAttribute("success", "Request cancelled successfully");
        } else {
            session.setAttribute("error", "Failed to cancel request");
        }
        
        response.sendRedirect("myRequests");
    }
}