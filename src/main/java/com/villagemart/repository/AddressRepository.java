package com.villagemart.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.villagemart.model.Address;
import com.villagemart.model.User;

public interface AddressRepository extends JpaRepository<Address, Long> {

    // ✔ Get all addresses of a user
    List<Address> findByUser(User user);

    // ✔ Get default address of user (FIXED)
    Address findByUserAndDefaultAddress(User user, boolean defaultAddress);
}
