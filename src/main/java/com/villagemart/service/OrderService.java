package com.villagemart.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.villagemart.model.Address;
import com.villagemart.model.CartItem;
import com.villagemart.model.OrderItem;
import com.villagemart.model.Orders;
import com.villagemart.repository.AddressRepository;
import com.villagemart.repository.OrderItemRepository;
import com.villagemart.repository.OrderRepository;

@Service
public class OrderService {

    @Autowired
    private OrderRepository orderRepository;

    @Autowired(required = false)
    private OrderItemRepository orderItemRepository;

    @Autowired
    private AddressRepository addressRepository;

    // ============================================================
    // ⭐ 1. Save Order WITH Items (Buy Now or Cart Checkout)
    // ============================================================
    public Orders saveOrderWithItems(Orders order, List<CartItem> cartItems) {

        // Save ORDER first
        Orders savedOrder = orderRepository.save(order);

        if (cartItems == null || cartItems.isEmpty()) {
            return savedOrder; // No items to save
        }

        // If order_items table doesn't exist → skip saving items
        if (orderItemRepository == null) {
            return savedOrder;
        }

        List<OrderItem> items = new ArrayList<>();

        for (CartItem ci : cartItems) {

            OrderItem item = new OrderItem();
            item.setOrder(savedOrder);
            item.setProductId(ci.getProductId());
            item.setProductName(ci.getProductName());
            item.setProductImage(ci.getProductImage());
            item.setProductModel(ci.getProductModel());
            item.setQuantity(ci.getQuantity());

            // Price per piece
            item.setPrice(ci.getUnitPrice());

            orderItemRepository.save(item);
            items.add(item);
        }

        savedOrder.setItems(items);
        return savedOrder;
    }

    // ============================================================
    // ⭐ 2. Save Order (No Items)
    // ============================================================
    public Orders saveOrder(Orders order) {
        return orderRepository.save(order);
    }

    // Compatibility
    public Orders save(Orders order) {
        return orderRepository.save(order);
    }

    // ============================================================
    // ⭐ 3. Get Address by ID (Needed for /select-address)
    // ============================================================
    public Address getAddressById(Long id) {
        if (id == null) return null;
        return addressRepository.findById(id).orElse(null);
    }

    // ============================================================
    // ⭐ 4. Admin: Get All Orders
    // ============================================================
    public List<Orders> findAll() {
        return orderRepository.findAll();
    }

    // ============================================================
    // ⭐ 5. Get Order by primary key
    // ============================================================
    public Orders findById(Long id) {
        return orderRepository.findById(id).orElse(null);
    }

    // ============================================================
    // ⭐ 6. Get Order by ORDER_ID (String)
    // ============================================================
    public Orders findByOrderId(String orderId) {
        return orderRepository.findByOrderId(orderId);
    }

    // ============================================================
    // ⭐ 7. Delete Order
    // ============================================================
    public void delete(Long id) {
        orderRepository.deleteById(id);
    }

    // ============================================================
    // ⭐ 8. Get All Orders for a Customer
    // ============================================================
    public List<Orders> findByUserId(Long userId) {
        return orderRepository.findByUserId(userId);
    }

    // ============================================================
    // ⭐ 9. Admin Dashboard – Total Revenue
    // ============================================================
    public double getTotalRevenue() {
        Double total = orderRepository.getTotalRevenue();
        return (total == null ? 0 : total);
    }
}
