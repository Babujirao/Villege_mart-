package com.villagemart.util;

import java.util.HashMap;
import java.util.Map;
import java.util.Random;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class OtpService {

    @Autowired
    private EmailService emailService;

    // temporary storage for OTPs
    private Map<String, String> otpStore = new HashMap<>();

    // Generate and send OTP
    public String generateOtp(String email) {
        String otp = String.format("%04d", new Random().nextInt(10000));

        // Store OTP
        otpStore.put(email, otp);

        // Send mail
        emailService.sendOtpEmail(email, otp);

        return otp; // If needed to show in logs only
    }

    // Verify OTP
    public boolean verifyOtp(String email, String enteredOtp) {
        String storedOtp = otpStore.get(email);

        if (storedOtp != null && storedOtp.equals(enteredOtp)) {
            otpStore.remove(email); // OTP used → remove
            return true;
        }
        return false;
    }
}
