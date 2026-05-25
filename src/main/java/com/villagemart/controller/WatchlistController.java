package com.villagemart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.model.Watchlist;
import com.villagemart.service.ProductService;
import com.villagemart.service.WatchlistService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/watchlist")
public class WatchlistController {

    @Autowired
    private WatchlistService watchlistService;

    @Autowired
    private ProductService productService;

    // ✅ VIEW WATCHLIST PAGE
    @GetMapping
    public String viewWatchlist(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        List<Watchlist> watchlist = watchlistService.getUserWatchlist(user);
        model.addAttribute("watchlist", watchlist);

        return "watchlist";
    }

    // ❤️ ADD / REMOVE (TOGGLE)
    @GetMapping("/add")
    public String toggleWatchlist(@RequestParam Long productId,
                                  HttpSession session) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Product product = productService.findById(productId);
        watchlistService.toggleWishlist(user, product);

        return "redirect:/watchlist";
    }

    // ❌ REMOVE FROM WATCHLIST
    @GetMapping("/remove")
    public String remove(@RequestParam Long productId,
                         HttpSession session) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Product product = productService.findById(productId);
        watchlistService.remove(user, product);

        return "redirect:/watchlist";
    }
}
