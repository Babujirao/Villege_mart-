package com.villagemart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.villagemart.model.Orders;
import com.villagemart.model.User;
import com.villagemart.service.OrderService;
import com.villagemart.service.ProductService;
import com.villagemart.service.UserService;

import jakarta.servlet.http.HttpSession;
 
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ProductService productService;

    @Autowired
    private UserService userService;

    @Autowired
    private OrderService orderService;

    // ==================================================
    // ✅ 1. ADMIN DASHBOARD
    // URL: /admin/dashboard
    // ==================================================
    @GetMapping("/dashboard")
    public String adminDashboard(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("user");

        // 🔐 SECURITY CHECK
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("totalUsers", userService.getAllUsers().size());
        model.addAttribute("totalProducts", productService.findAll().size());
        model.addAttribute("totalOrders", orderService.findAll().size());
        model.addAttribute("totalRevenue", orderService.getTotalRevenue());

        return "admin-dashboard";
    }

    // ==================================================
    // ✅ 2. ADMIN ORDER LIST
    // URL: /admin/orders
    // ==================================================
    @GetMapping("/orders")
    public String adminOrders(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        List<Orders> orders = orderService.findAll();
        model.addAttribute("orders", orders);

        return "admin-orders";
    }

    // ==================================================
    // ✅ 3. UPDATE ORDER STATUS
    // URL: /admin/orders/update-status
    // ==================================================
    @PostMapping("/orders/update-status")
    public String updateOrderStatus(@RequestParam Long id,
                                    @RequestParam String status,
                                    HttpSession session) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        Orders order = orderService.findById(id);
        if (order != null) {
            order.setStatus(status);
            orderService.save(order);
        }

        return "redirect:/admin/orders";
    }

    // ==================================================
    // ✅ 4. DELETE ORDER
    // URL: /admin/orders/delete?id=1
    // ==================================================
    @GetMapping("/orders/delete")
    public String deleteOrder(@RequestParam Long id,
                              HttpSession session) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        orderService.delete(id);
        return "redirect:/admin/orders";
    }

    // ==================================================
    // ✅ 5. SEARCH ORDER BY ORDER ID
    // URL: /admin/orders/search
    // ==================================================
    @GetMapping("/orders/search")
    public String searchOrder(@RequestParam String orderId,
                              HttpSession session,
                              Model model) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        Orders order = orderService.findByOrderId(orderId);

        if (order != null) {
            model.addAttribute("orders", List.of(order));
        } else {
            model.addAttribute("orders", List.of());
            model.addAttribute("error", "No order found with Order ID: " + orderId);
        }

        return "admin-orders";
    }
 // ==================================================
 // ✅ 6. TOTAL REVENUE DETAILS
 // URL: /admin/revenue
 // ==================================================
 @GetMapping("/revenue")
 public String revenuePage(HttpSession session, Model model) {

     User admin = (User) session.getAttribute("user");

     if (admin == null || !"ADMIN".equals(admin.getRole())) {
         return "redirect:/login";
     }

     model.addAttribute("totalRevenue", orderService.getTotalRevenue());
     model.addAttribute("orders", orderService.findAll());

     return "admin-revenue"; // JSP page
 }

}
