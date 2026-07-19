/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.tut.model;

/**
 *
 * @author kgantsho
 */
import java.util.Date;

public class Request {
    private int requestId;
    private int customerId;
    private int supplierId;
    private int providerId;
    private int productId;
    private int serviceId;
    private String requestType;
    private int quantity;
    private String message;
    private String status;
    private Date requestDate;
    private Date completionDate;
    
    public Request() {
    }
    
    // Getters
    public int getRequestId() { return requestId; }
    public int getCustomerId() { return customerId; }
    public int getSupplierId() { return supplierId; }
    public int getProviderId() { return providerId; }
    public int getProductId() { return productId; }
    public int getServiceId() { return serviceId; }
    public String getRequestType() { return requestType; }
    public int getQuantity() { return quantity; }
    public String getMessage() { return message; }
    public String getStatus() { return status; }
    public Date getRequestDate() { return requestDate; }
    public Date getCompletionDate() { return completionDate; }
    
    // Setters
    public void setRequestId(int requestId) { this.requestId = requestId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
    public void setSupplierId(int supplierId) { this.supplierId = supplierId; }
    public void setProviderId(int providerId) { this.providerId = providerId; }
    public void setProductId(int productId) { this.productId = productId; }
    public void setServiceId(int serviceId) { this.serviceId = serviceId; }
    public void setRequestType(String requestType) { this.requestType = requestType; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public void setMessage(String message) { this.message = message; }
    public void setStatus(String status) { this.status = status; }
    public void setRequestDate(Date requestDate) { this.requestDate = requestDate; }
    public void setCompletionDate(Date completionDate) { this.completionDate = completionDate; }
}