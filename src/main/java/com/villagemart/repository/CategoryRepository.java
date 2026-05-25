package com.villagemart.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.villagemart.model.Category;

public interface CategoryRepository extends JpaRepository<Category, Long> {

    // ✅ Used to avoid duplicate category names
    Category findByName(String name);
}
