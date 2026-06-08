package com.example.PharmacyManagement.controller;

import com.example.PharmacyManagement.model.CategoryManagement;
import com.example.PharmacyManagement.service.CategoryManagementService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/pharmacist/categories")
public class CategoryManagementController {

    private final CategoryManagementService categoryService;

    @Autowired
    public CategoryManagementController(CategoryManagementService categoryService) {
        this.categoryService = categoryService;
    }

    /* Main Category Management Views */
    
    @GetMapping
    public String categoriesList(@RequestParam(required = false) String search,
                               @RequestParam(required = false) String disease,
                               @RequestParam(required = false) String medicineType,
                               @RequestParam(required = false) String status,
                               Model model) {
        
        List<CategoryManagement> categories;
        
        // Apply filters
        if (search != null && !search.trim().isEmpty()) {
            categories = categoryService.searchCategories(search.trim());
            model.addAttribute("search", search.trim());
        } else if (disease != null && !disease.trim().isEmpty() && 
                   medicineType != null && !medicineType.trim().isEmpty()) {
            categories = categoryService.getCategoriesByDiseaseAndMedicineType(disease.trim(), medicineType.trim());
            model.addAttribute("disease", disease.trim());
            model.addAttribute("medicineType", medicineType.trim());
        } else if (disease != null && !disease.trim().isEmpty()) {
            categories = categoryService.getCategoriesByDisease(disease.trim());
            model.addAttribute("disease", disease.trim());
        } else if (medicineType != null && !medicineType.trim().isEmpty()) {
            categories = categoryService.getCategoriesByMedicineType(medicineType.trim());
            model.addAttribute("medicineType", medicineType.trim());
        } else if ("inactive".equals(status)) {
            categories = categoryService.getInactiveCategories();
            model.addAttribute("status", "inactive");
        } else {
            categories = categoryService.getActiveCategories();
            model.addAttribute("status", "active");
        }

        model.addAttribute("categories", categories);
        model.addAttribute("allDiseases", categoryService.getAllDiseases());
        model.addAttribute("allMedicineTypes", categoryService.getAllMedicineTypes());
        model.addAttribute("activeCount", categoryService.getActiveCategoryCount());
        model.addAttribute("inactiveCount", categoryService.getInactiveCategoryCount());

        return "category-management";
    }

    @GetMapping("/new")
    public String newCategoryForm(Model model) {
        model.addAttribute("category", new CategoryManagement());
        model.addAttribute("allDiseases", categoryService.getAllDiseases());
        model.addAttribute("allMedicineTypes", categoryService.getAllMedicineTypes());
        return "category-form";
    }

    @GetMapping("/edit/{id}")
    public String editCategoryForm(@PathVariable Long id, Model model, RedirectAttributes ra) {
        try {
            Optional<CategoryManagement> categoryOpt = categoryService.getCategoryById(id);
            if (categoryOpt.isEmpty()) {
                ra.addFlashAttribute("error", "Category not found.");
                return "redirect:/pharmacist/categories";
            }
            
            model.addAttribute("category", categoryOpt.get());
            model.addAttribute("allDiseases", categoryService.getAllDiseases());
            model.addAttribute("allMedicineTypes", categoryService.getAllMedicineTypes());
            return "category-form";
        } catch (Exception ex) {
            ra.addFlashAttribute("error", "Error loading category: " + ex.getMessage());
            return "redirect:/pharmacist/categories";
        }
    }

    /* CRUD Operations */
    
    @PostMapping("/create")
    public String createCategory(@RequestParam String categoryName,
                                @RequestParam(required = false) String description,
                                @RequestParam String disease,
                                @RequestParam String medicineType,
                                RedirectAttributes ra) {
        try {
            // Validation
            if (categoryName == null || categoryName.trim().isEmpty()) {
                ra.addFlashAttribute("error", "Category name is required.");
                return "redirect:/pharmacist/categories/new";
            }
            if (disease == null || disease.trim().isEmpty()) {
                ra.addFlashAttribute("error", "Disease is required.");
                return "redirect:/pharmacist/categories/new";
            }
            if (medicineType == null || medicineType.trim().isEmpty()) {
                ra.addFlashAttribute("error", "Medicine type is required.");
                return "redirect:/pharmacist/categories/new";
            }

            CategoryManagement category = categoryService.createCategory(
                categoryName.trim(), 
                description, 
                disease.trim(), 
                medicineType.trim()
            );

            ra.addFlashAttribute("success", 
                String.format("Category '%s' created successfully!", category.getCategoryName()));

        } catch (IllegalArgumentException ex) {
            ra.addFlashAttribute("error", ex.getMessage());
            return "redirect:/pharmacist/categories/new";
        } catch (Exception ex) {
            ra.addFlashAttribute("error", "Error creating category: " + ex.getMessage());
            return "redirect:/pharmacist/categories/new";
        }

        return "redirect:/pharmacist/categories";
    }

