package com.villagemart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.villagemart.model.Category;
import com.villagemart.service.CategoryService;

@Controller
@RequestMapping("/categories")
public class CategoryController {

    @Autowired
    private CategoryService categoryService;

    // ✅ SHOW CATEGORY LIST
    @GetMapping
    public String list(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        return "category-list";
    }

    // ✅ ✅ SAVE CATEGORY (WITH DESCRIPTION)
    @PostMapping("/save")
    public String save(@RequestParam String name,
                       @RequestParam String description) {

        Category c = new Category();
        c.setName(name);
        c.setDescription(description);   // ✅ NEW FIELD

        categoryService.save(c);
        return "redirect:/categories";
    }

    // ✅ DELETE CATEGORY (SUPPORTS BOTH ?id= AND /{id})
    @GetMapping({"/delete", "/delete/{id}"})
    public String delete(@RequestParam(required = false) Long id,
                         @PathVariable(required = false) Long id2) {

        Long deleteId = (id != null) ? id : id2;
        if (deleteId != null) {
            categoryService.delete(deleteId);
        }

        return "redirect:/categories";
    }
}
