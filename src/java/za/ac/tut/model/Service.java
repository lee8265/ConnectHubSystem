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

public class Service {
    private int serviceId;
    private int providerId;
    private String serviceName;
    private String description;
    private double price;
    private String category;
    private String duration;
    private Date dateAdded;
    private boolean isAvailable;
    
    public Service() {
    }
    
    public Service(int providerId, String serviceName, String description, 
                   double price, String category, String duration) {
        this.providerId = providerId;
        this.serviceName = serviceName;
        this.description = description;
        this.price = price;
        this.category = category;
        this.duration = duration;
        this.isAvailable = true;
    }
    
    // Getters
    public int getServiceId() { return serviceId; }
    public int getProviderId() { return providerId; }
    public String getServiceName() { return serviceName; }
    public String getDescription() { return description; }
    public double getPrice() { return price; }
    public String getCategory() { return category; }
    public String getDuration() { return duration; }
    public Date getDateAdded() { return dateAdded; }
    public boolean isAvailable() { return isAvailable; }
    
    // Setters
    public void setServiceId(int serviceId) { this.serviceId = serviceId; }
    public void setProviderId(int providerId) { this.providerId = providerId; }
    public void setServiceName(String serviceName) { this.serviceName = serviceName; }
    public void setDescription(String description) { this.description = description; }
    public void setPrice(double price) { this.price = price; }
    public void setCategory(String category) { this.category = category; }
    public void setDuration(String duration) { this.duration = duration; }
    public void setDateAdded(Date dateAdded) { this.dateAdded = dateAdded; }
    public void setAvailable(boolean isAvailable) { this.isAvailable = isAvailable; }
}
