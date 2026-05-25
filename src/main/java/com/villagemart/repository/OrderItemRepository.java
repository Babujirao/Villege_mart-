package com.villagemart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.villagemart.model.OrderItem;

public interface OrderItemRepository extends JpaRepository<OrderItem, Long> {

}
