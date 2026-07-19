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

public class Product {
    private int productId;
    private int supplierId;
    private String productName;
    private String description;
    private double price;
    private String category;
    private int stockQuantity;
    private Date dateAdded;
    private boolean isAvailable;
    
    public Product() {
    }
    
    public Product(int supplierId, String productName, String description, 
                   double price, String category, int stockQuantity) {
        this.supplierId = supplierId;
        this.productName = productName;
        this.description = description;
        this.price = price;
        this.category = category;
        this.stockQuantity = stockQuantity;
        this.isAvailable = true;
    }
    
    // Getters
    public int getProductId() { return productId; }
    public int getSupplierId() { return supplierId; }
    public String getProductName() { return productName; }
    public String getDescription() { return description; }
    public double getPrice() { return price; }
    public String getCategory() { return category; }
    public int getStockQuantity() { return stockQuantity; }
    public Date getDateAdded() { return dateAdded; }
    public boolean isAvailable() { return isAvailable; }
    
    // Setters
    public void setProductId(int productId) { this.productId = productId; }
    public void setSupplierId(int supplierId) { this.supplierId = supplierId; }
    public void setProductName(String productName) { this.productName = productName; }
    public void setDescription(String description) { this.description = description; }
    public void setPrice(double price) { this.price = price; }
    public void setCategory(String category) { this.category = category; }
    public void setStockQuantity(int stockQuantity) { this.stockQuantity = stockQuantity; }
    public void setDateAdded(Date dateAdded) { this.dateAdded = dateAdded; }
    public void setAvailable(boolean isAvailable) { this.isAvailable = isAvailable; }
}