    @PostMapping("/update/{id}")
    public String updateCategory(@PathVariable Long id,
                                @RequestParam String categoryName,
                                @RequestParam(required = false) String description,
                                @RequestParam String disease,
                                @RequestParam String medicineType,
                                RedirectAttributes ra) {
        try {
            // Validation
            if (categoryName == null || categoryName.trim().isEmpty()) {
                ra.addFlashAttribute("error", "Category name is required.");
                return "redirect:/pharmacist/categories/edit/" + id;
            }
            if (disease == null || disease.trim().isEmpty()) {
                ra.addFlashAttribute("error", "Disease is required.");
                return "redirect:/pharmacist/categories/edit/" + id;
            }
            if (medicineType == null || medicineType.trim().isEmpty()) {
                ra.addFlashAttribute("error", "Medicine type is required.");
                return "redirect:/pharmacist/categories/edit/" + id;
            }

            CategoryManagement category = categoryService.updateCategory(
                id, 
                categoryName.trim(), 
                description, 
                disease.trim(), 
                medicineType.trim()
            );

            ra.addFlashAttribute("success", 
                String.format("Category '%s' updated successfully!", category.getCategoryName()));

        } catch (IllegalArgumentException ex) {
            ra.addFlashAttribute("error", ex.getMessage());
            return "redirect:/pharmacist/categories/edit/" + id;
        } catch (Exception ex) {
            ra.addFlashAttribute("error", "Error updating category: " + ex.getMessage());
            return "redirect:/pharmacist/categories/edit/" + id;
        }

        return "redirect:/pharmacist/categories";
    }

    @PostMapping("/delete/{id}")
    public String deleteCategory(@PathVariable Long id, RedirectAttributes ra) {
        try {
            Optional<CategoryManagement> categoryOpt = categoryService.getCategoryById(id);
            if (categoryOpt.isEmpty()) {
                ra.addFlashAttribute("error", "Category not found.");
                return "redirect:/pharmacist/categories";
            }

            String categoryName = categoryOpt.get().getCategoryName();
            categoryService.deleteCategory(id);

            ra.addFlashAttribute("success", 
                String.format("Category '%s' deleted successfully!", categoryName));

        } catch (Exception ex) {
            ra.addFlashAttribute("error", "Error deleting category: " + ex.getMessage());
        }

        return "redirect:/pharmacist/categories";
    }

    @PostMapping("/deactivate/{id}")
    public String deactivateCategory(@PathVariable Long id, RedirectAttributes ra) {
        try {
            Optional<CategoryManagement> categoryOpt = categoryService.getCategoryById(id);
            if (categoryOpt.isEmpty()) {
                ra.addFlashAttribute("error", "Category not found.");
                return "redirect:/pharmacist/categories";
            }

            String categoryName = categoryOpt.get().getCategoryName();
            categoryService.deactivateCategory(id);

            ra.addFlashAttribute("success", 
                String.format("Category '%s' deactivated successfully!", categoryName));

        } catch (Exception ex) {
            ra.addFlashAttribute("error", "Error deactivating category: " + ex.getMessage());
        }

        return "redirect:/pharmacist/categories";
    }

    @PostMapping("/activate/{id}")
    public String activateCategory(@PathVariable Long id, RedirectAttributes ra) {
        try {
            Optional<CategoryManagement> categoryOpt = categoryService.getCategoryById(id);
            if (categoryOpt.isEmpty()) {
                ra.addFlashAttribute("error", "Category not found.");
                return "redirect:/pharmacist/categories";
            }

            String categoryName = categoryOpt.get().getCategoryName();
            categoryService.activateCategory(id);

            ra.addFlashAttribute("success", 
                String.format("Category '%s' activated successfully!", categoryName));

        } catch (Exception ex) {
            ra.addFlashAttribute("error", "Error activating category: " + ex.getMessage());
        }

        return "redirect:/pharmacist/categories";
    }

    /* AJAX Endpoints */
    
    @GetMapping("/search")
    @ResponseBody
    public List<CategoryManagement> searchCategoriesAjax(@RequestParam String query) {
        return categoryService.searchCategories(query);
    }

    @GetMapping("/diseases")
    @ResponseBody
    public List<String> getAllDiseasesAjax() {
        return categoryService.getAllDiseases();
    }

    @GetMapping("/medicine-types")
    @ResponseBody
    public List<String> getAllMedicineTypesAjax() {
        return categoryService.getAllMedicineTypes();
    }

    @GetMapping("/stats")
    @ResponseBody
    public Object getCategoryStats() {
        return new Object() {
            public final long activeCount = categoryService.getActiveCategoryCount();
            public final long inactiveCount = categoryService.getInactiveCategoryCount();
            public final long totalCount = activeCount + inactiveCount;
        };
    }
}
