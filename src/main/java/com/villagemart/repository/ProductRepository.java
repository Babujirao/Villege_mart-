package com.villagemart.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.villagemart.model.Category;
import com.villagemart.model.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {

    // ✅ FILTER BY CATEGORY
    List<Product> findByCategory(Category category);

    // ✅ ✅ SUM OF PRICE BY CATEGORY
    @Query("SELECT SUM(p.pprice) FROM Product p WHERE p.category = :category")
    Double sumPriceByCategory(@Param("category") Category category);
}
