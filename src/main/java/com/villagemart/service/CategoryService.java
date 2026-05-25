package com.villagemart.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.villagemart.model.Category;
import com.villagemart.repository.CategoryRepository;

@Service
public class CategoryService {

    @Autowired
    private CategoryRepository categoryRepository;

    // ✅ SAVE CATEGORY (PREVENT DUPLICATES)
    public Category save(Category category) {

        // ✅ Prevent duplicate category names
        Category existing = categoryRepository.findByName(category.getName());

        if (existing != null) {
            return existing;   // return existing instead of creating duplicate
        }

        return categoryRepository.save(category);
    }

    // ✅ GET ALL CATEGORIES
    public List<Category> findAll() {
        return categoryRepository.findAll();
    }

    // ✅ FIND BY ID
    public Category findById(Long id) {
        return categoryRepository.findById(id).orElse(null);
    }

    // ✅ DELETE CATEGORY
    public void delete(Long id) {
        categoryRepository.deleteById(id);
    }
}
