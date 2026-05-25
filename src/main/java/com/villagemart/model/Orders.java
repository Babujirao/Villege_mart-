package com.villagemart.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "orders")
public class Orders {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String orderId;

    private double totalAmount;

    private String status;

    private String paymentMethod;

    // ==================================================
    // ✅ DELIVERY ADDRESS (REQUIRED FOR CHECKOUT)
    // ==================================================
    @Column(length = 500)
    private String fullAddress;   // Example: "Flat 101, MG Road, Hyderabad, Telangana - 500001"

    // ==================================================
    // USER RELATION
    // ==================================================
    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    // ==================================================
    // ORDER ITEMS
    // ==================================================
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL)
    private List<OrderItem> items;

    // ==================================================
    // GETTERS & SETTERS
    // ==================================================
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public List<OrderItem> getItems() {
        return items;
    }

    public void setItems(List<OrderItem> items) {
        this.items = items;
    }

    // ==================================================
    // ✅ ADDRESS GETTERS / SETTERS
    // ==================================================
    public String getFullAddress() {
        return fullAddress;
    }

    public void setFullAddress(String fullAddress) {
        this.fullAddress = fullAddress;
    }

    // Convenience method (OPTIONAL)
    public void setAddress(String address) {
        this.fullAddress = address;
    }
}
