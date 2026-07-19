package za.ac.tut.model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {
    
    // ========== EXISTING METHOD ==========
    public List<Request> getAllRequests() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT r.*, c.full_name as customer_name, p.product_name, s.service_name " +
                     "FROM requests r " +
                     "LEFT JOIN users c ON r.customer_id = c.user_id " +
                     "LEFT JOIN products p ON r.product_id = p.product_id " +
                     "LEFT JOIN services s ON r.service_id = s.service_id " +
                     "ORDER BY r.request_date DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Request req = new Request();
                req.setRequestId(rs.getInt("request_id"));
                req.setCustomerId(rs.getInt("customer_id"));
                req.setSupplierId(rs.getInt("supplier_id"));
                req.setProviderId(rs.getInt("provider_id"));
                req.setProductId(rs.getInt("product_id"));
                req.setServiceId(rs.getInt("service_id"));
                req.setRequestType(rs.getString("request_type"));
                req.setQuantity(rs.getInt("quantity"));
                req.setMessage(rs.getString("message"));
                req.setStatus(rs.getString("status"));
                req.setRequestDate(rs.getTimestamp("request_date"));
                req.setCompletionDate(rs.getDate("completion_date"));
                requests.add(req);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // ========== ADD THIS METHOD - Insert new request ==========
    public boolean addRequest(Request request) {
        String sql = "INSERT INTO requests (customer_id, product_id, service_id, quantity, status, request_date) " +
                     "VALUES (?, ?, ?, ?, ?, NOW())";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, request.getCustomerId());
            
            // Handle product_id (0 means no product)
            if (request.getProductId() != 0) {
                pstmt.setInt(2, request.getProductId());
            } else {
                pstmt.setNull(2, Types.INTEGER);
            }
            
            // Handle service_id (0 means no service)
            if (request.getServiceId() != 0) {
                pstmt.setInt(3, request.getServiceId());
            } else {
                pstmt.setNull(3, Types.INTEGER);
            }
            
            pstmt.setInt(4, request.getQuantity());
            pstmt.setString(5, request.getStatus() != null ? request.getStatus() : "pending");
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                // Get the generated request ID
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    request.setRequestId(generatedKeys.getInt(1));
                }
                return true;
            }
            return false;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ========== ADD THIS METHOD - Update request status ==========
    public boolean updateRequestStatus(int requestId, String status) {
        String sql = "UPDATE requests SET status = ? WHERE request_id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, requestId);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ========== ADD THIS METHOD - Delete request ==========
    public boolean deleteRequest(int requestId) {
        String sql = "DELETE FROM requests WHERE request_id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, requestId);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ========== ADD THIS METHOD - Get requests by customer ==========
    public List<Request> getRequestsByCustomer(int customerId) {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE customer_id = ? ORDER BY request_date DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Request req = new Request();
                req.setRequestId(rs.getInt("request_id"));
                req.setCustomerId(rs.getInt("customer_id"));
                req.setSupplierId(rs.getInt("supplier_id"));
                req.setProviderId(rs.getInt("provider_id"));
                req.setProductId(rs.getInt("product_id"));
                req.setServiceId(rs.getInt("service_id"));
                req.setRequestType(rs.getString("request_type"));
                req.setQuantity(rs.getInt("quantity"));
                req.setMessage(rs.getString("message"));
                req.setStatus(rs.getString("status"));
                req.setRequestDate(rs.getTimestamp("request_date"));
                req.setCompletionDate(rs.getDate("completion_date"));
                requests.add(req);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // ========== ADD THIS METHOD - Get requests by product ==========
    public List<Request> getRequestsByProduct(int productId) {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE product_id = ? ORDER BY request_date DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, productId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Request req = new Request();
                req.setRequestId(rs.getInt("request_id"));
                req.setCustomerId(rs.getInt("customer_id"));
                req.setSupplierId(rs.getInt("supplier_id"));
                req.setProviderId(rs.getInt("provider_id"));
                req.setProductId(rs.getInt("product_id"));
                req.setServiceId(rs.getInt("service_id"));
                req.setRequestType(rs.getString("request_type"));
                req.setQuantity(rs.getInt("quantity"));
                req.setMessage(rs.getString("message"));
                req.setStatus(rs.getString("status"));
                req.setRequestDate(rs.getTimestamp("request_date"));
                req.setCompletionDate(rs.getDate("completion_date"));
                requests.add(req);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
}