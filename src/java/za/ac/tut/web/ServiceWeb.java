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

@WebServlet("/admin/services")
public class ServiceWeb extends HttpServlet {
    private ServiceDAO serviceDAO;
    
    @Override
    public void init() {
        serviceDAO = new ServiceDAO();
    }
    
    // LIST, DELETE, EDIT (GET)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Admin")) {
            response.sendRedirect("../login.jsp");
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
            response.sendRedirect("services");
            return;
        } 
        // EDIT - get service for editing
        else if ("edit".equals(action)) {
            int serviceId = Integer.parseInt(request.getParameter("id"));
            Service service = serviceDAO.getServiceById(serviceId);
            request.setAttribute("service", service);
            request.setAttribute("isEdit", true);
        }
        
        // LIST all services
        List<Service> services = serviceDAO.getAllServices();
        request.setAttribute("services", services);
        request.getRequestDispatcher("/admin/services.jsp").forward(request, response);
    }
    
    // INSERT and UPDATE (POST)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !user.getUserType().equals("Admin")) {
            response.sendRedirect("../login.jsp");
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
            
            if (serviceDAO.updateService(service)) {
                session.setAttribute("success", "Service updated successfully");
            } else {
                session.setAttribute("error", "Failed to update service");
            }
        } else {
            // INSERT service
            Service service = new Service(2, serviceName, description, price, category, duration);
            if (serviceDAO.addService(service)) {
                session.setAttribute("success", "Service added successfully");
            } else {
                session.setAttribute("error", "Failed to add service");
            }
        }
        
        response.sendRedirect("services");
    }
}