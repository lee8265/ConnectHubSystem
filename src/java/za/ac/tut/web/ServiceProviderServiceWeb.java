package za.ac.tut.web;

import za.ac.tut.model.Service;
import za.ac.tut.model.ServiceDAO;
import za.ac.tut.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/serviceprovider/services")
public class ServiceProviderServiceWeb extends HttpServlet {
    private ServiceDAO serviceDAO;
    
    @Override
    public void init() {
        serviceDAO = new ServiceDAO();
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
        
        String action = request.getParameter("action");
        
        // DELETE service
        if ("delete".equals(action)) {
            int serviceId = Integer.parseInt(request.getParameter("id"));
            if (serviceDAO.deleteService(serviceId)) {
                session.setAttribute("success", "Service deleted successfully");
            } else {
                session.setAttribute("error", "Failed to delete service");
            }
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        // EDIT - show edit page
        if ("edit".equals(action)) {
            int serviceId = Integer.parseInt(request.getParameter("id"));
            Service service = serviceDAO.getServiceById(serviceId);
            request.setAttribute("service", service);
            request.getRequestDispatcher("/serviceprovider/editService.jsp").forward(request, response);
            return;
        }
        
        response.sendRedirect("dashboard.jsp");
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
        
        String action = request.getParameter("action");
        String serviceName = request.getParameter("serviceName");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String category = request.getParameter("category");
        String duration = request.getParameter("duration");
        
        if ("update".equals(action)) {
            // UPDATE service
            int serviceId = Integer.parseInt(request.getParameter("serviceId"));
            Service service = new Service();
            service.setServiceId(serviceId);
            service.setServiceName(serviceName);
            service.setDescription(description);
            service.setPrice(price);
            service.setCategory(category);
            service.setDuration(duration);
            service.setProviderId(user.getUserId());
            
            if (serviceDAO.updateService(service)) {
                session.setAttribute("success", "Service updated successfully");
            } else {
                session.setAttribute("error", "Failed to update service");
            }
        } else {
            // INSERT new service
            Service service = new Service(user.getUserId(), serviceName, description, price, category, duration);
            if (serviceDAO.addService(service)) {
                session.setAttribute("success", "Service added successfully!");
            } else {
                session.setAttribute("error", "Failed to add service");
            }
        }
        
        response.sendRedirect("dashboard.jsp");
    }
}