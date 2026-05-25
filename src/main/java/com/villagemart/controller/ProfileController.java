package com.villagemart.controller;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.villagemart.model.User;
import com.villagemart.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ProfileController {

    @Autowired
    private UserService userService;

    // SHOW PROFILE PAGE
    @GetMapping("/profile")
    public String profilePage(HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        return "profile";
    }

    // SHOW EDIT PAGE
    @GetMapping("/profile/edit")
    public String editPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) return "redirect:/login";

        model.addAttribute("userForm", user);
        return "edit-profile";
    }

    // UPDATE PROFILE (name, email, password)
    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute("userForm") User formUser,
                                HttpSession session,
                                Model model) {

        User sessionUser = (User) session.getAttribute("user");
        if (sessionUser == null) return "redirect:/login";

        User updated = userService.update(sessionUser.getId(), formUser);

        session.setAttribute("user", updated);
        model.addAttribute("msg", "Profile updated successfully!");

        return "redirect:/profile";
    }

    // UPLOAD PROFILE IMAGE
    @PostMapping("/profile/upload")
    public String uploadProfileImage(@RequestParam("image") MultipartFile file,
                                     HttpSession session,
                                     Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        try {
            String uploadDir = "src/main/resources/static/uploads/";

            File folder = new File(uploadDir);
            if (!folder.exists()) folder.mkdirs();

            String fileName = user.getId() + "_" + file.getOriginalFilename();

            Path path = Paths.get(uploadDir + fileName);
            Files.write(path, file.getBytes());

            user.setProfileImage(fileName);
            userService.save(user);

            session.setAttribute("user", user);

            model.addAttribute("msg", "Profile picture updated!");

        } catch (Exception e) {
            model.addAttribute("msg", "Error uploading file!");
        }

        return "redirect:/profile";
    }

    // REMOVE PROFILE IMAGE
    @PostMapping("/profile/remove-photo")
    public String removePhoto(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        try {
            String uploadDir = "src/main/resources/static/uploads/";

            String fileName = user.getProfileImage();
            if (fileName != null) {
                Path path = Paths.get(uploadDir + fileName);
                Files.deleteIfExists(path);
            }

            user.setProfileImage(null);
            userService.save(user);

            session.setAttribute("user", user);
            model.addAttribute("msg", "Profile picture removed!");

        } catch (Exception e) {
            model.addAttribute("msg", "Error removing picture!");
        }

        return "redirect:/profile";
    }
}
