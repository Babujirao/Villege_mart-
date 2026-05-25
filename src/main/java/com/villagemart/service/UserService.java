package com.villagemart.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.villagemart.model.User;
import com.villagemart.repository.UserRepository;

@Service
public class UserService {

    @Autowired
    private UserRepository repo;

    // =================================================
    // ✅ REGISTER USER (EMAIL + PHONE DUPLICATE CHECK)
    // =================================================
    public String save(User user) {

        if (repo.findByEmail(user.getEmail()).isPresent()) {
            return "EMAIL_EXISTS";
        }

        if (repo.findByPhone(user.getPhone()).isPresent()) {
            return "PHONE_EXISTS";
        }

        repo.save(user);
        return "SUCCESS";
    }

    // =================================================
    // ✅ ADMIN: SAVE USER (NO CHECK MESSAGE)
    // =================================================
    public void saveUser(User user) {
        repo.save(user);
    }

    // =================================================
    // ✅ ADMIN: GET ALL USERS
    // =================================================
    public List<User> getAllUsers() {
        return repo.findAll();
    }

    // =================================================
    // ✅ FIND USER BY ID
    // =================================================
    public User getUserById(Long id) {
        return repo.findById(id).orElse(null);
    }

    // =================================================
    // ✅ FIND USER BY EMAIL
    // =================================================
    public User findByEmail(String email) {
        return repo.findByEmail(email).orElse(null);
    }

    // =================================================
    // ✅ LOGIN CHECK
    // =================================================
    public User login(String email, String password) {

        User user = repo.findByEmail(email).orElse(null);
        if (user == null) return null;

        if (!user.getPassword().equals(password)) return null;

        return user;
    }

    // =================================================
    // ✅ USER PROFILE UPDATE (MY ACCOUNT)
    // =================================================
    public User update(Long id, User updatedUser) {

        User existing = repo.findById(id).orElse(null);
        if (existing == null) return null;

        existing.setName(updatedUser.getName());

        // EMAIL DUPLICATE CHECK
        if (!existing.getEmail().equals(updatedUser.getEmail())) {
            if (repo.findByEmail(updatedUser.getEmail()).isPresent()) {
                throw new RuntimeException("Email already in use!");
            }
            existing.setEmail(updatedUser.getEmail());
        }

        // PASSWORD UPDATE (OPTIONAL)
        if (updatedUser.getPassword() != null &&
            !updatedUser.getPassword().trim().isEmpty()) {
            existing.setPassword(updatedUser.getPassword());
        }

        // PROFILE IMAGE (OPTIONAL)
        if (updatedUser.getProfileImage() != null) {
            existing.setProfileImage(updatedUser.getProfileImage());
        }

        // ADDRESS DETAILS
        existing.setAddress(updatedUser.getAddress());
        existing.setCity(updatedUser.getCity());
        existing.setState(updatedUser.getState());
        existing.setPincode(updatedUser.getPincode());

        return repo.save(existing);
    }

    // =================================================
    // ✅ ADMIN: UPDATE USER (EDIT USER PAGE)
    // =================================================
    public void updateUser(User updatedUser) {

        User existing = repo.findById(updatedUser.getId()).orElse(null);
        if (existing == null) return;

        existing.setName(updatedUser.getName());
        existing.setEmail(updatedUser.getEmail());
        existing.setPhone(updatedUser.getPhone());
        existing.setRole(updatedUser.getRole());

        // PASSWORD UPDATE (OPTIONAL)
        if (updatedUser.getPassword() != null &&
            !updatedUser.getPassword().trim().isEmpty()) {
            existing.setPassword(updatedUser.getPassword());
        }

        repo.save(existing);
    }

    // =================================================
    // ✅ ADMIN: DELETE USER
    // =================================================
    public void deleteUser(Long id) {
        repo.deleteById(id);
    }

    // =================================================
    // ✅ FORGOT PASSWORD
    // =================================================
    public void updatePassword(String email, String newPassword) {

        Optional<User> optionalUser = repo.findByEmail(email);

        if (optionalUser.isPresent()) {
            User user = optionalUser.get();
            user.setPassword(newPassword);
            repo.save(user);
        } else {
            throw new RuntimeException("User not found with email: " + email);
        }
    }
}
