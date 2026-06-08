package com.example.PharmacyManagement.repository;

import com.example.PharmacyManagement.model.CategoryManagement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoryManagementRepository extends JpaRepository<CategoryManagement, Long> {

    // Find by category name (case insensitive)
    Optional<CategoryManagement> findByCategoryNameIgnoreCase(String categoryName);

    // Find all active categories
    List<CategoryManagement> findByIsActiveTrueOrderByCategoryNameAsc();

    // Find all inactive categories
    List<CategoryManagement> findByIsActiveFalseOrderByCategoryNameAsc();

    // Find by disease
    List<CategoryManagement> findByDiseaseIgnoreCaseOrderByCategoryNameAsc(String disease);

    // Find by medicine type
    List<CategoryManagement> findByMedicineTypeIgnoreCaseOrderByCategoryNameAsc(String medicineType);

    // Find by disease and medicine type
    List<CategoryManagement> findByDiseaseIgnoreCaseAndMedicineTypeIgnoreCaseOrderByCategoryNameAsc(String disease, String medicineType);

    // Search categories by name, disease, or medicine type
    @Query("SELECT c FROM CategoryManagement c WHERE " +
           "LOWER(c.categoryName) LIKE LOWER(CONCAT('%', :searchTerm, '%')) OR " +
           "LOWER(c.disease) LIKE LOWER(CONCAT('%', :searchTerm, '%')) OR " +
           "LOWER(c.medicineType) LIKE LOWER(CONCAT('%', :searchTerm, '%')) " +
           "ORDER BY c.categoryName ASC")
    List<CategoryManagement> searchCategories(@Param("searchTerm") String searchTerm);

    // Find active categories by search term
    @Query("SELECT c FROM CategoryManagement c WHERE c.isActive = true AND " +
           "(LOWER(c.categoryName) LIKE LOWER(CONCAT('%', :searchTerm, '%')) OR " +
           "LOWER(c.disease) LIKE LOWER(CONCAT('%', :searchTerm, '%')) OR " +
           "LOWER(c.medicineType) LIKE LOWER(CONCAT('%', :searchTerm, '%'))) " +
           "ORDER BY c.categoryName ASC")
    List<CategoryManagement> searchActiveCategories(@Param("searchTerm") String searchTerm);

    // Get all unique diseases
    @Query("SELECT DISTINCT c.disease FROM CategoryManagement c WHERE c.isActive = true ORDER BY c.disease ASC")
    List<String> findDistinctDiseases();

    // Get all unique medicine types
    @Query("SELECT DISTINCT c.medicineType FROM CategoryManagement c WHERE c.isActive = true ORDER BY c.medicineType ASC")
    List<String> findDistinctMedicineTypes();

    // Get category statistics
    @Query("SELECT COUNT(c) FROM CategoryManagement c WHERE c.isActive = true")
    Long countActiveCategories();

    @Query("SELECT COUNT(c) FROM CategoryManagement c WHERE c.isActive = false")
    Long countInactiveCategories();

    // Check if category name exists (excluding current category for updates)
    @Query("SELECT COUNT(c) > 0 FROM CategoryManagement c WHERE LOWER(c.categoryName) = LOWER(:categoryName) AND (:excludeId IS NULL OR c.id != :excludeId)")
    boolean existsByCategoryNameIgnoreCaseAndIdNot(@Param("categoryName") String categoryName, @Param("excludeId") Long excludeId);

    // Find categories by multiple diseases
    @Query("SELECT c FROM CategoryManagement c WHERE c.disease IN :diseases AND c.isActive = true ORDER BY c.categoryName ASC")
    List<CategoryManagement> findByDiseasesIn(@Param("diseases") List<String> diseases);

    // Find categories by multiple medicine types
    @Query("SELECT c FROM CategoryManagement c WHERE c.medicineType IN :medicineTypes AND c.isActive = true ORDER BY c.categoryName ASC")
    List<CategoryManagement> findByMedicineTypesIn(@Param("medicineTypes") List<String> medicineTypes);
}
