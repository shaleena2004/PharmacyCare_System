package com.example.PharmacyManagement.controller;

import com.example.PharmacyManagement.model.Medicine;
import com.example.PharmacyManagement.service.MedicineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/inventory")
public class InventoryController {

    @Autowired
    private MedicineService medicineService;

    @GetMapping("/dashboard")
    public String inventoryDashboard(Model model, HttpSession session,
                                     @RequestParam(required = false) String search,
                                     @RequestParam(required = false) String refresh,
                                     RedirectAttributes redirectAttributes) {
        // Check if user is inventory manager or admin
        String userRole = (String) session.getAttribute("userRole");
        if (!"inventory".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
            redirectAttributes.addFlashAttribute("error", "Access denied");
            return "redirect:/login";
        }

        // Check if this is a refresh request
        if ("true".equals(refresh)) {
            try {
                medicineService.getTotalMedicineCount();
            } catch (Exception e) {
                System.err.println("Error getting total count: " + e.getMessage());
            }
        }

        try {
            // Get all medicines or search results
            List<Medicine> medicines;
            if (search != null && !search.trim().isEmpty()) {
                medicines = medicineService.searchMedicines(search.trim());
                model.addAttribute("searchTerm", search.trim());
                model.addAttribute("searchPerformed", true);
            } else {
                medicines = medicineService.getAllMedicines();
                model.addAttribute("searchPerformed", false);
            }

            // Get low stock medicines
            List<Medicine> lowStockItems = medicineService.getLowStockMedicines();

            // Add to model
            model.addAttribute("medicines", medicines);
            model.addAttribute("lowStockItems", lowStockItems);
            model.addAttribute("totalMedicines", medicines.size());
            model.addAttribute("lowStockCount", lowStockItems.size());
            model.addAttribute("totalCategories", medicineService.getAllCategories().size());
            model.addAttribute("recentRestock", 0);
            model.addAttribute("user", session.getAttribute("loggedInUser"));

        } catch (Exception e) {
            System.err.println("Error in inventory dashboard: " + e.getMessage());
            e.printStackTrace();

            // Add empty data to prevent JSP errors
            model.addAttribute("medicines", List.of());
            model.addAttribute("lowStockItems", List.of());
            model.addAttribute("totalMedicines", 0);
            model.addAttribute("lowStockCount", 0);
            model.addAttribute("totalCategories", 0);
            model.addAttribute("recentRestock", 0);
            model.addAttribute("error", "Error loading inventory data: " + e.getMessage());
        }

        return "inventory-dashboard";
    }

    @GetMapping("/add-stock")
    public String showAddStockPage(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        // Check user role
        String userRole = (String) session.getAttribute("userRole");
        if (!"inventory".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
            redirectAttributes.addFlashAttribute("error", "Access denied");
            return "redirect:/login";
        }

        model.addAttribute("medicine", new Medicine());
        model.addAttribute("user", session.getAttribute("loggedInUser"));

        return "add-inventory";
    }

