package com.villagemart.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.villagemart.model.Address;
import com.villagemart.model.CartItem;
import com.villagemart.model.Orders;
import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.service.CartService;
import com.villagemart.service.InvoiceService;
import com.villagemart.service.OrderService;
import com.villagemart.service.ProductService;
import com.villagemart.util.EmailService;

import jakarta.servlet.http.HttpSession;

@Controller
public class OrderController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private CartService cartService;

    @Autowired
    private ProductService productService;

    @Autowired
    private InvoiceService invoiceService;

    @Autowired
    private EmailService emailService;

    // ==============================================================
    // ⭐ STEP 1 → CLICK BUY → OPEN ADDRESS PAGE
    // ==============================================================
    @GetMapping("/address")
    public String openAddressPage(HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        // Load cart in session
        session.setAttribute("cartItems", cartService.ensureCartInSession(
                (List<CartItem>) session.getAttribute("cartItems")
        ));

        return "address";
    }

    // ==============================================================
    // ⭐ STEP 2 → SELECT ADDRESS → PAYMENT PAGE
    // ==============================================================
    @PostMapping("/select-address")
    public String selectAddress(@RequestParam Long addressId, HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        Address addr = orderService.getAddressById(addressId);

        session.setAttribute("selectedAddress", addr);

        return "redirect:/payment";
    }

    // ==============================================================
    // ⭐ STEP 3 → PAYMENT CONFIRM → PLACE ORDER
    // ==============================================================
    @PostMapping("/place-order")
    public String placeOrder(@RequestParam String paymentMethod, HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        // Selected Address
        Address selectedAddress = (Address) session.getAttribute("selectedAddress");
        if (selectedAddress == null) {
            session.setAttribute("msg", "Please select an address.");
            return "redirect:/address";
        }

        // Detect Buy Now or Full Cart
        Long buyProductId = (Long) session.getAttribute("buyProductId");

        @SuppressWarnings("unchecked")
        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cartItems");
        cartItems = cartService.ensureCartInSession(cartItems);

        List<CartItem> itemsToOrder = new ArrayList<>();

        // ------------------------------------------------
        // 🟡 BUY NOW → Only 1 item
        // ------------------------------------------------
        if (buyProductId != null) {

            Product p = productService.findById(buyProductId);

            CartItem temp = new CartItem();
            temp.setProductId(p.getPid());
            temp.setProductName(p.getPname());
            temp.setUnitPrice(p.getPprice());
            temp.setQuantity(1);

            itemsToOrder.add(temp);

        } else {
            // FULL CART ORDER
            itemsToOrder.addAll(cartItems);
        }

        // ------------------------------------------------
        // 💸 Retrieve amounts
        // ------------------------------------------------
        double subtotal = getDouble(session, "subtotal");
        double packaging = getDouble(session, "packaging");
        double gst = getDouble(session, "gst");
        double delivery = getDouble(session, "delivery");
        double grandTotal = getDouble(session, "grandTotal");

        // ------------------------------------------------
        // 📝 Create Order
        // ------------------------------------------------
        Orders order = new Orders();
        order.setOrderId("ORD-" + UUID.randomUUID().toString().substring(0, 8));
        order.setPaymentMethod(paymentMethod);
        order.setTotalAmount(grandTotal);
        order.setStatus("PLACED");
        order.setUser(user);
        order.setAddress(selectedAddress.getFullAddress());

        // ------------------------------------------------
        // 💾 Save Order + Items
        // ------------------------------------------------
        Orders savedOrder = orderService.saveOrderWithItems(order, itemsToOrder);

        // ------------------------------------------------
        // 🔄 CLEAR SESSION (Only if full cart)
        // ------------------------------------------------
        session.removeAttribute("buyProductId");

        if (buyProductId == null) {
            cartItems.clear();
            session.setAttribute("cartItems", cartItems);
        }

        // ------------------------------------------------
        // 📄 Generate Invoice + Send Email
        // ------------------------------------------------
        try {
            String path = "src/main/webapp/invoices/invoice_" + savedOrder.getId() + ".pdf";

            invoiceService.generateInvoice(savedOrder, path);

            emailService.sendInvoiceEmail(
                user.getEmail(),
                "VillageMart Order Invoice",
                "Dear " + user.getName() + ",\n\nYour order has been placed successfully.\nInvoice attached.\n\nRegards,\nVillageMart",
                path
            );

        } catch (Exception e) {
            System.out.println("⚠ Email/Invoice failed but order saved.");
        }

        session.setAttribute("lastOrder", savedOrder);

        return "redirect:/order-success";
    }

    // ==============================================================
    // ⭐ Helper Method
    // ==============================================================
    private double getDouble(HttpSession session, String key) {
        Object val = session.getAttribute(key);
        return val == null ? 0.0 : (double) val;
    }
}
