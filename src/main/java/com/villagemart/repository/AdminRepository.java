package com.villagemart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.villagemart.model.Admin;

public interface AdminRepository extends JpaRepository<Admin, Long> {
    Admin findByEmail(String email);
}
