package com.villagemart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;   // ✅ CORRECT IMPORT
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.villagemart.model.User;
import com.villagemart.service.UserService;
import com.villagemart.util.EmailService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ForgotPasswordController {

    @Autowired
    private UserService userService;

    @Autowired
    private EmailService emailService;

    // ✅ SHOW FORGOT PASSWORD PAGE
    @GetMapping("/forgot-password")
    public String forgotPage() {
        return "forgot-password";
    }

    // ✅ SEND OTP
    @PostMapping("/send-otp")
    public String sendOtp(@RequestParam String email,
                          HttpSession session,
                          Model model) {

        User user = userService.findByEmail(email);

        if (user == null) {
            model.addAttribute("error", "Email not registered!");
            return "forgot-password";
        }

        String otp = String.valueOf((int) (Math.random() * 900000 + 100000));

        session.setAttribute("otp", otp);
        session.setAttribute("email", email);

        emailService.sendOtpEmail(email, otp);

        return "verify-otp";
    }

    // ✅ VERIFY OTP
    @PostMapping("/verify-otp")
    public String verifyOtp(@RequestParam String otp,
                            HttpSession session,
                            Model model) {

        String sessionOtp = (String) session.getAttribute("otp");

        if (sessionOtp == null || !otp.equals(sessionOtp)) {
            model.addAttribute("error", "Invalid OTP");
            return "verify-otp";
        }

        return "reset-password";
    }

    // ✅ RESET PASSWORD
    @PostMapping("/reset-password")
    public String resetPassword(@RequestParam String password,
                                HttpSession session) {

        String email = (String) session.getAttribute("email");

        userService.updatePassword(email, password);   // ✅ MUST EXIST

        session.invalidate();

        return "redirect:/login";
    }
}
