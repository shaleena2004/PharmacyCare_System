package com.example.PharmacyManagement.service;

import com.example.PharmacyManagement.model.Medicine;
import com.example.PharmacyManagement.model.Patient;
import com.example.PharmacyManagement.model.Payment;
import com.example.PharmacyManagement.model.Prescription;
import com.example.PharmacyManagement.model.CategoryManagement;
import com.example.PharmacyManagement.repository.MedicineRepository;
import com.example.PharmacyManagement.repository.PatientRepository;
import com.example.PharmacyManagement.repository.PaymentRepository;
import com.example.PharmacyManagement.repository.PrescriptionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class PharmacistService {

    private final PaymentRepository paymentRepo;
    private final PatientRepository patientRepo;
    private final MedicineRepository medicineRepo;
    private final PrescriptionRepository prescriptionRepo;
    private final CategoryManagementService categoryService;

    @Autowired
    public PharmacistService(PatientRepository patientRepo,
                             MedicineRepository medicineRepo,
                             PrescriptionRepository prescriptionRepo,
                             PaymentRepository paymentRepo,
                             CategoryManagementService categoryService) {
        this.patientRepo = patientRepo;
        this.medicineRepo = medicineRepo;
        this.prescriptionRepo = prescriptionRepo;
        this.paymentRepo = paymentRepo;
        this.categoryService = categoryService;
    }

    /* medicines */
    public List<Medicine> getAllMedicines() {
        return medicineRepo.findAll();
    }

    public List<Medicine> searchMedicines(String q) {
        return medicineRepo.findByNameContainingIgnoreCaseOrTypeContainingIgnoreCaseOrCompanyContainingIgnoreCase(q, q, q);
    }

    /* create prescription + update stock + payment */
    @Transactional
    public double registerPatientWithMedicines(Patient patient,
                                               List<Long> medicineIds,
                                               List<Integer> quantities) {

        // Validate input arrays
        if (medicineIds == null || medicineIds.isEmpty()) {
            throw new RuntimeException("No medicine IDs provided");
        }
        if (quantities == null || quantities.isEmpty()) {
            throw new RuntimeException("No quantities provided");
        }

        // Ensure patient is saved (should already be saved, but just in case)
        Patient savedPatient;
        if (patient.getUserId() == null) {
            savedPatient = patientRepo.save(patient);
        } else {
            savedPatient = patient;
        }

        double grandTotal = 0.0;

        // Generate a unique group ID for this prescription batch
        String prescriptionGroupId = savedPatient.getUserId() + "-" + System.currentTimeMillis();
        java.time.LocalDateTime now = java.time.LocalDateTime.now();

        // Create prescriptions and update stock
        for (int i = 0; i < medicineIds.size(); i++) {
            Long medId = medicineIds.get(i);
            
            // Add bounds checking to prevent IndexOutOfBoundsException
            int qty = 1; // Default quantity if not provided
            if (i < quantities.size()) {
                qty = quantities.get(i);
            }

            if (qty <= 0) {
                continue;
            }

            Medicine medicine = medicineRepo.findById(medId)
                    .orElseThrow(() -> new RuntimeException("Medicine " + medId + " not found"));

            if (medicine.getQuantity() < qty) {
                throw new RuntimeException(medicine.getName() + " - only " + medicine.getQuantity() + " in stock, but " + qty + " requested");
            }

            // Create prescription
            Prescription prescription = new Prescription();
            prescription.setPatient(savedPatient);
            prescription.setMedicine(medicine);
            prescription.setQty(qty);
            prescription.setStatus("PAYMENT_PENDING");
            prescription.setPrescriptionGroupId(prescriptionGroupId);
            prescription.setCreatedAt(now);

            prescriptionRepo.save(prescription);

            // Update stock
            int newQuantity = medicine.getQuantity() - qty;
            medicine.setQuantity(newQuantity);
            medicineRepo.save(medicine);

            double itemTotal = qty * medicine.getPrice();
            grandTotal += itemTotal;
        }

        // Create or update payment record for the patient
        List<Payment> existingPayments = paymentRepo.findByPatientUserId(savedPatient.getUserId());
        Payment payment;

        if (existingPayments.isEmpty()) {
            payment = new Payment();
            payment.setPatient(savedPatient);
        } else {
            // Find existing pending payment or create new one
            payment = existingPayments.stream()
                    .filter(p -> "PENDING".equals(p.getPaymentStatus()))
                    .findFirst()
                    .orElse(null);

            if (payment == null) {
                payment = new Payment();
                payment.setPatient(savedPatient);
            }
        }

        // Check if transaction value is sufficient for storage (minimum 100 rupees)
        if (grandTotal < 100) {
            return grandTotal;
        }

        payment.setPaymentStatus("PENDING");
        payment.setPaymentMethod("CASH"); // default, cashier updates later
        payment.setTotal(grandTotal);
        payment.setOriginalTotal(grandTotal);
        paymentRepo.save(payment);
        return grandTotal;
    }


    /* queries */
    public List<Prescription> getPrescriptionsByPatient(String userId) {
        return prescriptionRepo.findByPatientUserIdOrderByIdDesc(userId);
    }

    public List<Prescription> getAllPrescriptions() {
        return prescriptionRepo.findAllByOrderByIdDesc();
    }

    public List<Prescription> getPendingWithMedicines() {
        return prescriptionRepo.findDistinctByStatusOrderByIdDesc("PAYMENT_PENDING");
    }

    /* Medicine Inventory Methods */

    public List<Medicine> getAllMedicinesWithInventoryInfo() {
        return medicineRepo.findAllByOrderByNameAsc();
    }

    public Map<String, Long> getMedicineCategoryCounts() {
        try {
            // Get all medicines and group by category
            List<Medicine> medicines = medicineRepo.findAll();
            Map<String, Long> categoryCounts = medicines.stream()
                    .collect(Collectors.groupingBy(
                            medicine -> medicine.getCategory() != null ? medicine.getCategory() : "uncategorized",
                            Collectors.counting()
                    ));

            // Ensure all active categories from CategoryManagement are included (even with 0 count)
            List<CategoryManagement> activeCategories = categoryService.getActiveCategories();
            for (CategoryManagement category : activeCategories) {
                categoryCounts.putIfAbsent(category.getCategoryName(), 0L);
            }

            return categoryCounts;
        } catch (Exception ex) {
            // Fallback to manual grouping if there's an error
            List<Medicine> medicines = medicineRepo.findAll();
            return medicines.stream()
                    .collect(Collectors.groupingBy(
                            medicine -> medicine.getCategory() != null ? medicine.getCategory() : "uncategorized",
                            Collectors.counting()
                    ));
        }
    }

    public List<String> getAllMedicineTypes() {
        return medicineRepo.findDistinctTypes();
    }

    public List<String> getAllCategories() {
        // Get categories from CategoryManagement system
        List<CategoryManagement> categoryManagements = categoryService.getActiveCategories();
        return categoryManagements.stream()
                .map(CategoryManagement::getCategoryName)
                .sorted()
                .collect(Collectors.toList());
    }

    // Get all CategoryManagement objects for medicine inventory
    public List<CategoryManagement> getAllCategoryManagements() {
        return categoryService.getActiveCategories();
    }

    public Medicine getMedicineById(Long id) {
        return medicineRepo.findById(id).orElse(null);
    }

    @Transactional
    public void updateMedicineCategory(Long medicineId, String category) {
        Medicine medicine = medicineRepo.findById(medicineId)
                .orElseThrow(() -> new RuntimeException("Medicine not found with ID: " + medicineId));

        // Validate category
        if (category == null || category.trim().isEmpty()) {
            throw new RuntimeException("Category cannot be empty");
        }

        String normalizedCategory = category.trim().toLowerCase();

        medicine.setCategory(normalizedCategory);
        medicineRepo.save(medicine);
    }

    @Transactional
    public int bulkUpdateMedicineCategory(List<Long> medicineIds, String category) {
        if (category == null || category.trim().isEmpty()) {
            throw new RuntimeException("Category cannot be empty");
        }

        String normalizedCategory = category.trim().toLowerCase();
        int updatedCount = 0;

        for (Long medicineId : medicineIds) {
            try {
                Medicine medicine = medicineRepo.findById(medicineId).orElse(null);
                if (medicine != null) {
                    medicine.setCategory(normalizedCategory);
                    medicineRepo.save(medicine);
                    updatedCount++;
                }
            } catch (Exception ignored) {}
        }

        return updatedCount;
    }

    public List<Medicine> searchMedicinesWithFilters(String query, String category, String type, String stockLevel) {
        try {
            // Try to use the advanced query method first
            return medicineRepo.findMedicinesWithAdvancedFilters(query, category, type, stockLevel);
        } catch (Exception ex) {
            // Fallback to manual filtering if the query method doesn't exist
            List<Medicine> medicines = medicineRepo.findAll();

            return medicines.stream()
                    .filter(medicine -> {
                        // Search filter
                        boolean matchesQuery = query == null || query.trim().isEmpty() ||
                                medicine.getName().toLowerCase().contains(query.toLowerCase()) ||
                                medicine.getCompany().toLowerCase().contains(query.toLowerCase()) ||
                                medicine.getType().toLowerCase().contains(query.toLowerCase());

                        // Category filter
                        boolean matchesCategory = category == null || category.trim().isEmpty() ||
                                (medicine.getCategory() != null && medicine.getCategory().equalsIgnoreCase(category));

                        // Type filter
                        boolean matchesType = type == null || type.trim().isEmpty() ||
                                medicine.getType().equalsIgnoreCase(type);

                        // Stock level filter
                        boolean matchesStockLevel = stockLevel == null || stockLevel.trim().isEmpty() ||
                                checkStockLevel(medicine, stockLevel);

                        return matchesQuery && matchesCategory && matchesType && matchesStockLevel;
                    })
                    .collect(Collectors.toList());
        }
    }

    private boolean checkStockLevel(Medicine medicine, String stockLevel) {
        int quantity = medicine.getQuantity();
        int minStock = medicine.getMinimumStock();

        switch (stockLevel.toLowerCase()) {
            case "high":
                return quantity > minStock * 2;
            case "medium":
                return quantity > minStock && quantity <= minStock * 2;
            case "low":
                return quantity > 0 && quantity <= minStock;
            case "out":
                return quantity <= 0;
            default:
                return true;
        }
    }

    public List<Medicine> getLowStockMedicines() {
        return medicineRepo.findLowStockMedicines();
    }

    public List<Medicine> getHighStockMedicines() {
        try {
            return medicineRepo.findHighStockMedicines();
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findAll().stream()
                    .filter(m -> m.getQuantity() > m.getMinimumStock() * 2)
                    .collect(Collectors.toList());
        }
    }

    public List<Medicine> getMediumStockMedicines() {
        try {
            return medicineRepo.findMediumStockMedicines();
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findAll().stream()
                    .filter(m -> m.getQuantity() > m.getMinimumStock() && m.getQuantity() <= m.getMinimumStock() * 2)
                    .collect(Collectors.toList());
        }
    }

    public List<Medicine> getOutOfStockMedicines() {
        try {
            return medicineRepo.findOutOfStockMedicines();
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findAll().stream()
                    .filter(m -> m.getQuantity() <= 0)
                    .collect(Collectors.toList());
        }
    }

    public List<Medicine> getExpiringSoonMedicines(int days) {
        LocalDate cutoffDate = LocalDate.now().plusDays(days);
        return medicineRepo.findByExpiryDateBefore(cutoffDate);
    }

    public List<Medicine> getExpiredMedicines() {
        try {
            return medicineRepo.findExpiredMedicines();
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findExpiringSoon(LocalDate.now());
        }
    }

    public Map<String, Object> getInventoryStatistics() {
        List<Medicine> allMedicines = medicineRepo.findAll();

        long totalMedicines = allMedicines.size();
        long lowStockCount = allMedicines.stream()
                .filter(m -> m.getQuantity() <= m.getMinimumStock())
                .count();
        long outOfStockCount = allMedicines.stream()
                .filter(m -> m.getQuantity() <= 0)
                .count();
        long expiredCount = getExpiredMedicines().size();
        long expiringSoonCount = getExpiringSoonMedicines(30).size();

        Double averagePrice = allMedicines.stream()
                .mapToDouble(Medicine::getPrice)
                .average()
                .orElse(0.0);

        Map<String, Long> categoryCounts = getMedicineCategoryCounts();
        Long totalCategories = (long) categoryCounts.size();

        return Map.of(
                "totalMedicines", totalMedicines,
                "lowStockCount", lowStockCount,
                "outOfStockCount", outOfStockCount,
                "expiredCount", expiredCount,
                "expiringSoonCount", expiringSoonCount,
                "averagePrice", averagePrice,
                "totalCategories", totalCategories,
                "categoryCounts", categoryCounts
        );
    }

    public Map<String, Object> getCategoryStatistics() {
        Map<String, Long> categoryCounts = getMedicineCategoryCounts();
        long totalMedicines = categoryCounts.values().stream().mapToLong(Long::longValue).sum();

        Map<String, Object> stats = new HashMap<>();
        stats.put("totalMedicines", totalMedicines);
        stats.put("totalCategories", categoryCounts.size());
        stats.put("categoryCounts", categoryCounts);

        // Find most and least populated categories
        if (!categoryCounts.isEmpty()) {
            String mostPopulatedCategory = categoryCounts.entrySet().stream()
                    .max(Map.Entry.comparingByValue())
                    .map(Map.Entry::getKey)
                    .orElse("N/A");

            String leastPopulatedCategory = categoryCounts.entrySet().stream()
                    .min(Map.Entry.comparingByValue())
                    .map(Map.Entry::getKey)
                    .orElse("N/A");

            stats.put("mostPopulatedCategory", mostPopulatedCategory);
            stats.put("leastPopulatedCategory", leastPopulatedCategory);
        }

        return stats;
    }

    public List<Medicine> getMedicinesByCategory(String category) {
        if (category == null || category.trim().isEmpty()) {
            return getAllMedicines();
        }
        return medicineRepo.findByCategoryIgnoreCase(category.trim());
    }

    public List<Medicine> getUncategorizedMedicines() {
        try {
            return medicineRepo.findUncategorizedMedicines();
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findAll().stream()
                    .filter(m -> m.getCategory() == null || m.getCategory().trim().isEmpty() || m.getCategory().equalsIgnoreCase("uncategorized"))
                    .collect(Collectors.toList());
        }
    }

    public boolean isValidCategory(String category) {
        if (category == null || category.trim().isEmpty()) {
            return false;
        }

        String normalizedCategory = category.trim().toLowerCase();
        return normalizedCategory.matches("^[a-zA-Z0-9\\s]{1,50}$");
    }


    public List<Medicine> searchMedicinesByTerm(String searchTerm) {
        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            return getAllMedicines();
        }

        try {
            return medicineRepo.findMedicinesBySearchTerm(searchTerm.trim());
        } catch (Exception ex) {
            // Fallback to existing search method
            return searchMedicines(searchTerm.trim());
        }
    }

    public List<String> getAllCompanies() {
        try {
            return medicineRepo.findDistinctCompanies();
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findAll().stream()
                    .map(Medicine::getCompany)
                    .filter(company -> company != null && !company.trim().isEmpty())
                    .distinct()
                    .sorted()
                    .collect(Collectors.toList());
        }
    }

    public List<Medicine> getMedicinesByPriceRange(Double minPrice, Double maxPrice) {
        try {
            return medicineRepo.findMedicinesByPriceRange(minPrice, maxPrice);
        } catch (Exception ex) {
            // Fallback implementation
            return medicineRepo.findAll().stream()
                    .filter(m -> m.getPrice() >= minPrice && m.getPrice() <= maxPrice)
                    .collect(Collectors.toList());
        }
    }

    public Double getAveragePriceByCategory(String category) {
        try {
            return medicineRepo.getAveragePriceByCategory(category);
        } catch (Exception ex) {
            // Fallback implementation
            return getMedicinesByCategory(category).stream()
                    .mapToDouble(Medicine::getPrice)
                    .average()
                    .orElse(0.0);
        }
    }

}
