package com.villagemart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.villagemart.model.User;
import com.villagemart.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    @Autowired
    private UserService userService;

    // ==================================================
    // ✅ 1. SHOW ALL REGISTERED USERS
    // URL: /admin/users
    // ==================================================
    @GetMapping
    public String showUsers(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);

        return "admin-users";
    }

    // ==================================================
    // ✅ 2. SHOW ADD USER FORM
    // URL: /admin/users/add
    // ==================================================
    @GetMapping("/add")
    public String showAddUserForm(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("user", new User());
        return "admin-user-add";
    }

    // ==================================================
    // ✅ 3. SAVE NEW USER
    // URL: /admin/users/save
    // ==================================================
    @PostMapping("/save")
    public String saveUser(@ModelAttribute User user, HttpSession session) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        userService.saveUser(user);
        return "redirect:/admin/users";
    }

    // ==================================================
    // ✅ 4. SHOW EDIT USER PAGE
    // URL: /admin/users/edit/{id}
    // ==================================================
    @GetMapping("/edit/{id}")
    public String editUser(@PathVariable Long id,
                           HttpSession session,
                           Model model) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        User user = userService.getUserById(id);
        if (user == null) {
            return "redirect:/admin/users";
        }

        model.addAttribute("user", user);
        return "admin-user-edit";
    }

    // ==================================================
    // ✅ 5. UPDATE USER
    // URL: /admin/users/update
    // ==================================================
    @PostMapping("/update")
    public String updateUser(@ModelAttribute User user,
                             HttpSession session) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        userService.updateUser(user);
        return "redirect:/admin/users";
    }

    // ==================================================
    // ✅ 6. DELETE USER (ADMIN SAFE)
    // URL: /admin/users/delete/{id}
    // ==================================================
    @GetMapping("/delete/{id}")
    public String deleteUser(@PathVariable Long id,
                             HttpSession session) {

        User admin = (User) session.getAttribute("user");
        if (admin == null || !"ADMIN".equals(admin.getRole())) {
            return "redirect:/login";
        }

        User user = userService.getUserById(id);

        // ❌ Prevent deleting ADMIN
        if (user != null && !"ADMIN".equals(user.getRole())) {
            userService.deleteUser(id);
        }

        return "redirect:/admin/users";
    }
}
