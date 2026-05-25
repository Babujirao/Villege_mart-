package com.villagemart.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.villagemart.model.User;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByEmail(String email);
    Optional<User> findByPhone(String phone); 
    
	User findByEmailAndPassword(String email, String password);
	  
}
