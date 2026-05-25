package com.villagemart.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.stereotype.Repository;

import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.model.Watchlist;

import jakarta.transaction.Transactional;

	@Repository
	public interface WatchlistRepository extends JpaRepository<Watchlist, Long> {

	    Optional<Watchlist> findByUserAndProduct(User user, Product product);

	    List<Watchlist> findByUser(User user);

	    @Modifying
	    @Transactional
	    void deleteByUserAndProduct(User user, Product product);
	}
