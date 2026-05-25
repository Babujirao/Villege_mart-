package com.villagemart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.villagemart.model.Address;
import com.villagemart.model.CartItem;
import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.service.AddressService;
import com.villagemart.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class SummaryController {

    @Autowired
    private ProductService productService;

    @Autowired
    private AddressService addressService;

    @GetMapping("/summary")
    public String orderSummary(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        Long buyProductId = (Long) session.getAttribute("buyProductId");

        Product summaryProduct = null;

        // BUY NOW 🎯
        if (buyProductId != null) {
            summaryProduct = productService.findById(buyProductId);
        }

        if (summaryProduct == null) return "redirect:/cart/view";

        Address address = (Address) session.getAttribute("selectedAddress");
        model.addAttribute("selectedAddress", address);

        double subtotal = summaryProduct.getPprice();
        double packaging = 29;
        double gst = Math.round((subtotal + packaging) * 0.05);
        double delivery = subtotal >= 499 ? 0 : 50;
        double total = subtotal + packaging + gst + delivery;

        model.addAttribute("summaryProduct", summaryProduct);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("packaging", packaging);
        model.addAttribute("gst", gst);
        model.addAttribute("delivery", delivery);
        model.addAttribute("grandTotal", total);

        session.setAttribute("grandTotal", total);

        return "summary";
    }
}
