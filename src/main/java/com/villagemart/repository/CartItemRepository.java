package com.villagemart.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.villagemart.model.CartItemEntity;

public interface CartItemRepository extends JpaRepository<CartItemEntity, Long> {
}
