package com.villagemart.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.villagemart.model.User;
import com.villagemart.service.ProductService;

@Controller
@RequestMapping("/admin")
public class AdminProductController {

    @Autowired
    private ProductService productService;

    // ==================================================
    // ✅ ADMIN PRODUCTS PAGE
    // URL: /admin/products
    // ==================================================
    @GetMapping("/products")
    public String adminProducts(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("user");

        // 🔐 SECURITY CHECK
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("products", productService.findAll());

        // JSP FILE
        return "admin-products"; 
    }
}
