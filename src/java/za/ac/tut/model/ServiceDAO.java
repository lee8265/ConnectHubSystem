package za.ac.tut.model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServiceDAO {
    
    // INSERT service
    public boolean addService(Service service) {
        String sql = "INSERT INTO services (provider_id, service_name, description, price, category, duration) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, service.getProviderId());
            pstmt.setString(2, service.getServiceName());
            pstmt.setString(3, service.getDescription());
            pstmt.setDouble(4, service.getPrice());
            pstmt.setString(5, service.getCategory());
            pstmt.setString(6, service.getDuration());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // GET service by ID
    public Service getServiceById(int serviceId) {
        String sql = "SELECT * FROM services WHERE service_id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, serviceId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Service service = new Service();
                service.setServiceId(rs.getInt("service_id"));
                service.setProviderId(rs.getInt("provider_id"));
                service.setServiceName(rs.getString("service_name"));
                service.setDescription(rs.getString("description"));
                service.setPrice(rs.getDouble("price"));
                service.setCategory(rs.getString("category"));
                service.setDuration(rs.getString("duration"));
                service.setAvailable(rs.getBoolean("is_available"));
                return service;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // GET all services
    public List<Service> getAllServices() {
        List<Service> services = new ArrayList<>();
        String sql = "SELECT s.*, u.full_name as provider_name FROM services s JOIN users u ON s.provider_id = u.user_id";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Service service = new Service();
                service.setServiceId(rs.getInt("service_id"));
                service.setProviderId(rs.getInt("provider_id"));
                service.setServiceName(rs.getString("service_name"));
                service.setDescription(rs.getString("description"));
                service.setPrice(rs.getDouble("price"));
                service.setCategory(rs.getString("category"));
                service.setDuration(rs.getString("duration"));
                service.setAvailable(rs.getBoolean("is_available"));
                services.add(service);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }
    
    // UPDATE service
    public boolean updateService(Service service) {
        String sql = "UPDATE services SET service_name=?, description=?, price=?, category=?, duration=?, is_available=? WHERE service_id=?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, service.getServiceName());
            pstmt.setString(2, service.getDescription());
            pstmt.setDouble(3, service.getPrice());
            pstmt.setString(4, service.getCategory());
            pstmt.setString(5, service.getDuration());
            pstmt.setBoolean(6, service.isAvailable());
            pstmt.setInt(7, service.getServiceId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // DELETE service
    public boolean deleteService(int serviceId) {
        String sql = "DELETE FROM services WHERE service_id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, serviceId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // SEARCH services
    public List<Service> searchServices(String keyword, String category, Double maxPrice) {
        List<Service> services = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM services WHERE is_available = TRUE ");
        
        List<Object> params = new ArrayList<>();
        
        if (keyword != null && !keyword.isEmpty()) {
            sql.append("AND (service_name LIKE ? OR description LIKE ?) ");
            String searchPattern = "%" + keyword + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        if (category != null && !category.isEmpty()) {
            sql.append("AND category = ? ");
            params.add(category);
        }
        if (maxPrice != null) {
            sql.append("AND price <= ? ");
            params.add(maxPrice);
        }
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Service service = new Service();
                service.setServiceId(rs.getInt("service_id"));
                service.setProviderId(rs.getInt("provider_id"));
                service.setServiceName(rs.getString("service_name"));
                service.setDescription(rs.getString("description"));
                service.setPrice(rs.getDouble("price"));
                service.setCategory(rs.getString("category"));
                service.setDuration(rs.getString("duration"));
                service.setAvailable(rs.getBoolean("is_available"));
                services.add(service);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }
    
    // GET services by provider
    public List<Service> getServicesByProvider(int providerId) {
    List<Service> services = new ArrayList<>();
    String sql = "SELECT * FROM services WHERE provider_id = ?";
    
    try (Connection conn = DatabaseConfig.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setInt(1, providerId);
        ResultSet rs = pstmt.executeQuery();
        
        while (rs.next()) {
            Service service = new Service();
            service.setServiceId(rs.getInt("service_id"));
            service.setProviderId(rs.getInt("provider_id"));
            service.setServiceName(rs.getString("service_name"));
            service.setDescription(rs.getString("description"));
            service.setPrice(rs.getDouble("price"));
            service.setCategory(rs.getString("category"));
            service.setDuration(rs.getString("duration"));
            service.setAvailable(rs.getBoolean("is_available"));
            services.add(service);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return services;
}
    
    
}