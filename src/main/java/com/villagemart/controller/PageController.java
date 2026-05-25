package com.villagemart.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {

    // HOME PAGE
    @GetMapping({"/", "/home"})
    public String home() {
        return "home";
    }

    // WATCHLIST PAGE
//    @GetMapping("/watchlist")
//    public String watchlist() {
//        return "watchlist";
//    }

    // PRODUCT LIST PAGE
    @GetMapping("/product-list")
    public String productList() {
        return "product-list";
    }
    @GetMapping("/refer")
    public String refer() {
        return "refer";
    }

    @GetMapping("/help")
    public String help() {
        return "help";
    }

    @GetMapping("/terms")
    public String terms() {
        return "terms";
    }

    // ❌ DO NOT ADD "/cart"
    // Cart is handled in CartController

    // ❌ DO NOT ADD "/profile"
    // Profile is handled in ProfileController
}