    @PostMapping("/add-stock")
    public String addStock(@ModelAttribute Medicine medicine, RedirectAttributes redirectAttributes,
                           HttpSession session) {
        // Check user role
        String userRole = (String) session.getAttribute("userRole");
        if (!"inventory".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
            redirectAttributes.addFlashAttribute("error", "Access denied");
            return "redirect:/login";
        }

        try {
            // Validate initial stock quantity
            if (medicine.getQuantity() < 50) {
                redirectAttributes.addFlashAttribute("error",
                        "Initial stock must be at least 50 units. Current quantity: " + medicine.getQuantity());
                return "redirect:/inventory/add-stock";
            }

            // Check if medicine already exists
            if (medicineService.existsByName(medicine.getName())) {
                redirectAttributes.addFlashAttribute("error",
                        "Medicine with this name already exists. Please use restock function.");
                return "redirect:/inventory/add-stock";
            }

            medicineService.saveMedicine(medicine);
            redirectAttributes.addFlashAttribute("success",
                    "Medicine '" + medicine.getName() + "' added successfully!");
            return "redirect:/inventory/dashboard";

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error",
                    "Error adding medicine: " + e.getMessage());
            return "redirect:/inventory/add-stock";
        }
    }

    @PostMapping("/restock/{id}")
    public String restockMedicine(@PathVariable Long id, 
                                  @RequestParam int quantity,
                                  @RequestParam(required = false) Double price,
                                  RedirectAttributes redirectAttributes, HttpSession session) {
        // Check user role
        String userRole = (String) session.getAttribute("userRole");
        if (!"inventory".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
            redirectAttributes.addFlashAttribute("error", "Access denied");
            return "redirect:/login";
        }

        try {
            Medicine medicine = medicineService.getMedicineById(id);
            if (medicine == null) {
                redirectAttributes.addFlashAttribute("error", "Medicine not found");
                return "redirect:/inventory/dashboard";
            }

            // Validate quantity
            if (quantity <= 0) {
                redirectAttributes.addFlashAttribute("error", "Quantity must be greater than 0");
                return "redirect:/inventory/dashboard";
            }

            // Restock the medicine with custom quantity
            medicine.restock(quantity);
            
            // Update price if provided
            if (price != null && price > 0) {
                medicine.setPrice(price);
            }
            
            medicineService.saveMedicine(medicine);

            String successMessage = medicine.getName() + " restocked with " + quantity + " units successfully!";
            if (price != null && price > 0) {
                successMessage += " Price updated to $" + String.format("%.2f", price) + ".";
            }
            
            redirectAttributes.addFlashAttribute("success", successMessage);

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error",
                    "Error restocking medicine: " + e.getMessage());
        }

        return "redirect:/inventory/dashboard";
    }

    @PostMapping("/update-category/{id}")
    public String updateCategory(@PathVariable Long id, @RequestParam String category,
                                 RedirectAttributes redirectAttributes, HttpSession session) {
        // Check if user is pharmacist or admin
        String userRole = (String) session.getAttribute("userRole");
        if (!"pharmacist".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
            redirectAttributes.addFlashAttribute("error",
                    "Only pharmacists and admins can update medicine categories");
            return "redirect:/inventory/dashboard";
        }

        try {
            Medicine medicine = medicineService.getMedicineById(id);
            if (medicine == null) {
                redirectAttributes.addFlashAttribute("error", "Medicine not found");
                return "redirect:/inventory/dashboard";
            }

            medicine.setCategory(category);
            medicineService.saveMedicine(medicine);

            redirectAttributes.addFlashAttribute("success",
                    "Category updated successfully for " + medicine.getName());
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error",
                    "Error updating category: " + e.getMessage());
        }

        return "redirect:/inventory/dashboard";
    }

    // NEW: Get medicine categories for AJAX
    @GetMapping("/categories")
    @ResponseBody
    public String[] getCategories() {
        List<String> categories = medicineService.getAllCategories();
        return categories.toArray(new String[0]);
    }

    @PostMapping("/delete/{id}")
    public String deleteMedicine(@PathVariable Long id,
                                 RedirectAttributes redirectAttributes,
                                 HttpSession session) {
        try {
            // Get user role for permission check
            String userRole = (String) session.getAttribute("userRole");

            if (!"inventory".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
                redirectAttributes.addFlashAttribute("error", "Insufficient permissions to delete medicine");
                return "redirect:/inventory/dashboard";
            }

            // Get medicine details before deletion for confirmation message
            Medicine medicine = medicineService.getMedicineById(id);
            String medicineName = medicine != null ? medicine.getName() : "Medicine";

            // Delete the medicine
            medicineService.deleteMedicine(id);

            redirectAttributes.addFlashAttribute("success",
                    "'" + medicineName + "' has been successfully deleted from inventory.");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error",
                    "Error deleting medicine: " + e.getMessage());
        }

        return "redirect:/inventory/dashboard";
    }

    /**
     * Bulk delete endpoint (optional)
     */
    @PostMapping("/delete-multiple")
    public String deleteMedicines(@RequestParam("medicineIds") List<Long> medicineIds,
                                  RedirectAttributes redirectAttributes,
                                  HttpSession session) {
        try {
            String userRole = (String) session.getAttribute("userRole");

            if (!"inventory".equalsIgnoreCase(userRole) && !"admin".equalsIgnoreCase(userRole)) {
                redirectAttributes.addFlashAttribute("error", "Insufficient permissions");
                return "redirect:/inventory/dashboard";
            }

            for (Long id : medicineIds) {
                medicineService.deleteMedicine(id);
            }

            redirectAttributes.addFlashAttribute("success",
                    medicineIds.size() + " medicines deleted successfully.");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error",
                    "Error deleting medicines: " + e.getMessage());
        }

        return "redirect:/inventory/dashboard";
    }
}
