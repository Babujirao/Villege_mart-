package com.villagemart.service;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.model.Watchlist;
import com.villagemart.repository.WatchlistRepository;

@Service
public class WatchlistService {

    @Autowired
    private WatchlistRepository repo;

    @Transactional(transactionManager = "userTransactionManager")
    public boolean toggleWishlist(User user, Product product) {

        var existing = repo.findByUserAndProduct(user, product);

        if (existing.isPresent()) {
            repo.delete(existing.get());
            return false; // removed
        } else {
            Watchlist w = new Watchlist();
            w.setUser(user);
            w.setProduct(product);
            repo.save(w);
            return true; // added
        }
    }

    @Transactional(transactionManager = "userTransactionManager")
    public void remove(User user, Product product) {
        repo.deleteByUserAndProduct(user, product);
    }

    public boolean exists(User user, Product product) {
        return repo.findByUserAndProduct(user, product).isPresent();
    }

    public List<Watchlist> getUserWatchlist(User user) {
        return repo.findByUser(user);
    }
}
