package com.villagemart.controller;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.villagemart.model.CartItem;
import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.service.ProductService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private ProductService productService;

    // /cart → redirect to view
    @GetMapping("")
    public String rootCart() {
        return "redirect:/cart/view";
    }

    // Logged user
    private User getLoggedUser(HttpSession session) {
        return (User) session.getAttribute("user");
    }

    // Get/Create cart
    private List<CartItem> getCart(HttpSession session) {
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cartItems");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cartItems", cart);
        }
        return cart;
    }

    // ADD TO CART
    @GetMapping("/add")
    public String addToCart(@RequestParam Long productId, HttpSession session) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        Product product = productService.findById(productId);
        if (product == null) return "redirect:/home";

        List<CartItem> cart = getCart(session);

        for (CartItem item : cart) {
            if (item.getProductId().equals(productId)) {
                item.setQuantity(item.getQuantity() + 1);
                return "redirect:/cart/view";
            }
        }

        cart.add(new CartItem(
                product.getPid(),
                product.getPname(),
                product.getPimage(),
                product.getPmodel(),
                product.getPprice(),
                1
        ));

        return "redirect:/cart/view";
    }

    // ✅ SINGLE METHOD FOR + / −
    @GetMapping("/updateQty")
    public String updateQty(@RequestParam Long pid,
                            @RequestParam String action,
                            HttpSession session) {

        List<CartItem> cart = getCart(session);

        Iterator<CartItem> it = cart.iterator();
        while (it.hasNext()) {
            CartItem item = it.next();

            if (item.getProductId().equals(pid)) {

                if ("inc".equals(action)) {
                    item.setQuantity(item.getQuantity() + 1);
                }

                if ("dec".equals(action)) {
                    item.setQuantity(item.getQuantity() - 1);
                }

                // auto remove if qty = 0
                if (item.getQuantity() <= 0) {
                    it.remove();
                }
                break;
            }
        }

        return "redirect:/cart/view";
    }

    // REMOVE ITEM
    @GetMapping("/remove")
    public String removeItem(@RequestParam Long pid, HttpSession session) {

        List<CartItem> cart = getCart(session);
        cart.removeIf(item -> item.getProductId().equals(pid));

        return "redirect:/cart/view";
    }

    // VIEW CART
    @GetMapping("/view")
    public String viewCart(HttpSession session, Model model) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        List<CartItem> cart = getCart(session);

        double grandTotal = 0;
        for (CartItem item : cart) {
            grandTotal += item.getTotalPrice();
        }

        model.addAttribute("cartItems", cart);
        model.addAttribute("grandTotal", grandTotal);

        return "cart";
    }

    // BUY NOW
    @GetMapping("/buy")
    public String buyNow(@RequestParam Long productId, HttpSession session) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        session.setAttribute("buyProductId", productId);
        return "redirect:/checkout/address";
    }
}
