package com.villagemart.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.villagemart.model.CartEntity;
import com.villagemart.model.User;

public interface CartRepository extends JpaRepository<CartEntity, Long> {
    CartEntity findByUser(User user);
}
