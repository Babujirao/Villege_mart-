package com.villagemart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.villagemart.model.Address;
import com.villagemart.model.CartItem;
import com.villagemart.model.User;
import com.villagemart.service.AddressService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/checkout")
public class CheckoutController {

    @Autowired
    private AddressService addressService;

    // ⭐ Helper
    private User getLoggedUser(HttpSession session) {
        return (User) session.getAttribute("user");
    }

    // ⭐ ORDER SUMMARY PAGE
    @GetMapping("/summary")
    public String summary(HttpSession session, Model model, RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        Long addressId = (Long) session.getAttribute("selectedAddressId");
        if (addressId == null) {
            ra.addFlashAttribute("error", "Please select a delivery address.");
            return "redirect:/checkout/address";
        }

        Address address = addressService.getAddressById(addressId);
        if (address == null) {
            ra.addFlashAttribute("error", "Invalid address selected.");
            return "redirect:/checkout/address";
        }

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cartItems");
        if (cart == null || cart.isEmpty()) {
            ra.addFlashAttribute("error", "Your cart is empty!");
            return "redirect:/home";
        }

        double subtotal = 0;
        for (CartItem c : cart) subtotal += c.getTotalPrice();

        double packaging = 20;
        double gst = subtotal * 0.05;
        double delivery = (subtotal > 500) ? 0 : 40;
        double grandTotal = subtotal + packaging + gst + delivery;

        model.addAttribute("selectedAddress", address);
        model.addAttribute("cart", cart);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("packaging", packaging);
        model.addAttribute("gst", gst);
        model.addAttribute("delivery", delivery);
        model.addAttribute("grandTotal", grandTotal);

        // ✅ MATCHES /WEB-INF/jsp/order-summary.jsp
        return "order-summary";
    }

    // ⭐ PAYMENT PAGE
    @GetMapping("/payment")
    public String paymentPage(HttpSession session, RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        if (session.getAttribute("selectedAddressId") == null) {
            ra.addFlashAttribute("error", "Please select an address first.");
            return "redirect:/checkout/address";
        }

        // ✅ MATCHES /WEB-INF/jsp/payment-method.jsp
        return "payment-method";
    }

    // ⭐ PLACE ORDER
    @PostMapping("/place-order")
    public String placeOrder(HttpSession session, RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        session.removeAttribute("cartItems");
        session.removeAttribute("selectedAddressId");
        session.removeAttribute("checkoutProductId");

        ra.addFlashAttribute("success", "Order placed successfully!");

        return "redirect:/checkout/order-success";
    }

    // ⭐ ORDER SUCCESS PAGE
    @GetMapping("/order-success")
    public String orderSuccess() {

        // ✅ MATCHES /WEB-INF/jsp/order-success.jsp
        return "order-success";
    }
}
