package com.villagemart.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.villagemart.model.Product;
import com.villagemart.model.Rating;
import com.villagemart.model.User;
import com.villagemart.repository.RatingRepository;

@Service
public class RatingService {

    @Autowired
    private RatingRepository repo;

    public void rate(User user, Product product, int stars) {

        var existing = repo.findByUserAndProduct(user, product);

        Rating r = existing.orElse(new Rating());
        r.setUser(user);
        r.setProduct(product);
        r.setStars(stars);

        repo.save(r);
    }

    public double getAverage(Product product) {

        List<Rating> list = repo.findByProduct(product);

        if (list.isEmpty()) return 0;

        return list.stream().mapToInt(Rating::getStars).average().orElse(0);
    }
}
