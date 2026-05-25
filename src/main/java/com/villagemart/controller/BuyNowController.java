package com.villagemart.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import jakarta.servlet.http.HttpSession;

@Controller
public class BuyNowController {

    // ✅ DIRECT BUY FLOW (NO CART)
    @GetMapping("/buy-now/{id}")
    public String buyNow(@PathVariable Long id, HttpSession session) {

        // ✅ Store selected product ID in session
        session.setAttribute("buyProductId", id);

        // ✅ Go directly to address page
        return "redirect:/address";
    }
}
