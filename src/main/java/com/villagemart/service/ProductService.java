package com.villagemart.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.villagemart.model.Category;
import com.villagemart.model.Product;
import com.villagemart.repository.ProductRepository;

@Service
public class ProductService {

    @Autowired
    private ProductRepository repo;

    // ✅ GET ALL PRODUCTS
    public List<Product> findAll() {
        return repo.findAll();
    }

    // ✅ SAVE PRODUCT
    public Product save(Product p) {
        return repo.save(p);
    }

    // ✅ UPDATE PRODUCT (✅ DESCRIPTION FIXED)
    public Product update(Long id, Product updated) {

        Product existing = repo.findById(id).orElse(null);

        if (existing == null) {
            return null;
        }

        existing.setPname(updated.getPname());
        existing.setPdescription(updated.getPdescription()); // ✅✅ ADDED FIX
        existing.setPmodel(updated.getPmodel());
        existing.setPimage(updated.getPimage());
        existing.setPprice(updated.getPprice());
        existing.setPquantity(updated.getPquantity());
        existing.setCategory(updated.getCategory()); // ✅ category required

        return repo.save(existing);
    }

    // ✅ FIND BY ID
    public Product findById(Long id) {
        return repo.findById(id).orElse(null);
    }

    // ✅ DELETE BY ID
    public void deleteById(Long id) {
        repo.deleteById(id);
    }

    // ✅ FILTER BY CATEGORY
    public List<Product> findByCategory(Category category) {
        return repo.findByCategory(category);
    }

    // ✅ ✅ SUM OF PRICE BY CATEGORY (NULL SAFE)
    public double getTotalPriceByCategory(Category category) {
        Double sum = repo.sumPriceByCategory(category);
        return sum != null ? sum : 0.0;
    }
    public void saveProduct(Product product) {

        if(product.getOriginalPrice() > 0 && product.getPprice() > 0){
            double discount = 
                ((product.getOriginalPrice() - product.getPprice())
                / product.getOriginalPrice()) * 100;

            product.setDiscountPercent((int) discount);
        }

        repo.save(product);
    }

}
