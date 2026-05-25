package com.villagemart.controller;

import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import com.villagemart.model.Address;
import com.villagemart.model.CartItem;
import com.villagemart.model.Orders;
import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.service.OrderService;
import com.villagemart.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
public class PlaceOrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private ProductService productService;

    @GetMapping("/place-order")
    public String placeOrder(HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        Long buyProductId = (Long) session.getAttribute("buyProductId");
        Double total = (Double) session.getAttribute("grandTotal");

        Address address = (Address) session.getAttribute("selectedAddress");

        Orders order = new Orders();
        order.setOrderId("ORD-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        order.setTotalAmount(total);
        order.setStatus("PLACED");
        order.setUser(user);
        order.setFullAddress(address.getFullAddress());

        Orders savedOrder;

        // BUY NOW ITEM
        if (buyProductId != null) {
            Product p = productService.findById(buyProductId);

            CartItem item = new CartItem(
                    p.getPid(),
                    p.getPname(),
                    p.getPimage(),
                    p.getPmodel(),
                    p.getPprice(),
                    1
            );

            savedOrder = orderService.saveOrderWithItems(order, List.of(item));
            session.removeAttribute("buyProductId");
        }
        else {
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cartItems");
            savedOrder = orderService.saveOrderWithItems(order, cart);
            cart.clear();
        }

        session.setAttribute("lastOrder", savedOrder);
        session.setAttribute("usedAddress", address);

        return "redirect:/order-success";
    }
}
