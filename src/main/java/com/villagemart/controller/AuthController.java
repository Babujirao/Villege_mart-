package com.villagemart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.villagemart.model.User;
import com.villagemart.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    // ✅ ONLY ONE ADMIN EMAIL
    private final String ADMIN_EMAIL = "babujikokkiligadda@gmail.com";

    @Autowired
    private UserService userService;

    // ✅ ADMIN BUTTON CLICK
    @GetMapping("/select-admin")
    public String selectAdmin(HttpSession session) {
        session.setAttribute("loginType", "ADMIN");
        return "redirect:/login";
    }

    // ✅ USER BUTTON CLICK
    @GetMapping("/select-user")
    public String selectUser(HttpSession session) {
        session.setAttribute("loginType", "USER");
        return "redirect:/login";
    }

    // ✅ SHOW REGISTER PAGE (ONLY FOR USER)
    @GetMapping("/register")
    public String showRegisterPage(HttpSession session, Model model) {

        String loginType = (String) session.getAttribute("loginType");

        if ("ADMIN".equals(loginType)) {
            model.addAttribute("error", "Admin registration is not allowed!");
            return "login";
        }

        return "register";
    }

    // ✅ SHOW LOGIN PAGE
    @GetMapping("/login")
    public String showLoginPage(HttpSession session) {

        // ✅ SAFE DEFAULT LOGIN TYPE
        if (session.getAttribute("loginType") == null) {
            session.setAttribute("loginType", "USER");
        }

        return "login";
    }

    // ✅ USER REGISTRATION ONLY (ADMIN BLOCKED)
    @PostMapping("/register")
    public String register(@ModelAttribute User user,
                           HttpSession session,
                           Model model,
                           RedirectAttributes ra) {

        String loginType = (String) session.getAttribute("loginType");

        if ("ADMIN".equals(loginType)) {
            model.addAttribute("error", "Admin registration is not allowed!");
            return "login";
        }

        user.setRole("USER");

        String result = userService.save(user);

        if ("EMAIL_EXISTS".equals(result)) {
            model.addAttribute("emailError", "Email already registered!");
            return "register";
        }

        if ("PHONE_EXISTS".equals(result)) {
            model.addAttribute("phoneError", "Phone number already registered!");
            return "register";
        }

        ra.addFlashAttribute("success", "Registration Successful! Please login.");
        return "redirect:/login";
    }

    // ✅ FINAL SECURE LOGIN (ADMIN + USER)
    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session,
                        RedirectAttributes ra,
                        Model model) {

        String loginType = (String) session.getAttribute("loginType");

        if (loginType == null) {
            loginType = "USER"; // ✅ default safety
        }

        User user = userService.findByEmail(email);

        if (user == null || !user.getPassword().equals(password)) {
            model.addAttribute("error", "Invalid Email or Password");
            return "login";
        }

        // ✅ ADMIN SECURITY CHECK
        if ("ADMIN".equals(loginType)) {

            if (!email.equals(ADMIN_EMAIL)) {
                model.addAttribute("error", "You are not authorized as Admin!");
                return "login";
            }

            user.setRole("ADMIN");
        }

        session.setAttribute("user", user);

        // ✅ ROLE BASED REDIRECT
        if ("ADMIN".equals(user.getRole())) {
            ra.addFlashAttribute("success", "Welcome Admin!");
            return "redirect:/admin/dashboard";
        } else {
            ra.addFlashAttribute("success", "Welcome " + user.getName() + "!");
            return "redirect:/home";
        }
    }

    // ✅ LOGOUT
    @GetMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes ra) {
        session.invalidate();
        ra.addFlashAttribute("success", "Logged out successfully");
        return "redirect:/home";
    }
}
