package com.villagemart.controller;

import java.util.Random;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.villagemart.util.EmailService;

@RestController
public class OtpController {

    @Autowired
    private EmailService emailService;

    @PostMapping("/send-email-otp")
    public String sendEmailOtp(@RequestParam String email, HttpSession session) {

        // Generate 6-digit OTP
        String otp = String.format("%06d", new Random().nextInt(1000000));

        // Store OTP in session
        session.setAttribute("emailOtp", otp);
        session.setAttribute("emailOtpExpiry", System.currentTimeMillis() + 5 * 60 * 1000);

        // Send Email
        emailService.sendOtpEmail(email, otp);

        return "OTP_SENT";
    }
}
