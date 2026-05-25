package com.villagemart.controller;

import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model; 
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.villagemart.model.Orders;
import com.villagemart.model.User;
import com.villagemart.service.OrderService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/my-orders")
public class CustomerOrderController {

    @Autowired
    private OrderService orderService;

    // ---------------------------------------------------------
    // ✅ 1. Show all orders of logged-in user
    // ---------------------------------------------------------
    @GetMapping
    public String myOrders(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        List<Orders> orders = orderService.findByUserId(user.getId());
        model.addAttribute("orders", orders);

        return "my-orders"; 
    }

    // ---------------------------------------------------------
    // ✅ 2. Track a specific order (Page)
    // ---------------------------------------------------------
    @GetMapping("/track")
    public String trackOrder(@RequestParam Long id, HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Orders order = orderService.findById(id);

        // Security check → user cannot track others’ orders
        if (order == null || !order.getUser().getId().equals(user.getId())) {
            return "redirect:/my-orders";
        }

        model.addAttribute("order", order);
        return "track-order";  
    }

    // ---------------------------------------------------------
    // ✅ 3. Reorder (Create NEW order from previous)
    // ---------------------------------------------------------
    @GetMapping("/reorder")
    public String reorder(@RequestParam Long id, HttpSession session) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Orders oldOrder = orderService.findById(id);

        if (oldOrder == null || !oldOrder.getUser().getId().equals(user.getId())) {
            return "redirect:/my-orders";
        }

        // Create NEW ORDER (same amount, status=PLACED)
        Orders newOrder = new Orders();
        newOrder.setOrderId("ORD-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        newOrder.setUser(user);
        newOrder.setTotalAmount(oldOrder.getTotalAmount());
        newOrder.setPaymentMethod("COD");
        newOrder.setStatus("PLACED");

        orderService.save(newOrder);

        return "redirect:/my-orders";
    }

    // ---------------------------------------------------------
    // ✅ 4. Auto-refresh order status (AJAX)
    // ---------------------------------------------------------
    @GetMapping("/track/status")
    @ResponseBody
    public String getLiveOrderStatus(@RequestParam Long id, HttpSession session) {

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "UNAUTHORIZED";
        }

        Orders order = orderService.findById(id);

        if (order == null || !order.getUser().getId().equals(user.getId())) {
            return "INVALID";
        }

        return order.getStatus();  // Returns: PLACED / SHIPPED / DELIVERED
    }
}
