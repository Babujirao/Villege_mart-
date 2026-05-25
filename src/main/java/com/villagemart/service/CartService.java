package com.villagemart.service;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.villagemart.model.CartItem;
import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.model.CartEntity;
import com.villagemart.model.CartItemEntity;
import com.villagemart.repository.CartRepository;
import com.villagemart.repository.CartItemRepository;

@Service
public class CartService {

    @Autowired
    private ProductService productService;

    @Autowired(required = false)
    private CartRepository cartRepository;

    @Autowired(required = false)
    private CartItemRepository cartItemRepository;

    // =====================================================
    // ✅ Ensure non-null cart (SESSION SAFE)
    // =====================================================
    public List<CartItem> ensureCartInSession(List<CartItem> cart) {
        return (cart == null) ? new ArrayList<>() : cart;
    }

    // =====================================================
    // ✅ ADD TO CART (SESSION)
    // =====================================================
    public void addToCartSession(List<CartItem> cart, Long productId, int qty) {

        Product p = productService.findById(productId);
        if (p == null) return;

        for (CartItem item : cart) {
            if (item.getProductId().equals(productId)) {
                item.setQuantity(item.getQuantity() + qty);
                return;
            }
        }

        CartItem newItem = new CartItem();
        newItem.setProductId(productId);
        newItem.setProductName(p.getPname());
        newItem.setProductImage(p.getPimage());
        newItem.setUnitPrice(p.getPprice());
        newItem.setQuantity(qty);

        cart.add(newItem);
    }

    // =====================================================
    // ✅ INCREASE QUANTITY (+)
    // =====================================================
    public void increaseQuantity(List<CartItem> cart, Long productId) {

        if (cart == null) return;

        for (CartItem item : cart) {
            if (item.getProductId().equals(productId)) {
                item.setQuantity(item.getQuantity() + 1);
                return;
            }
        }
    }

    // =====================================================
    // ✅ DECREASE QUANTITY (−)
    // =====================================================
    public void decreaseQuantity(List<CartItem> cart, Long productId) {

        if (cart == null) return;

        Iterator<CartItem> it = cart.iterator();

        while (it.hasNext()) {
            CartItem item = it.next();

            if (item.getProductId().equals(productId)) {
                int newQty = item.getQuantity() - 1;

                if (newQty <= 0) {
                    it.remove();     // auto remove
                } else {
                    item.setQuantity(newQty);
                }
                return;
            }
        }
    }

    // =====================================================
    // ✅ REMOVE ITEM
    // =====================================================
    public void removeFromCartSession(List<CartItem> cart, Long productId) {
        if (cart == null) return;
        cart.removeIf(ci -> ci.getProductId().equals(productId));
    }

    // =====================================================
    // ✅ CLEAR CART
    // =====================================================
    public void clearCartSession(List<CartItem> cart) {
        if (cart != null) cart.clear();
    }

    // =====================================================
    // ✅ CALCULATE SUBTOTAL
    // =====================================================
    public double calculateSubtotal(List<CartItem> cart) {

        if (cart == null) return 0;

        double total = 0;
        for (CartItem ci : cart) {
            total += ci.getUnitPrice() * ci.getQuantity();
        }
        return total;
    }

    // =====================================================
    // ✅ APPLY COUPON
    // =====================================================
    public double applyCoupon(String code, double subtotal) {

        if (code == null || subtotal <= 0) return 0;

        switch (code.toUpperCase()) {
            case "SAVE10": return subtotal * 0.10;
            case "SAVE20": return subtotal * 0.20;
            case "FLAT50": return 50;
            default: return 0;
        }
    }

    // =====================================================
    // ✅ TOTAL ITEM COUNT (HEADER ICON)
    // =====================================================
    public int getCartItemCount(List<CartItem> cart) {

        if (cart == null) return 0;

        int count = 0;
        for (CartItem ci : cart) {
            count += ci.getQuantity();
        }
        return count;
    }

    // =====================================================
    // ✅ SAVE CART TO DB (OPTIONAL)
    // =====================================================
    public void persistCartForUser(User user, List<CartItem> cart) {

        if (cartRepository == null || user == null) return;

        CartEntity cartEntity = cartRepository.findByUser(user);

        if (cartEntity == null) {
            cartEntity = new CartEntity();
            cartEntity.setUser(user);
        }

        List<CartItemEntity> entities = new ArrayList<>();

        for (CartItem ci : cart) {

            CartItemEntity e = new CartItemEntity();
            e.setProductId(ci.getProductId());
            e.setProductName(ci.getProductName());
            e.setProductImage(ci.getProductImage());
            e.setUnitPrice(ci.getUnitPrice());
            e.setQuantity(ci.getQuantity());
            e.setCart(cartEntity);

            entities.add(e);
        }

        cartEntity.setItems(entities);
        cartRepository.save(cartEntity);
    }

    // =====================================================
    // ✅ LOAD CART FROM DB (LOGIN)
    // =====================================================
    public List<CartItem> loadCartFromUser(User user) {

        List<CartItem> result = new ArrayList<>();

        if (cartRepository == null || user == null) return result;

        CartEntity entity = cartRepository.findByUser(user);
        if (entity == null || entity.getItems() == null) return result;

        for (CartItemEntity e : entity.getItems()) {

            CartItem ci = new CartItem();
            ci.setProductId(e.getProductId());
            ci.setProductName(e.getProductName());
            ci.setProductImage(e.getProductImage());
            ci.setUnitPrice(e.getUnitPrice());
            ci.setQuantity(e.getQuantity());

            result.add(ci);
        }

        return result;
    }
}
