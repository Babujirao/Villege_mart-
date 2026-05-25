package com.villagemart.repository;

import java.util.List;

import org.springframework.core.annotation.MergedAnnotations.Search;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.villagemart.model.Orders;

import jakarta.persistence.criteria.Order;   // ✅ ONLY THIS

public interface OrderRepository extends JpaRepository<Orders, Long> {

//	 ✅ Search by Order ID
	    Orders findByOrderId(String orderId);

	    // ✅ Customer Order History
	    List<Orders> findByUserId(Long userId);
	    
    @Query("select sum(o.totalAmount) from Orders o")
    Double getTotalRevenue();
    
    
}
