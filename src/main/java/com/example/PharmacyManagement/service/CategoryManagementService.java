package com.example.PharmacyManagement.service;

import com.example.PharmacyManagement.model.CategoryManagement;
import com.example.PharmacyManagement.model.Medicine;
import com.example.PharmacyManagement.repository.CategoryManagementRepository;
import com.example.PharmacyManagement.repository.MedicineRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class CategoryManagementService {

    private final CategoryManagementRepository categoryRepository;
    private final MedicineRepository medicineRepository;

    @Autowired
    public CategoryManagementService(CategoryManagementRepository categoryRepository, 
                                   MedicineRepository medicineRepository) {
        this.categoryRepository = categoryRepository;
        this.medicineRepository = medicineRepository;
    }

    /* Basic CRUD Operations */
    
    public List<CategoryManagement> getAllCategories() {
        return categoryRepository.findAll();
    }

    public List<CategoryManagement> getActiveCategories() {
        return categoryRepository.findByIsActiveTrueOrderByCategoryNameAsc();
    }

    public List<CategoryManagement> getInactiveCategories() {
        return categoryRepository.findByIsActiveFalseOrderByCategoryNameAsc();
    }

    public Optional<CategoryManagement> getCategoryById(Long id) {
        return categoryRepository.findById(id);
    }

    public Optional<CategoryManagement> getCategoryByName(String categoryName) {
        return categoryRepository.findByCategoryNameIgnoreCase(categoryName);
    }

    @Transactional
    public CategoryManagement saveCategory(CategoryManagement category) {
        if (category.getId() == null) {
            category.setCreatedDate(LocalDateTime.now());
        }
        category.setUpdatedDate(LocalDateTime.now());
        return categoryRepository.save(category);
    }

    @Transactional
    public CategoryManagement createCategory(String categoryName, String description, 
                                           String disease, String medicineType) {
        // Validate inputs
        if (categoryName == null || categoryName.trim().isEmpty()) {
            throw new IllegalArgumentException("Category name cannot be empty");
        }
        if (disease == null || disease.trim().isEmpty()) {
            throw new IllegalArgumentException("Disease cannot be empty");
        }
        if (medicineType == null || medicineType.trim().isEmpty()) {
            throw new IllegalArgumentException("Medicine type cannot be empty");
        }

        // Check if category already exists
        if (categoryRepository.findByCategoryNameIgnoreCase(categoryName.trim()).isPresent()) {
            throw new IllegalArgumentException("Category with name '" + categoryName + "' already exists");
        }

        CategoryManagement category = new CategoryManagement();
        category.setCategoryName(categoryName.trim());
        category.setDescription(description != null ? description.trim() : "");
        category.setDisease(disease.trim());
        category.setMedicineType(medicineType.trim());
        category.setIsActive(true);

        return saveCategory(category);
    }

    @Transactional
    public CategoryManagement updateCategory(Long id, String categoryName, String description, 
                                           String disease, String medicineType) {
        CategoryManagement category = categoryRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Category not found with ID: " + id));

        // Validate inputs
        if (categoryName == null || categoryName.trim().isEmpty()) {
            throw new IllegalArgumentException("Category name cannot be empty");
        }
        if (disease == null || disease.trim().isEmpty()) {
            throw new IllegalArgumentException("Disease cannot be empty");
        }
        if (medicineType == null || medicineType.trim().isEmpty()) {
            throw new IllegalArgumentException("Medicine type cannot be empty");
        }

        // Check if category name already exists (excluding current category)
        if (categoryRepository.existsByCategoryNameIgnoreCaseAndIdNot(categoryName.trim(), id)) {
            throw new IllegalArgumentException("Category with name '" + categoryName + "' already exists");
        }

        category.setCategoryName(categoryName.trim());
        category.setDescription(description != null ? description.trim() : "");
        category.setDisease(disease.trim());
        category.setMedicineType(medicineType.trim());
        category.setUpdatedDate(LocalDateTime.now());

        return saveCategory(category);
    }

    @Transactional
    public void deleteCategory(Long id) {
        CategoryManagement category = categoryRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Category not found with ID: " + id));
        
        String categoryName = category.getCategoryName();
        
        // Update all medicines that use this category to "Uncategorized"
        List<Medicine> medicinesWithCategory = medicineRepository.findByCategoryIgnoreCase(categoryName);
        for (Medicine medicine : medicinesWithCategory) {
            medicine.setCategory("Uncategorized");
            medicineRepository.save(medicine);
        }
        
        // Delete the category
        categoryRepository.deleteById(id);
    }

    @Transactional
    public void deactivateCategory(Long id) {
        CategoryManagement category = categoryRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Category not found with ID: " + id));
        
        String categoryName = category.getCategoryName();
        
        // Update all medicines that use this category to "Uncategorized"
        List<Medicine> medicinesWithCategory = medicineRepository.findByCategoryIgnoreCase(categoryName);
        for (Medicine medicine : medicinesWithCategory) {
            medicine.setCategory("Uncategorized");
            medicineRepository.save(medicine);
        }
        
        category.deactivate();
        saveCategory(category);
    }

    @Transactional
    public void activateCategory(Long id) {
        CategoryManagement category = categoryRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Category not found with ID: " + id));
        category.activate();
        saveCategory(category);
    }

    /* Search and Filter Operations */
    
    public List<CategoryManagement> searchCategories(String searchTerm) {
        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            return getActiveCategories();
        }
        return categoryRepository.searchActiveCategories(searchTerm.trim());
    }

    public List<CategoryManagement> getCategoriesByDisease(String disease) {
        if (disease == null || disease.trim().isEmpty()) {
            return getActiveCategories();
        }
        return categoryRepository.findByDiseaseIgnoreCaseOrderByCategoryNameAsc(disease.trim());
    }

    public List<CategoryManagement> getCategoriesByMedicineType(String medicineType) {
        if (medicineType == null || medicineType.trim().isEmpty()) {
            return getActiveCategories();
        }
        return categoryRepository.findByMedicineTypeIgnoreCaseOrderByCategoryNameAsc(medicineType.trim());
    }

    public List<CategoryManagement> getCategoriesByDiseaseAndMedicineType(String disease, String medicineType) {
        if ((disease == null || disease.trim().isEmpty()) && (medicineType == null || medicineType.trim().isEmpty())) {
            return getActiveCategories();
        }
        return categoryRepository.findByDiseaseIgnoreCaseAndMedicineTypeIgnoreCaseOrderByCategoryNameAsc(
                disease != null ? disease.trim() : "", 
                medicineType != null ? medicineType.trim() : "");
    }

    /* Utility Methods */
    
    public List<String> getAllDiseases() {
        return categoryRepository.findDistinctDiseases();
    }

    public List<String> getAllMedicineTypes() {
        return categoryRepository.findDistinctMedicineTypes();
    }

    public long getActiveCategoryCount() {
        return categoryRepository.countActiveCategories();
    }

    public long getInactiveCategoryCount() {
        return categoryRepository.countInactiveCategories();
    }

    public boolean categoryExists(String categoryName) {
        return categoryRepository.findByCategoryNameIgnoreCase(categoryName).isPresent();
    }

    public boolean isValidCategoryName(String categoryName) {
        if (categoryName == null || categoryName.trim().isEmpty()) {
            return false;
        }
        String trimmed = categoryName.trim();
        return trimmed.length() >= 2 && trimmed.length() <= 100 && 
               trimmed.matches("^[a-zA-Z0-9\\s\\-_&()]+$");
    }

    public boolean isValidDisease(String disease) {
        if (disease == null || disease.trim().isEmpty()) {
            return false;
        }
        String trimmed = disease.trim();
        return trimmed.length() >= 2 && trimmed.length() <= 100;
    }

    public boolean isValidMedicineType(String medicineType) {
        if (medicineType == null || medicineType.trim().isEmpty()) {
            return false;
        }
        String trimmed = medicineType.trim();
        return trimmed.length() >= 2 && trimmed.length() <= 50;
    }

    /* Bulk Operations */
    
    @Transactional
    public void bulkDeactivateCategories(List<Long> categoryIds) {
        for (Long id : categoryIds) {
            try {
                deactivateCategory(id);
            } catch (Exception e) {
                // Log error but continue with other categories
                System.err.println("Failed to deactivate category ID " + id + ": " + e.getMessage());
            }
        }
    }

    @Transactional
    public void bulkActivateCategories(List<Long> categoryIds) {
        for (Long id : categoryIds) {
            try {
                activateCategory(id);
            } catch (Exception e) {
                // Log error but continue with other categories
                System.err.println("Failed to activate category ID " + id + ": " + e.getMessage());
            }
        }
    }
}
