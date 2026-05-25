package com.villagemart.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.villagemart.model.Product;
import com.villagemart.model.Rating;
import com.villagemart.model.User;

public interface RatingRepository extends JpaRepository<Rating, Long> {

    Optional<Rating> findByUserAndProduct(User user, Product product);

    List<Rating> findByProduct(Product product);
}
