package com.villagemart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.villagemart.model.Orders;
import com.villagemart.service.OrderService;

@Controller
public class TrackOrderController {

    @Autowired
    private OrderService orderService;

    @GetMapping("/track-order/{orderId}")
    public String trackOrder(@PathVariable Long orderId, Model model) {

        Orders order = orderService.findById(orderId);

        if (order == null) return "redirect:/my-orders";

        model.addAttribute("order", order);

        return "track-order";  // JSP page
    }
}
