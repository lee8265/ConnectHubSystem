package za.ac.tut.web;

import za.ac.tut.model.Request;
import za.ac.tut.model.RequestDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/customer/requestProduct")
public class RequestProductWeb extends HttpServlet {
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
        
        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        Request newRequest = new Request();
        newRequest.setCustomerId(user.getUserId());
        newRequest.setProductId(productId);
        newRequest.setQuantity(quantity);
        newRequest.setStatus("pending");
        
        if (requestDAO.addRequest(newRequest)) {
            session.setAttribute("success", "Product request submitted successfully!");
        } else {
            session.setAttribute("error", "Failed to submit request.");
        }
        
        response.sendRedirect("myRequests");
    }
}