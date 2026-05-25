package com.villagemart.controller;

import java.io.File;
import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import com.villagemart.model.Category;
import com.villagemart.model.Product;
import com.villagemart.model.User;
import com.villagemart.service.CategoryService;
import com.villagemart.service.ProductService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/products")
public class ProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    // ==================================================
    // ✅ 1. SHOW ALL PRODUCTS (USER + ADMIN)
    // ==================================================
    @GetMapping
    public String showProducts(Model model) {
        model.addAttribute("products", productService.findAll());
        return "products"; // products.jsp
    }

    // ==================================================
    // ✅ 2. SHOW ADD PRODUCT FORM (ADMIN ONLY)
    // ==================================================
    @GetMapping("/add")
    public String showAddForm(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("product", new Product());
        model.addAttribute("categories", categoryService.findAll());
        return "productForm";
    }

    // ==================================================
    // ✅ 3. SAVE NEW PRODUCT (ADMIN ONLY)
    // ==================================================
    @PostMapping("/save")
    public String saveProduct(@ModelAttribute Product product,
                              @RequestParam("imageFile") MultipartFile file,
                              HttpServletRequest request,
                              HttpSession session) throws IOException {

        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        if (!file.isEmpty()) {
            String fileName = StringUtils.cleanPath(file.getOriginalFilename());
            product.setPimage(fileName);

            String uploadDir = request.getServletContext().getRealPath("/uploads/");
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            file.transferTo(new File(uploadDir + fileName));
        }

        productService.save(product);
        return "redirect:/products";
    }

    // ==================================================
    // ✅ 4. SHOW EDIT PRODUCT FORM (ADMIN ONLY)
    // ==================================================
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id,
                               HttpSession session,
                               Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        Product product = productService.findById(id);
        if (product == null) {
            return "redirect:/products";
        }

        model.addAttribute("product", product);
        model.addAttribute("categories", categoryService.findAll());
        return "productForm";
    }

    // ==================================================
    // ✅ 5. UPDATE PRODUCT (ADMIN ONLY)
    // ==================================================
    @PostMapping("/update")
    public String updateProduct(@RequestParam Long pid,
                                @ModelAttribute Product product,
                                @RequestParam("imageFile") MultipartFile file,
                                HttpServletRequest request,
                                HttpSession session) throws IOException {

        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        if (file != null && !file.isEmpty()) {
            String fileName = StringUtils.cleanPath(file.getOriginalFilename());
            product.setPimage(fileName);

            String uploadDir = request.getServletContext().getRealPath("/uploads/");
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            file.transferTo(new File(uploadDir + fileName));
        } else {
            Product old = productService.findById(pid);
            if (old != null) {
                product.setPimage(old.getPimage());
            }
        }

        productService.update(pid, product);
        return "redirect:/products";
    }

    // ==================================================
    // ✅ 6. DELETE PRODUCT (ADMIN ONLY)
    // ==================================================
    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable Long id,
                                HttpSession session) {

        User user = (User) session.getAttribute("user");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        productService.deleteById(id);
        return "redirect:/products";
    }

    // ==================================================
    // ✅ 7. FILTER PRODUCTS BY CATEGORY
    // ==================================================
    @GetMapping("/category/{id}")
    public String filterByCategory(@PathVariable Long id, Model model) {

        Category category = categoryService.findById(id);
        if (category == null) {
            return "redirect:/products";
        }

        model.addAttribute("products",
                productService.findByCategory(category));
        return "products";
    }

    // ==================================================
    // ✅ 8. CATEGORY TOTAL (OPTIONAL)
    // ==================================================
    @GetMapping("/category-total/{id}")
    public String getCategoryTotal(@PathVariable Long id, Model model) {

        Category category = categoryService.findById(id);
        if (category == null) {
            return "redirect:/products";
        }

        model.addAttribute("products",
                productService.findByCategory(category));
        model.addAttribute("totalAmount",
                productService.getTotalPriceByCategory(category));
        model.addAttribute("selectedCategory",
                category.getName());

        return "products";
    }
}
