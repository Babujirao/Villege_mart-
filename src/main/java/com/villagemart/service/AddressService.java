package com.villagemart.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.villagemart.model.Address;
import com.villagemart.model.User;
import com.villagemart.repository.AddressRepository;

@Service
public class AddressService {

    @Autowired
    private AddressRepository repo;

    // ================= GET =================
    public List<Address> getAddressesByUser(User user) {
        return repo.findByUser(user);
    }

    public Address getAddressById(Long id) {
        return repo.findById(id).orElse(null);
    }

    // ================= SAVE =================
    @Transactional(transactionManager = "userTransactionManager")
    public Address saveAddress(Address address) {

        User user = address.getUser();
        if (user == null) {
            throw new RuntimeException("User missing for address");
        }

        List<Address> existing = repo.findByUser(user);

        // First address → auto default
        if (existing.isEmpty()) {
            address.setDefaultAddress(true);
        }

        // If default selected → reset others
        if (address.isDefaultAddress()) {
            resetDefault(user);
        }

        return repo.save(address);
    }

    // ================= UPDATE =================
    @Transactional(transactionManager = "userTransactionManager")
    public Address updateAddress(Address formAddress) {

        Address dbAddress = repo.findById(formAddress.getId())
                .orElseThrow(() -> new RuntimeException("Address not found"));

        if (!dbAddress.getUser().getId()
                .equals(formAddress.getUser().getId())) {
            throw new RuntimeException("Unauthorized address update");
        }

        dbAddress.setName(formAddress.getName());
        dbAddress.setPhone(formAddress.getPhone());
        dbAddress.setHouse(formAddress.getHouse());
        dbAddress.setCity(formAddress.getCity());
        dbAddress.setState(formAddress.getState());
        dbAddress.setPincode(formAddress.getPincode());

        if (formAddress.isDefaultAddress()) {
            resetDefault(formAddress.getUser());
            dbAddress.setDefaultAddress(true);
        }

        return repo.save(dbAddress);
    }

    // ================= DELETE =================
    @Transactional(transactionManager = "userTransactionManager")
    public void deleteAddress(Long id, User user) {

        Address address = repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Address not found"));

        if (!address.getUser().getId().equals(user.getId())) {
            throw new RuntimeException("Unauthorized delete");
        }

        repo.delete(address);
    }

    // ================= SET DEFAULT =================
    @Transactional(transactionManager = "userTransactionManager")
    public void setDefaultAddress(User user, Long addressId) {

        Address address = repo.findById(addressId)
                .orElseThrow(() -> new RuntimeException("Address not found"));

        if (!address.getUser().getId().equals(user.getId())) {
            throw new RuntimeException("Unauthorized access");
        }

        resetDefault(user);
        address.setDefaultAddress(true);
        repo.save(address);
    }

    // ================= HELPER =================
    private void resetDefault(User user) {
        Address oldDefault = repo.findByUserAndDefaultAddress(user, true);
        if (oldDefault != null) {
            oldDefault.setDefaultAddress(false);
            repo.save(oldDefault);
        }
    }
}
